import { describe, expect, it } from "vitest";
import {
  lastIndexWithValue,
  linePath,
  spreadLabels,
  valueRange,
  yearOverYear,
} from "./fiscal-trend";

describe("yearOverYear", () => {
  it("高いほど良い指標は、上がれば良くなった", () => {
    expect(yearOverYear([1.16, 1.2], true)).toBe("better");
  });
  it("低いほど良い指標は、上がれば悪くなった", () => {
    expect(yearOverYear([2.7, 3.3], false)).toBe("worse");
    expect(yearOverYear([87.1, 86.6], false)).toBe("better");
  });
  it("同じ値は same、値がなければ null", () => {
    expect(yearOverYear([4.9, 4.9], false)).toBe("same");
    expect(yearOverYear([null, null], false)).toBeNull();
    expect(yearOverYear([3], false)).toBeNull();
  });
});

describe("valueRange", () => {
  it("null を除いて上下に余白をとる", () => {
    const r = valueRange([[1, null, 3], [2]], 0.5);
    expect(r).toEqual({ min: 0, max: 4 });
  });
  it("値がすべて同じなら幅1の余白", () => {
    expect(valueRange([[5, 5]])).toEqual({ min: 4, max: 6 });
  });
  it("値がなければ0〜1", () => {
    expect(valueRange([[null]])).toEqual({ min: 0, max: 1 });
  });
});

describe("spreadLabels", () => {
  it("近すぎるラベルを下にずらし、元の順番で返す", () => {
    expect(spreadLabels([50, 10, 55], 14)).toEqual([50, 10, 64]);
  });
  it("十分離れていればそのまま", () => {
    expect(spreadLabels([10, 40], 14)).toEqual([10, 40]);
  });
});

describe("linePath", () => {
  it("null の年度で線を切る", () => {
    const d = linePath(
      [1, 2, null, 4],
      (i) => i * 10,
      (v) => v
    );
    expect(d).toBe("M0.0 1.0 L10.0 2.0 M30.0 4.0");
  });
});

describe("lastIndexWithValue", () => {
  it("最後に値がある位置を返す", () => {
    expect(lastIndexWithValue([1, 2, null])).toBe(1);
    expect(lastIndexWithValue([null])).toBe(-1);
  });
});
