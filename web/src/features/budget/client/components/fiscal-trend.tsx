"use client";

import { useRef } from "react";
import type {
  FiscalIndicatorKey,
  FiscalIndicatorSeries,
  FiscalTrendData,
} from "../../shared/types/debt";
import {
  lastIndexWithValue,
  linePath,
  spreadLabels,
  valueRange,
  yearOverYear,
} from "../../shared/utils/fiscal-trend";
import { useElementWidth } from "../hooks/use-element-width";

const INFO: Record<
  FiscalIndicatorKey,
  {
    name: string;
    higherIsBetter: boolean;
    digits: number;
    unit: string;
    limit: string;
    desc: string;
  }
> = {
  zr: {
    name: "財政力指数",
    higherIsBetter: true,
    digits: 2,
    unit: "",
    limit: "1を超えると地方交付税なし",
    desc: "標準的な行政に必要なお金のうち、市の税などでまかなえる割合（3年平均）。1に近いほど、1を超えるほど自前でまかなえます。",
  },
  kj: {
    name: "経常収支比率",
    higherIsBetter: false,
    digits: 1,
    unit: "%",
    limit: "",
    desc: "毎年入るお金のうち、人件費・福祉・借金の返済など毎年決まって出ていくお金に回る割合。高いほど自由に使える分が少なくなります。",
  },
  jk: {
    name: "実質公債費比率",
    higherIsBetter: false,
    digits: 1,
    unit: "%",
    limit: "早期健全化基準 25.0%",
    desc: "収入に対する借金の返済の重さ（3年平均）。25%を超えると早期健全化の対象になります。多摩には返済より基金などが多く、マイナスになる市もあります。",
  },
  sf: {
    name: "将来負担比率",
    higherIsBetter: false,
    digits: 1,
    unit: "%",
    limit: "早期健全化基準 350.0%",
    desc: "収入に対する、市債の残高など将来払う負担の重さ。基金などでまかなえる場合は「－」になります。",
  },
};

const H = 210;
const PL = 8;
const PR = 96;
const PT = 16;
const PB = 24;

function Chart({ s, years }: { s: FiscalIndicatorSeries; years: string[] }) {
  const ref = useRef<HTMLDivElement>(null);
  const w = useElementWidth(ref, 400);
  const info = INFO[s.key];
  const isSf = s.key === "sf";
  const range = valueRange(
    isSf ? [s.ruiji, [0]] : [s.target, s.tamaMedian, s.ruiji]
  );
  const min = isSf ? Math.min(range.min, -3) : range.min;
  const n = years.length;
  const x = (i: number) => PL + (i * (w - PL - PR)) / Math.max(n - 1, 1);
  const y = (v: number) =>
    PT + ((range.max - v) / (range.max - min)) * (H - PT - PB);
  const fmt = (v: number) => `${v.toFixed(info.digits)}${info.unit}`;

  const ends: { y: number; text: string; cls: string }[] = [];
  const ri = lastIndexWithValue(s.ruiji);
  if (ri >= 0) {
    const v = s.ruiji[ri] as number;
    ends.push({ y: y(v), text: fmt(v), cls: "fill-budget-tax" });
  }
  if (isSf) {
    ends.push({
      y: y(0),
      text: "立川・多摩 －",
      cls: "fill-primary-accent font-bold",
    });
  } else {
    ends.push({
      y: y(s.tamaMedian[n - 1]),
      text: fmt(s.tamaMedian[n - 1]),
      cls: "fill-mirai-text-muted",
    });
    const t = s.target[n - 1];
    if (t !== null)
      ends.push({
        y: y(t),
        text: fmt(t),
        cls: "fill-primary-accent font-bold",
      });
  }
  const placed = spreadLabels(
    ends.map((e) => e.y),
    14
  );

  return (
    <div ref={ref} className="w-full">
      <svg
        viewBox={`0 0 ${w} ${H}`}
        className="block h-[210px] w-full overflow-visible"
        role="img"
        aria-label={`${info.name}の${years[0]}年度から${years[n - 1]}年度までの推移`}
      >
        <line
          x1={PL}
          x2={w - PR}
          y1={PT}
          y2={PT}
          className="stroke-mirai-border"
        />
        <line
          x1={PL}
          x2={w - PR}
          y1={H - PB}
          y2={H - PB}
          className="stroke-mirai-border"
        />
        <text x={PL} y={H - 6} className="fill-mirai-text-muted text-[11px]">
          {years[0]}
        </text>
        <text
          x={w - PR}
          y={H - 6}
          textAnchor="end"
          className="fill-mirai-text-muted text-[11px]"
        >
          {years[n - 1]}
        </text>
        <path
          d={linePath(s.ruiji, x, y)}
          fill="none"
          strokeWidth={2}
          strokeDasharray="2 4"
          className="stroke-budget-tax"
        />
        {isSf ? (
          <line
            x1={PL}
            x2={w - PR}
            y1={y(0)}
            y2={y(0)}
            strokeWidth={2}
            strokeDasharray="1 5"
            strokeLinecap="round"
            className="stroke-primary-accent"
          />
        ) : (
          <>
            <path
              d={linePath(s.tamaMedian, x, y)}
              fill="none"
              strokeWidth={2}
              strokeDasharray="6 4"
              className="stroke-mirai-text-muted"
            />
            <path
              d={linePath(s.target, x, y)}
              fill="none"
              strokeWidth={3}
              strokeLinejoin="round"
              className="stroke-primary-accent"
            />
            {s.target.map((v, i) =>
              v === null ? null : (
                <circle
                  key={years[i]}
                  cx={x(i)}
                  cy={y(v)}
                  r={3.5}
                  className="fill-primary-accent"
                />
              )
            )}
          </>
        )}
        {ends.map((e, i) => (
          <text
            key={e.text + e.cls}
            x={w - PR + 6}
            y={placed[i] + 4}
            className={`text-[11px] ${e.cls}`}
          >
            {e.text}
          </text>
        ))}
      </svg>
    </div>
  );
}

function Headline({ s, last }: { s: FiscalIndicatorSeries; last: string }) {
  const info = INFO[s.key];
  const n = s.target.length;
  if (s.key === "sf") {
    const allDash = s.target.every((v) => v === null);
    return (
      <p className="text-2xl font-bold tabular-nums">
        {s.target[n - 1] === null ? "－" : `${s.target[n - 1]}%`}
        <small className="ml-2 text-sm font-normal text-mirai-text-muted">
          （{last}年度。{allDash ? `${n}年続けて「－」。` : ""}
          多摩26市でも{s.dashCount[n - 1]}市が「－」で、中央値も「－」）
        </small>
      </p>
    );
  }
  const now = s.target[n - 1];
  const v = yearOverYear(s.target, info.higherIsBetter);
  const verdict =
    v === "better"
      ? "良くなった"
      : v === "worse"
        ? "悪くなった"
        : v === "same"
          ? "変わらず"
          : "";
  return (
    <p className="text-2xl font-bold tabular-nums">
      {now === null ? "－" : `${now.toFixed(info.digits)}${info.unit}`}
      <small className="ml-2 text-sm font-normal text-mirai-text-muted">
        （{last}年度。多摩26市中{s.rank[n - 1]}位・
        {info.higherIsBetter ? "高い" : "低い"}方から。前の年度より{verdict}）
      </small>
    </p>
  );
}

/** 財政の4指標の推移を、立川市・多摩26市の中央値・全国の類似団体の平均でくらべる */
export function FiscalTrend({ data }: { data: FiscalTrendData }) {
  const { years } = data.meta;
  const first = years[0];
  const last = years[years.length - 1];
  const count = data.meta.ruijiCounts.at(-1);
  return (
    <section className="flex flex-col gap-3">
      <h2 className="text-xl font-bold">
        財政の健康診断の推移（{first}〜{last}年度）
      </h2>
      <p className="text-xs text-mirai-text-muted">
        財政の状態を表す4つの指標を、多摩26市の真ん中の値（中央値）と、全国の似た市の平均とくらべます。全国の似た市とは、総務省が人口と産業の形で分けたグループで、立川市は「
        {data.meta.ruijiCategory}」です
        {count ? `（${last}年度は${count}市）` : ""}。
      </p>
      <div className="flex flex-wrap gap-x-5 gap-y-1 text-sm text-mirai-text-muted">
        <span className="inline-flex items-center gap-1.5">
          <i className="inline-block w-6 border-t-[3px] border-primary-accent" />
          立川市
        </span>
        <span className="inline-flex items-center gap-1.5">
          <i className="inline-block w-6 border-t-2 border-dashed border-mirai-text-muted" />
          多摩26市の中央値
        </span>
        <span className="inline-flex items-center gap-1.5">
          <i className="inline-block w-6 border-t-2 border-dotted border-budget-tax" />
          全国の似た市（{data.meta.ruijiCategory}）の平均
        </span>
      </div>
      <div className="grid gap-3 md:grid-cols-2">
        {data.indicators.map((s) => {
          const info = INFO[s.key];
          return (
            <div
              key={s.key}
              className="flex min-w-0 flex-col gap-1 rounded-2xl border border-mirai-border bg-white p-4"
            >
              <div className="flex flex-wrap items-baseline justify-between gap-2">
                <h3 className="font-bold">{info.name}</h3>
                <span className="text-xs text-mirai-text-muted">
                  {info.limit}
                </span>
              </div>
              <Headline s={s} last={last} />
              <p className="text-xs text-mirai-text-muted">{info.desc}</p>
              <Chart s={s} years={years} />
            </div>
          );
        })}
      </div>
      <ul className="list-disc rounded-2xl border border-mirai-border bg-white p-4 pl-8 text-xs text-mirai-text-muted">
        <li>財政力指数と実質公債費比率は、3年間の平均の値です。</li>
        <li>
          経常収支比率は、臨時財政対策債を収入に入れた値です。立川市は臨時財政対策債を借りていないので、入れない値も同じになります。
        </li>
        <li>
          全国の似た市の平均は、財政力指数・経常収支比率・実質公債費比率は総務省「類似団体別市町村財政指数表」の値です。将来負担比率はこの表に載っていないため、同じグループの市（総務省が平均から外している市を除く）の値を単純に平均して計算しました。「－」の市は0として数えています。
        </li>
        <li>
          順位は、「－」（負担がなく比率がマイナスになる）をいちばん良い扱いにしています。
        </li>
      </ul>
    </section>
  );
}
