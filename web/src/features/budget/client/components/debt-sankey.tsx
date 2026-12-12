"use client";

import { useRef } from "react";
import type { DebtYear } from "../../shared/types/debt";
import { formatOkuOne, sankeyLayout } from "../../shared/utils/debt-flow";
import { useElementWidth } from "../hooks/use-element-width";

const HEIGHT = 330;

/** 借金のお金の流れ（去年までの残り＋今年借りる → 今年返す＋来年に残る） */
export function DebtSankey({ year }: { year: DebtYear }) {
  const ref = useRef<HTMLDivElement>(null);
  const width = useElementWidth(ref, 640);
  const l = sankeyLayout(year, {
    width,
    top: 30,
    height: 250,
    nodeWidth: 16,
    gap: 16,
    minBand: 4,
  });
  const total = year.start + year.borrow;
  const { left, middle, right } = l.xs;
  const nw = l.nodeWidth;
  const labelClass = "fill-mirai-text text-sm font-bold";
  return (
    <div ref={ref} className="w-full">
      <svg
        viewBox={`0 0 ${width} ${HEIGHT}`}
        className="block h-[330px] w-full"
        role="img"
        aria-label={`去年までの残り${formatOkuOne(year.start)}と今年借りる${formatOkuOne(year.borrow)}が合わさって${formatOkuOne(total)}になり、今年返す${formatOkuOne(year.repay)}が出ていき、${formatOkuOne(year.end)}が来年に残る`}
      >
        <path
          d={l.bands.previous.path}
          className="fill-budget-debt-water opacity-50"
        />
        <path
          d={l.bands.borrow.path}
          className="fill-budget-debt-borrow opacity-60"
        />
        <path
          d={l.bands.next.path}
          className="fill-budget-debt-water opacity-50"
        />
        <path
          d={l.bands.repay.path}
          className="fill-budget-debt-repay opacity-60"
        />
        <rect
          x={left}
          y={l.previous.y}
          width={nw}
          height={l.previous.h}
          rx={4}
          className="fill-budget-debt-water"
        />
        <rect
          x={left}
          y={l.borrow.y}
          width={nw}
          height={l.borrow.h}
          rx={2}
          className="fill-budget-debt-borrow"
        />
        <rect
          x={middle}
          y={l.total.y}
          width={nw}
          height={l.total.h}
          rx={4}
          className="fill-budget-debt-water"
        />
        <rect
          x={right}
          y={l.next.y}
          width={nw}
          height={l.next.h}
          rx={4}
          className="fill-budget-debt-water"
        />
        <rect
          x={right}
          y={l.repay.y}
          width={nw}
          height={l.repay.h}
          rx={4}
          className="fill-budget-debt-repay"
        />
        <text x={left + nw + 8} y={l.previous.y + 20} className={labelClass}>
          去年までの残り
        </text>
        <text x={left + nw + 8} y={l.previous.y + 40} className={labelClass}>
          {formatOkuOne(year.start)}
        </text>
        <text
          x={left + nw + 8}
          y={l.borrow.y + l.borrow.h + 18}
          className={labelClass}
        >
          今年借りる {formatOkuOne(year.borrow)}
        </text>
        <text
          x={width / 2}
          y={l.total.y - 12}
          textAnchor="middle"
          className={labelClass}
        >
          借金の合計 {formatOkuOne(total)}
        </text>
        <text
          x={right - 8}
          y={l.next.y + 20}
          textAnchor="end"
          className={labelClass}
        >
          来年に残る
        </text>
        <text
          x={right - 8}
          y={l.next.y + 40}
          textAnchor="end"
          className={labelClass}
        >
          {formatOkuOne(year.end)}
        </text>
        <text
          x={right - 8}
          y={l.repay.y + l.repay.h / 2 + 5}
          textAnchor="end"
          className={labelClass}
        >
          今年返す {formatOkuOne(year.repay)}
        </text>
      </svg>
    </div>
  );
}
