import { describe, expect, it } from "vitest";
import data from "../data/tachikawa-debt.json";
import type { DebtData } from "../types/debt";
import {
  formatOkuOne,
  isBalanced,
  perPersonMan,
  sankeyLayout,
  shareOf,
} from "./debt-flow";

const debt = data as DebtData;

describe("借金データの検算", () => {
  it.each(debt.years)("$label は はじめ＋借りる−返す＝終わり", (y) => {
    expect(isBalanced(y)).toBe(true);
  });
  it("使いみち別の残りを足すと年度末の見込みになる", () => {
    const sum = debt.balanceByPurpose.reduce((s, p) => s + p.oku, 0);
    expect(sum).toBeCloseTo(debt.kinds.total, 0);
  });
  it("2種類の借金を足すと合計になる", () => {
    expect(debt.kinds.building + debt.kinds.rinzai).toBeCloseTo(
      debt.kinds.total,
      0
    );
  });
  it("今年借りる額の分野別を足すと借りる額になる", () => {
    const sum = debt.newBorrowing.reduce((s, p) => s + p.oku, 0);
    const r8 = debt.years.find((y) => y.label === "令和8年度");
    expect(sum).toBeCloseTo(r8?.borrow ?? 0, 1);
  });
});

describe("isBalanced", () => {
  it("合わない年度は false", () => {
    expect(isBalanced({ ...debt.years[0], end: debt.years[0].end + 1 })).toBe(
      false
    );
  });
});

describe("formatOkuOne / perPersonMan / shareOf", () => {
  it("億円を小数1桁で表す", () => {
    expect(formatOkuOne(254.6)).toBe("254.6億円");
  });
  it("1人あたりを約◯万円で表す", () => {
    expect(perPersonMan(254.6, 185000)).toBe("約14万円");
  });
  it("割合を小数1桁で返し、全体0なら0", () => {
    expect(shareOf(9.8, 254.6)).toBe(3.8);
    expect(shareOf(1, 0)).toBe(0);
  });
});

describe("sankeyLayout", () => {
  const layout = sankeyLayout(
    { start: 279.1, borrow: 7.2, repay: 31.6, end: 254.6 },
    { width: 600, top: 30, height: 250, nodeWidth: 16, gap: 16, minBand: 4 }
  );
  it("左の2本の高さの合計が真ん中の高さになる", () => {
    expect(layout.total.h).toBeCloseTo(layout.previous.h + layout.borrow.h, 5);
  });
  it("細い帯も最低の高さを保つ", () => {
    const tiny = sankeyLayout(
      { start: 100, borrow: 0.1, repay: 0.1, end: 100 },
      { width: 300, top: 0, height: 100, nodeWidth: 10, gap: 8, minBand: 4 }
    );
    expect(tiny.borrow.h).toBe(4);
  });
  it("3列の位置は左端・真ん中・右端", () => {
    expect(layout.xs).toEqual({ left: 0, middle: 292, right: 584 });
  });
});
