"use client";

import type { Route } from "next";
import Link from "next/link";
import { useState } from "react";
import { Button } from "@/components/ui/button";
import { routes } from "@/lib/routes";
import type { DebtData, DebtPurpose, DebtYear } from "../../shared/types/debt";
import {
  formatOkuOne,
  perPersonMan,
  shareOf,
} from "../../shared/utils/debt-flow";
import { yearOverYear } from "../../shared/utils/fiscal-trend";
import { DebtSankey } from "./debt-sankey";

const cardClass = "rounded-2xl border border-mirai-border bg-white p-5";
/** タンクの絵：300億円でいっぱい（内側の高さ240） */
const TANK_FULL = 300;

function Tank({ year }: { year: DebtYear }) {
  const h = (year.end / TANK_FULL) * 240;
  const y = 340 - h;
  return (
    <svg
      viewBox="0 0 520 400"
      className="h-auto w-full"
      role="img"
      aria-label="借金のタンクの絵。上の管から借りたお金が入り、下の蛇口から返したお金が出ていく。利子はタンクの外へ出ていく"
    >
      <ellipse cx={250} cy={372} rx={170} ry={14} className="fill-black/25" />
      <path
        d="M20 40 H190 V78"
        fill="none"
        strokeWidth={22}
        strokeLinejoin="round"
        className="stroke-budget-debt-borrow"
      />
      <text x={22} y={22} className="fill-white text-[17px] font-bold">
        借りる（市債）
      </text>
      <text x={22} y={76} className="fill-white text-[22px] font-bold">
        +{year.borrow.toFixed(1)}億円
      </text>
      <rect
        x={130}
        y={70}
        width={240}
        height={270}
        rx={18}
        strokeWidth={5}
        className="fill-black/40 stroke-white/70"
      />
      <rect
        x={133}
        y={y}
        width={234}
        height={h - 3}
        className="fill-budget-debt-water transition-all duration-700 motion-reduce:transition-none"
      />
      <rect
        x={133}
        y={y}
        width={234}
        height={6}
        className="fill-budget-debt-water-light transition-all duration-700 motion-reduce:transition-none"
      />
      <line
        x1={370}
        x2={384}
        y1={100}
        y2={100}
        strokeWidth={2}
        className="stroke-white/70"
      />
      <text x={388} y={105} className="fill-white/80 text-[13px]">
        300億
      </text>
      <line
        x1={370}
        x2={384}
        y1={220}
        y2={220}
        strokeWidth={2}
        className="stroke-white/70"
      />
      <text x={388} y={225} className="fill-white/80 text-[13px]">
        150億
      </text>
      <text
        x={250}
        y={300}
        textAnchor="middle"
        className="fill-white text-[26px] font-bold"
      >
        {formatOkuOne(year.end)}
      </text>
      <path
        d="M370 318 H440 V352"
        fill="none"
        strokeWidth={22}
        strokeLinejoin="round"
        className="stroke-budget-debt-repay"
      />
      <text
        x={512}
        y={296}
        textAnchor="end"
        className="fill-white text-[17px] font-bold"
      >
        返す（元金）
      </text>
      <text
        x={512}
        y={272}
        textAnchor="end"
        className="fill-white text-[22px] font-bold"
      >
        −{year.repay.toFixed(1)}億円
      </text>
      <circle cx={60} cy={300} r={26} className="fill-budget-debt-interest" />
      <text
        x={60}
        y={306}
        textAnchor="middle"
        className="fill-mirai-text text-base font-bold"
      >
        利子
      </text>
      <text x={20} y={350} className="fill-white/80 text-sm">
        タンクの外へ
      </text>
      {year.interest !== null && (
        <text x={20} y={370} className="fill-white/80 text-sm">
          {year.interest.toFixed(1)}億円
        </text>
      )}
    </svg>
  );
}

function PurposeRows({
  items,
  barClass,
}: {
  items: DebtPurpose[];
  barClass: string;
}) {
  const max = Math.max(...items.map((p) => p.oku));
  return (
    <div className="flex flex-col gap-2.5">
      {items.map((p) => (
        <div
          key={p.label}
          className="grid grid-cols-[minmax(0,10em)_minmax(0,1fr)_4.5em] items-center gap-2.5"
        >
          <div className="text-sm leading-snug">
            {p.label}
            <small className="block text-xs text-mirai-text-muted">
              {p.category}
            </small>
          </div>
          <div className="h-6 overflow-hidden rounded-lg bg-mirai-surface-muted">
            <div
              className={`h-full rounded-lg ${p.rinzai ? "bg-budget-debt-borrow" : barClass}`}
              style={{ width: `${(p.oku / max) * 100}%` }}
            />
          </div>
          <div className="text-right text-sm font-bold tabular-nums">
            {p.oku.toFixed(1)}億
          </div>
        </div>
      ))}
    </div>
  );
}

function verdictText(v: ReturnType<typeof yearOverYear>) {
  if (v === "better") return "良くなりました";
  if (v === "worse") return "悪くなりました";
  if (v === "same") return "変わりません";
  return "";
}

/** 市の借金のしくみ（子ども向け）。一般的な説明のあとに「立川市の場合」を置く */
export function DebtExplainer({ data }: { data: DebtData }) {
  const [selected, setSelected] = useState(data.years.length - 1);
  const year = data.years[selected];
  const budgetYear =
    data.years.find((y) => y.kind === "予算") ?? data.years.at(-1);
  if (!budgetYear) return null;
  const { health } = data;
  const zr = health.zaiseiryoku;
  const kj = health.keijo;
  const jk = health.jissitsuKosaihi;
  const jkNow = jk[jk.length - 1];
  const peerRank = kj.peers.findIndex((p) => p.name === "立川市") + 1;
  const peerMin = 75;
  const peerSpan = 25;

  return (
    <div className="flex flex-col gap-10">
      <header className="-mx-4 flex flex-col gap-6 rounded-none bg-budget-debt-deep px-5 py-8 text-white md:mx-0 md:rounded-3xl md:px-8">
        <div className="grid items-center gap-6 md:grid-cols-[minmax(0,1fr)_minmax(0,1.2fr)]">
          <div className="flex flex-col gap-3">
            <h1 className="text-3xl font-black leading-tight md:text-4xl">
              市の借金は、タンクの水みたいなもの
            </h1>
            <p className="text-white/85">
              どの市や町も、学校や道路をつくるためにお金を借りています。借りるとタンクの水が増えて、返すと減る。タンクに残っているのが「借金の残り」です。
            </p>
            <p className="text-sm font-bold text-budget-debt-water-light">
              立川市の場合は
            </p>
            <p className="text-5xl font-black leading-none md:text-6xl">
              {year.end.toFixed(1)}
              <span className="ml-1 text-2xl">億円</span>
            </p>
            <p className="text-white/85">{year.caption}</p>
            <fieldset className="flex flex-wrap gap-2">
              <legend className="sr-only">年度をえらぶ</legend>
              {data.years.map((y, i) => (
                <Button
                  key={y.label}
                  size="sm"
                  variant={i === selected ? "secondary" : "outline"}
                  aria-pressed={i === selected}
                  onClick={() => setSelected(i)}
                  className={
                    i === selected
                      ? "min-h-11"
                      : "min-h-11 border-white/70 bg-transparent text-white hover:bg-white/10 hover:text-white"
                  }
                >
                  {y.label}（{y.kind}）
                </Button>
              ))}
            </fieldset>
            <dl className="grid max-w-sm grid-cols-[auto_1fr] gap-x-4 gap-y-0.5 tabular-nums">
              <dt className="text-white/75">年度のはじめの残り</dt>
              <dd className="text-right font-bold">
                {formatOkuOne(year.start)}
              </dd>
              <dt className="text-white/75">借りる</dt>
              <dd className="text-right font-bold">
                +{formatOkuOne(year.borrow)}
              </dd>
              <dt className="text-white/75">返す（元金）</dt>
              <dd className="text-right font-bold">
                −{formatOkuOne(year.repay)}
              </dd>
              <dt className="border-t border-white/40 pt-1">
                年度の終わりの残り
              </dt>
              <dd className="border-t border-white/40 pt-1 text-right font-bold">
                {formatOkuOne(year.end)}
              </dd>
            </dl>
            {year.note && <p className="text-xs text-white/75">{year.note}</p>}
            <p className="text-xs text-white/75">
              市民1人あたりにすると
              {perPersonMan(year.end, data.meta.population)}
              です（人口を約18.5万人として計算）。
            </p>
          </div>
          <Tank year={year} />
        </div>
      </header>

      <section className="grid gap-6 md:grid-cols-2">
        <div className="flex flex-col gap-3">
          <h2 className="text-2xl font-black">
            どうして借金をして建物をつくるの？
          </h2>
          <p>
            体育館や学校は、40年以上使います。建てる年にお金を全部はらうと、その年の人だけが負担して、あとから使う人は1円もはらわないことになります。
          </p>
          <p>
            借金にして何年もかけて返せば、
            <b className="text-budget-debt-repay">
              いま使う人と、これから使う人が、少しずつ同じように負担
            </b>
            できます。借金は「悪いもの」ではなく、こういう役目があるので、どの市や町も上手に使っています。立川市の資料でも、これが借金の大事な役目だと説明しています。
          </p>
        </div>
        <div className={`${cardClass} flex flex-col gap-3`}>
          <h3 className="font-bold">
            返すお金を、毎年の市民で分けあうイメージ
          </h3>
          <div className="flex h-28 items-end gap-1.5" aria-hidden="true">
            {["1年目", "5年目", "10年目", "20年目", "30年目"].map((t) => (
              <div
                key={t}
                className="flex h-2/5 flex-1 items-end justify-center rounded-t-md bg-budget-debt-interest pb-1 text-xs font-bold"
              >
                {t}
              </div>
            ))}
          </div>
          <p className="text-xs text-mirai-text-muted">
            毎年ほぼ同じ高さで返していきます（説明のための図で、実際の金額ではありません）。
          </p>
          <p>
            借りたお金には<b>利子</b>
            がつきます。利子は「貸してくれてありがとう」のお礼で、はらっても借金の残りは減りません。だからタンクの絵では、利子だけ外に出ています。
          </p>
        </div>
      </section>

      <section className="flex flex-col gap-3">
        <h2 className="text-2xl font-black">借金のお金の流れ</h2>
        <p>
          その年に借りる額より返す額が多ければ、借金の残りは減ります。反対に、大きな建物をつくる年は借りる額が多くなって、残りが増えることもあります。
        </p>
        <h3 className="text-lg font-bold">
          立川市の場合（{budgetYear.label}の予算）
        </h3>
        <p>
          今年借りる
          <b className="text-budget-debt-borrow">
            {formatOkuOne(budgetYear.borrow)}
          </b>
          より、今年返す
          <b className="text-budget-debt-repay">
            {formatOkuOne(budgetYear.repay)}
          </b>
          のほうがずっと多いので、借金の残りは
          <b className="text-budget-debt-water">
            {formatOkuOne(budgetYear.start - budgetYear.end)}
          </b>
          減ります。
        </p>
        <div className={cardClass}>
          <DebtSankey year={budgetYear} />
          {budgetYear.interest !== null && (
            <p className="mt-3 rounded-xl border-2 border-dashed border-budget-debt-interest px-4 py-2 text-sm">
              使いみち自由なお金から、
              <b>利子 {formatOkuOne(budgetYear.interest)}</b>
              （タンクには関係なく、外へ出ていく）。予算の「公債費」は、返す元金と利子をたしたものです。
            </p>
          )}
        </div>
      </section>

      <section className="flex flex-col gap-3">
        <h2 className="text-2xl font-black">市の借金には2種類ある</h2>
        <div className="grid gap-4 md:grid-cols-2">
          <div className="rounded-2xl bg-budget-debt-repay p-5 text-white">
            <h3 className="text-xl font-bold">ものをつくる借金</h3>
            <p>
              学校・ごみ処理施設・道路など、長く使うものをつくるときに借ります。立川市の資料では「普通債」とよびます。
            </p>
          </div>
          <div className="rounded-2xl border-[3px] border-budget-debt-borrow bg-white p-5">
            <h3 className="text-xl font-bold">臨財債（りんざいさい）</h3>
            <p>
              国から来るはずのお金（地方交付税）が足りない分を、代わりに借りるもの。正式には「臨時財政対策債」です。
            </p>
          </div>
        </div>
        <p>
          どちらが多いかは、市や町によってかなりちがいます。国からのお金（地方交付税）にたよる割合が大きいところほど、臨財債が多くなりやすいです。
        </p>
        <h3 className="text-lg font-bold">
          立川市の場合：ほとんどが「ものをつくる借金」
        </h3>
        <div className="flex flex-wrap justify-between gap-x-3 text-sm font-bold">
          <span>
            立川市（{data.kinds.label} {formatOkuOne(data.kinds.total)}）
          </span>
          <span className="text-mirai-text-muted">
            臨財債は約{Math.round(shareOf(data.kinds.rinzai, data.kinds.total))}
            %
          </span>
        </div>
        <div className="flex h-12 overflow-hidden rounded-xl text-sm font-bold">
          <div
            className="flex items-center whitespace-nowrap bg-budget-debt-repay px-3 text-white"
            style={{
              width: `${shareOf(data.kinds.building, data.kinds.total)}%`,
            }}
          >
            ものをつくる借金 {formatOkuOne(data.kinds.building)}
          </div>
          <div className="flex-1 bg-budget-debt-borrow" />
        </div>
        <h3 className="mt-2 text-lg font-bold">
          どうして立川市は臨財債が少ないの？
        </h3>
        <p>
          立川市は、国が決めた「必要なお金」を、市の収入だけでまかなえている市です。こういう市を
          <b>不交付団体</b>
          といい、国からの地方交付税はもらっていません。もらうはずのお金がないので、その代わりに借りる臨財債も、ほとんど借りていません。いま残っている
          {formatOkuOne(data.kinds.rinzai)}
          は、昔に借りた分を返している途中のものです。
        </p>
      </section>

      <section className="flex flex-col gap-4">
        <h2 className="text-2xl font-black">
          借りたお金は、何に使われている？
        </h2>
        <p>
          市の借金は、学校・ごみ処理施設・道路など、その市が長く使うものに使われます。何に多く使っているかを見ると、その市がどんなものをつくってきたかがわかります。
        </p>
        <div className="grid gap-6 md:grid-cols-2">
          <div className="flex flex-col gap-3">
            <h3 className="text-lg font-bold">
              立川市の場合：今年借りる{formatOkuOne(budgetYear.borrow)}
            </h3>
            <PurposeRows
              items={data.newBorrowing}
              barClass="bg-budget-debt-borrow"
            />
            <p className="text-xs text-mirai-text-muted">
              こんぴら橋会館の改修、川越道緑地の整備、古民家園の管理施設の改修、第二小学校などの複合施設の整備などに使います。
            </p>
          </div>
          <div className="flex flex-col gap-3">
            <h3 className="text-lg font-bold">
              立川市の場合：残っている借金は、何をつくった分？
            </h3>
            <PurposeRows
              items={data.balanceByPurpose}
              barClass="bg-budget-debt-repay"
            />
            <p className="text-xs text-mirai-text-muted">
              {data.kinds.label}
              。「令和7年度に借りた分」は、予算書ではまだ分野ごとに分けられていません。
            </p>
          </div>
        </div>
      </section>

      <section className="flex flex-col gap-4">
        <h2 className="text-2xl font-black">市のお金の「健康診断」</h2>
        <p>
          お医者さんが身長や血圧をはかるように、市のお金にも健康をはかる数字があります。どの市や町も、毎年同じものさしではかっています。
        </p>
        <h3 className="text-lg font-bold">立川市の場合（{health.label}）</h3>
        <div className="grid gap-4 md:grid-cols-3">
          <div className={`${cardClass} flex flex-col gap-2`}>
            <h4 className="text-lg font-bold">財政力指数</h4>
            <p className="text-4xl font-black tabular-nums">
              {zr.value.toFixed(3)}
            </p>
            <p className="text-sm">
              自分の力でお金を集められるか。1に近いほど力が強く、
              <b>1をこえると、国の「必要なお金」を自分の収入だけでまかなえる</b>
              ということ。
            </p>
            <div className="relative mt-1 h-4 rounded-full bg-mirai-surface-muted">
              <div
                className="absolute inset-y-0 left-0 rounded-full bg-budget-debt-repay"
                style={{ width: `${(zr.value / 1.5) * 100}%` }}
              />
              <div className="absolute inset-y-[-5px] left-[66.6%] w-[3px] bg-budget-debt-borrow" />
            </div>
            <div className="flex justify-between text-xs text-mirai-text-muted">
              <span>0</span>
              <span>1（ここをこえると自立）</span>
              <span>1.5</span>
            </div>
            <p className="text-xs text-mirai-text-muted">
              3年間の平均。前の年（{zr.previous.toFixed(3)}）より
              {verdictText(yearOverYear([zr.previous, zr.value], true))}。
            </p>
          </div>
          <div className={`${cardClass} flex flex-col gap-2`}>
            <h4 className="text-lg font-bold">経常収支比率</h4>
            <p className="text-4xl font-black tabular-nums">
              {kj.value.toFixed(1)}
              <span className="text-lg">%</span>
            </p>
            <p className="text-sm">
              毎年かならず出ていくお金（人件費・福祉・借金の返済など）の割合。
              <b>高いほど、新しいことに使える自由なお金が少ない</b>。
            </p>
            <div className="flex flex-col gap-1">
              {kj.peers.map((p) => (
                <div
                  key={p.name}
                  className={`grid grid-cols-[4.8em_minmax(0,1fr)_3.4em] items-center gap-2 text-sm ${p.name === "立川市" ? "font-black" : ""}`}
                >
                  <span>{p.name}</span>
                  <span className="h-3.5 rounded-full bg-mirai-surface-muted">
                    <span
                      className={`block h-full rounded-full ${p.name === "立川市" ? "bg-budget-debt-repay" : "bg-budget-debt-interest"}`}
                      style={{
                        width: `${((p.value - peerMin) / peerSpan) * 100}%`,
                      }}
                    />
                  </span>
                  <span className="text-right tabular-nums">
                    {p.value.toFixed(1)}%
                  </span>
                </div>
              ))}
            </div>
            <p className="text-xs text-mirai-text-muted">
              多摩地域の似た10市（臨財債などを除いて計算した値）。立川市は低いほうから
              {peerRank}
              番目、10市の平均は{kj.peerAverage}
              %。差が見やすいように、棒は{peerMin}
              %から始めています。前の年は{kj.previous}%でした。
            </p>
          </div>
          <div className={`${cardClass} flex flex-col gap-2`}>
            <h4 className="text-lg font-bold">実質公債費比率</h4>
            <p className="text-4xl font-black tabular-nums">
              {jkNow.value.toFixed(1)}
              <span className="text-lg">%</span>
            </p>
            <p className="text-sm">
              収入のうち、借金の返済にどれだけ使っているか。<b>高いほど重い</b>
              。25%をこえると「イエローカード」です。
            </p>
            <div className="flex flex-col gap-1">
              {jk.map((p, i) => (
                <div
                  key={p.label}
                  className={`grid grid-cols-[4.8em_minmax(0,1fr)_3.4em] items-center gap-2 text-sm ${i === jk.length - 1 ? "font-black" : ""}`}
                >
                  <span>{p.label}</span>
                  <span className="h-3.5 rounded-full bg-mirai-surface-muted">
                    <span
                      className="block h-full rounded-full bg-budget-debt-repay"
                      style={{ width: `${(p.value / 5) * 100}%` }}
                    />
                  </span>
                  <span className="text-right tabular-nums">
                    {p.value.toFixed(1)}%
                  </span>
                </div>
              ))}
            </div>
            <p className="text-xs text-mirai-text-muted">
              低いけれど、少しずつ上がっています。新しい建物の借金を返す時期に入っているためです。
            </p>
          </div>
        </div>

        <h3 className="mt-4 text-xl font-black">
          法律で決まった、4つの「健康診断」
        </h3>
        <p>
          市のお金には、法律で毎年はかって公表することが決められた4つの数字があります。基準をこえると、イエローカードやレッドカードが出ます。表の「立川市」の列が、立川市の場合の数字です。
        </p>
        <div className="grid gap-4 lg:grid-cols-[minmax(0,1fr)_minmax(0,2.2fr)]">
          <div className="flex flex-col gap-3">
            <div className="rounded-2xl bg-budget-card-yellow p-5">
              <h4 className="text-lg font-bold">イエローカード</h4>
              <p className="text-sm">
                <b>早期健全化基準</b>をこえると、自分で立て直しの計画をつくる
              </p>
            </div>
            <div className="rounded-2xl bg-budget-card-red p-5 text-white">
              <h4 className="text-lg font-bold">レッドカード</h4>
              <p className="text-sm">
                <b>財政再生基準</b>をこえると、国の関わりのもとで立て直す
              </p>
            </div>
          </div>
          <div className="flex flex-col gap-2.5">
            {health.law.map((r) => (
              <div
                key={r.name}
                className={`${cardClass} grid grid-cols-3 items-center gap-x-3 gap-y-1 sm:grid-cols-[minmax(0,1.6fr)_repeat(3,minmax(0,1fr))]`}
              >
                <div className="col-span-3 sm:col-span-1">
                  <h4 className="font-bold">{r.name}</h4>
                  <p className="text-xs text-mirai-text-muted">
                    {r.description}
                  </p>
                </div>
                <div className="text-center text-xs text-mirai-text-muted">
                  立川市
                  <b className="block text-2xl text-budget-debt-repay">
                    {r.value === null ? "－" : `${r.value.toFixed(1)}%`}
                  </b>
                  {r.valueNote}
                </div>
                <div className="text-center text-xs text-mirai-text-muted">
                  イエロー
                  <b className="block text-xl text-budget-card-yellow-ink">
                    {r.yellow.toFixed(2)}%
                  </b>
                </div>
                <div className="text-center text-xs text-mirai-text-muted">
                  レッド
                  <b className="block text-xl text-budget-card-red">
                    {r.red === null ? "なし" : `${r.red.toFixed(1)}%`}
                  </b>
                </div>
                {r.value !== null && r.red !== null && (
                  <div
                    className="relative col-span-3 mt-1 h-3 rounded-full bg-mirai-surface-muted sm:col-span-4"
                    aria-hidden="true"
                  >
                    <div
                      className="absolute inset-y-0 left-0 rounded-full bg-budget-debt-repay"
                      style={{ width: `${(r.value / (r.red + 5)) * 100}%` }}
                    />
                    <div
                      className="absolute inset-y-[-4px] w-[3px] bg-budget-card-yellow-ink"
                      style={{ left: `${(r.yellow / (r.red + 5)) * 100}%` }}
                    />
                    <div
                      className="absolute inset-y-[-4px] w-[3px] bg-budget-card-red"
                      style={{ left: `${(r.red / (r.red + 5)) * 100}%` }}
                    />
                  </div>
                )}
              </div>
            ))}
          </div>
        </div>
        <p className="text-xs text-mirai-text-muted">
          {health.label}
          。「－」は赤字や負担がなく、数字がマイナスになることを表します。イエローカードの基準のうち赤字の2つは、市の大きさによって少しずつちがいます。
        </p>
        <Link
          href={routes.budgetCompare() as Route}
          className="text-sm text-primary-accent underline underline-offset-2"
        >
          大人向け：多摩26市や全国の似た市と、9年分くらべる
        </Link>
      </section>

      <section className="flex flex-col gap-3">
        <h2 className="text-2xl font-black">
          もっと知りたい人へ：借金のほかにも「払うと決まっているお金」がある
        </h2>
        <p>
          市には、何年もつづく契約で、来年からはらうと決まっているお金（
          <b>債務負担行為</b>
          ）もあります。立川市の場合は、新しいごみ処理施設をつくって運営してもらう契約などで、市の借金より大きい
          {formatOkuOne(data.obligations.futurePayments)}
          あります。下水道の借金も別に
          {formatOkuOne(data.obligations.sewer)}あります（どれも
          {data.obligations.label}）。
        </p>
        <p className="text-sm font-bold">
          立川市が将来はらうお金の合計 {formatOkuOne(data.obligations.total)}（
          {data.obligations.label}）
        </p>
        <div className="flex h-12 overflow-hidden rounded-xl text-sm font-bold">
          {[
            {
              label: "市の借金",
              v: data.obligations.debt,
              c: "bg-budget-debt-water text-white",
            },
            {
              label: "債務負担行為",
              v: data.obligations.futurePayments,
              c: "bg-budget-debt-interest",
            },
            {
              label: "下水道",
              v: data.obligations.sewer,
              c: "bg-budget-sai text-white",
            },
          ].map((s) => (
            <div
              key={s.label}
              className={`flex items-center overflow-hidden whitespace-nowrap px-2 ${s.c}`}
              style={{
                width: `${shareOf(s.v, data.obligations.total)}%`,
              }}
            >
              {s.label} {Math.round(s.v)}億
            </div>
          ))}
        </div>
        <dl className="mt-2 grid gap-x-4 gap-y-2 sm:grid-cols-[9em_minmax(0,1fr)]">
          <dt className="font-black">市債（しさい）</dt>
          <dd>市がする借金のこと。</dd>
          <dt className="font-black">公債費（こうさいひ）</dt>
          <dd>借金を返すお金。元金と利子をあわせたもの。</dd>
          <dt className="font-black">元金（がんきん）</dt>
          <dd>借りたお金そのもの。返すと借金の残りが減る。</dd>
          <dt className="font-black">利子（りし）</dt>
          <dd>借りたお礼にはらうお金。はらっても残りは減らない。</dd>
          <dt className="font-black">不交付団体</dt>
          <dd>
            自分の収入でやっていけるので、国から地方交付税をもらわない自治体。
          </dd>
        </dl>
      </section>

      <footer className="flex flex-col gap-2 text-sm text-mirai-text-muted">
        <h2 className="text-base font-bold text-mirai-text">出典</h2>
        <ul className="list-disc pl-5">
          {data.meta.sources.map((s) => (
            <li key={s.url}>
              <a
                href={s.url}
                target="_blank"
                rel="noopener noreferrer"
                className="break-all underline underline-offset-2"
              >
                {s.label}
              </a>
            </li>
          ))}
        </ul>
        <p>
          令和8年度の数字は、予算をつくったときの見込みです。令和6年度に返した額は、年度のはじめと終わりの残りから計算しました。「ものをつくる借金」には、令和7年度に借りた分（分野はまだ分けられていない）も入れています。
        </p>
      </footer>
    </div>
  );
}
