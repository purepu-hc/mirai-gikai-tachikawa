"""財政の4指標（財政力指数・経常収支比率・実質公債費比率・将来負担比率）の
推移データを、総務省の公開Excelから作る。

出力: web/src/features/budget/shared/data/fiscal-indicators-tama26.json
（/budget/compare の「財政の健康診断の推移」で使う）

使い方:
    python3 tools/budget/build_fiscal_trend.py            # 公開済みの年度をすべて取り込む
    python3 tools/budget/build_fiscal_trend.py --check    # 取り込まずに、どの年度が公開済みかだけ表示

データの出どころ（どちらも総務省）:
- 市町村別決算状況調 (1)都市別 ア概況  … 毎年3月下旬に前々年度分が出る
  https://www.soumu.go.jp/iken/zaisei/{年度}_shichouson.html
- 類似団体別市町村財政指数表 概況2・都道府県別団体名一覧表 … 毎年8月下旬
  https://www.soumu.go.jp/iken/ruiji/{ページ名}.html

類似団体の値:
- 財政力指数・経常収支比率・実質公債費比率は、財政指数表の公表値（都市Ⅳ－３の行）。
- 将来負担比率は公表値がないので、同じ類型の市（非選定の市を除く）の単純平均。
  「－」の市は0として数える。同じ方法で計算した財政力指数は公表値と一致する（検算あり）。
- 類似団体の表がまだ出ていない年度は、ruiji を null にする（立川市と多摩の線だけ伸ばす）。

依存: pip install pandas openpyxl xlrd
"""

import argparse
import io
import json
import re
import statistics
import sys
import urllib.request
from pathlib import Path

import pandas as pd

ROOT = Path(__file__).resolve().parents[2]
OUT = ROOT / "web/src/features/budget/shared/data/fiscal-indicators-tama26.json"
SOUMU = "https://www.soumu.go.jp"
TARGET = "132021"  # 立川市
FIRST_YEAR = 2016  # 平成28年度

# 決算状況調「概況」の列（0始まり）。平成28〜令和6年度で同じ。
COL = {"code": 14, "name": 15, "kj": 29, "zr": 34, "jk": 37, "sf": 38}
# 類似団体別財政指数表「概況2」の列
RUIJI_COL = {"kind": 15, "kj": 32, "jk": 35, "zr": 36}
HIGHER_IS_BETTER = {"zr": True, "kj": False, "jk": False, "sf": False}


def era(year: int) -> tuple[str, str, str]:
    """西暦年度 → (表示ラベル, 決算状況調ページ名, 類似団体ページ名)"""
    if year <= 2018:
        h = year - 1988
        return f"H{h}", f"h{h}", f"ruiji{h}"
    r = year - 2018
    return f"R{r}", f"r{r:02d}", f"ruijiR{r:02d}"


def get(url: str) -> bytes | None:
    try:
        with urllib.request.urlopen(url, timeout=60) as res:
            return res.read()
    except Exception:
        return None


def links(html: bytes) -> list[tuple[str, str]]:
    text = html.decode("cp932", errors="ignore")
    out = []
    for href, label in re.findall(r'href="([^"]+)"[^>]*>(.*?)</a>', text, re.S):
        out.append((href, re.sub(r"<[^>]+>|\s+", " ", label).strip()))
    return out


def absolute(href: str) -> str:
    return href if href.startswith("http") else SOUMU + href


def num(v):
    s = str(v).strip()
    if s in ("-", "－", "―", "nan", "", "None"):
        return None
    return float(s)


def read_excel(content: bytes, url: str) -> pd.DataFrame:
    engine = "xlrd" if url.endswith(".xls") else "openpyxl"
    return pd.read_excel(io.BytesIO(content), header=None, dtype=str, engine=engine)


def load_gaikyo(page: str):
    html = get(f"{SOUMU}/iken/zaisei/{page}_shichouson.html")
    if not html:
        return None
    xls = [h for h, _ in links(html) if re.search(r"\.xlsx?$", h)]
    if not xls:
        return None
    url = absolute(xls[0])  # 最初のExcelが「(1)都市別 ア概況」
    df = read_excel(get(url), url)
    rows = {}
    for _, r in df.iterrows():
        code = str(r[COL["code"]]).strip()
        if len(code) == 6 and code.isdigit():
            rows[code] = {
                "name": str(r[COL["name"]]).replace("　", "").strip(),
                **{k: num(r[COL[k]]) for k in HIGHER_IS_BETTER},
            }
    return rows, url


def load_ruiji(page: str):
    html = get(f"{SOUMU}/iken/ruiji/{page}.html")
    if not html:
        return None
    ls = links(html)
    gai2 = next((h for h, s in ls if s.startswith("2.産業構造")), None)
    meibo = next((h for h, s in ls if "団体名一覧" in s), None)
    if not gai2 or not meibo:
        return None
    df = read_excel(get(absolute(gai2)), gai2)
    official = None
    started = False
    for _, r in df.iterrows():
        kind = str(r[RUIJI_COL["kind"]]).strip()
        if kind == "政令指定都市":
            started = True
        if started and kind == "Ⅳ－３" and official is None:
            official = {k: num(r[RUIJI_COL[k]]) for k in ("kj", "jk", "zr")}
    md = read_excel(get(absolute(meibo)), meibo)
    members = {}
    for _, r in md.iterrows():
        vals = [str(v).strip() for v in r.tolist()]
        idx = [i for i, v in enumerate(vals) if len(v) == 6 and v.isdigit()]
        for j, i in enumerate(idx):
            seg = vals[i : (idx[j + 1] if j + 1 < len(idx) else len(vals))]
            kind = next(
                (v.replace("　", "").replace(" ", "") for v in seg if v.startswith("都市")),
                None,
            )
            members[vals[i]] = (kind, any(v == "※" for v in seg))
    return official, members, absolute(gai2)


def rank_of(values: list[float], mine: float, higher_is_better: bool) -> int:
    better = sum(1 for v in values if (v > mine if higher_is_better else v < mine))
    return better + 1


def build(check_only: bool) -> None:
    years = []
    year = FIRST_YEAR
    while True:
        label, gpage, rpage = era(year)
        g = load_gaikyo(gpage)
        if g is None:
            break
        r = load_ruiji(rpage)
        print(f"{label}: 決算状況調 あり / 類似団体 {'あり' if r else 'まだ'}")
        years.append((label, g, r))
        year += 1
    if check_only or not years:
        return

    out_years = [y[0] for y in years]
    ind = {k: {"target": [], "tamaMedian": [], "ruiji": [], "rank": [], "dashCount": []} for k in HIGHER_IS_BETTER}
    counts, sources = [], []
    for label, (rows, gurl), r in years:
        tama = {c: v for c, v in rows.items() if "132012" <= c <= "132292"}
        assert len(tama) == 26, f"{label}: 多摩26市が{len(tama)}市しかありません"
        me = rows[TARGET]
        cat = None
        if r:
            official, members, rurl = r
            cat = members[TARGET][0]
            mem = [c for c, (k, ex) in members.items() if k == cat and not ex and c in rows]
            counts.append(len(mem))
            # 検算: 財政力指数の単純平均が公表値と一致すること
            zr = [rows[c]["zr"] for c in mem if rows[c]["zr"] is not None]
            assert abs(round(sum(zr) / len(zr), 2) - official["zr"]) < 0.015, f"{label}: 類似団体の市の選び方がずれています"
            sources.append(rurl)
        else:
            counts.append(None)
        sources.append(gurl)
        for k, hi in HIGHER_IS_BETTER.items():
            vals = [v[k] if v[k] is not None else (0.0 if k == "sf" else None) for v in tama.values()]
            vals = [v for v in vals if v is not None]
            mine = me[k] if me[k] is not None else 0.0
            ind[k]["target"].append(me[k])
            ind[k]["tamaMedian"].append(round(statistics.median(vals), 2))
            ind[k]["rank"].append(rank_of(vals, mine, hi))
            ind[k]["dashCount"].append(sum(1 for v in tama.values() if v[k] is None))
            if not r:
                ind[k]["ruiji"].append(None)
            elif k == "sf":
                sf = [rows[c]["sf"] or 0.0 for c in mem]
                ind[k]["ruiji"].append(round(sum(sf) / len(sf), 2))
            else:
                ind[k]["ruiji"].append(official[k])

    data = {
        "meta": {
            "years": out_years,
            "ruijiCategory": "都市Ⅳ－３",
            "ruijiCounts": counts,
            "sources": sources,
            "note": "将来負担比率の類似団体平均は計算値（「－」は0）。ほかの類似団体平均は総務省の公表値。",
        },
        "indicators": [{"key": k, **v} for k, v in ind.items()],
    }
    OUT.write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n", encoding="utf-8")
    print(f"書き出し: {OUT.relative_to(ROOT)}（{out_years[0]}〜{out_years[-1]}）")


if __name__ == "__main__":
    p = argparse.ArgumentParser()
    p.add_argument("--check", action="store_true")
    build(p.parse_args().check)
    sys.exit(0)
