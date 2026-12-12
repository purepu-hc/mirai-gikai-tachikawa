import type { DebtYear } from "../types/debt";

/** 「はじめの残り＋借りる−返す＝終わりの残り」が0.15億円以内で合うか */
export function isBalanced(year: DebtYear): boolean {
  return Math.abs(year.start + year.borrow - year.repay - year.end) < 0.15;
}

/** 億円を小数1桁で表す（例: 254.6億円） */
export function formatOkuOne(oku: number): string {
  return `${oku.toFixed(1)}億円`;
}

/** 市民1人あたりの額を、万円単位で四捨五入した「約◯万円」で表す */
export function perPersonMan(oku: number, population: number): string {
  const yen = (oku * 1e8) / population;
  return `約${Math.round(yen / 10000)}万円`;
}

/** 全体に占める割合（%、小数1桁）。全体が0なら0 */
export function shareOf(part: number, total: number): number {
  if (total <= 0) return 0;
  return Math.round((part / total) * 1000) / 10;
}

export interface Band {
  path: string;
}

export interface SankeyLayout {
  previous: { y: number; h: number };
  borrow: { y: number; h: number };
  total: { y: number; h: number };
  next: { y: number; h: number };
  repay: { y: number; h: number };
  bands: { previous: Band; borrow: Band; next: Band; repay: Band };
  xs: { left: number; middle: number; right: number };
  nodeWidth: number;
}

function band(x1: number, y1: number, x2: number, y2: number, h: number): Band {
  const m = (x1 + x2) / 2;
  return {
    path: `M${x1} ${y1} C${m} ${y1} ${m} ${y2} ${x2} ${y2} L${x2} ${y2 + h} C${m} ${y2 + h} ${m} ${y1 + h} ${x1} ${y1 + h}Z`,
  };
}

/**
 * 借金の流れ（去年までの残り＋今年借りる → 合計 → 今年返す＋来年に残る）の図の座標。
 * 細い帯も見えるように、帯の高さは minBand 以上にする。
 */
export function sankeyLayout(
  year: Pick<DebtYear, "start" | "borrow" | "repay" | "end">,
  opts: {
    width: number;
    top: number;
    height: number;
    nodeWidth: number;
    gap: number;
    minBand: number;
  }
): SankeyLayout {
  const { width, top, height, nodeWidth, gap, minBand } = opts;
  const total = year.start + year.borrow;
  const k = height / total;
  const h = (v: number) => Math.max(v * k, minBand);
  const left = 0;
  const middle = width / 2 - nodeWidth / 2;
  const right = width - nodeWidth;
  const previous = { y: top, h: h(year.start) };
  const borrow = { y: top + previous.h + gap, h: h(year.borrow) };
  const totalNode = { y: top + gap / 2, h: previous.h + borrow.h };
  const next = { y: top, h: h(year.end) };
  const repay = { y: top + next.h + gap, h: h(year.repay) };
  return {
    previous,
    borrow,
    total: totalNode,
    next,
    repay,
    bands: {
      previous: band(
        left + nodeWidth,
        previous.y,
        middle,
        totalNode.y,
        previous.h
      ),
      borrow: band(
        left + nodeWidth,
        borrow.y,
        middle,
        totalNode.y + previous.h,
        borrow.h
      ),
      next: band(middle + nodeWidth, totalNode.y, right, next.y, next.h),
      repay: band(
        middle + nodeWidth,
        totalNode.y + next.h,
        right,
        repay.y,
        totalNode.h - next.h
      ),
    },
    xs: { left, middle, right },
    nodeWidth,
  };
}
