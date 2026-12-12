/** 前の年度と比べた良し悪し。値がない年度があれば null */
export function yearOverYear(
  values: (number | null)[],
  higherIsBetter: boolean
): "better" | "worse" | "same" | null {
  if (values.length < 2) return null;
  const now = values[values.length - 1];
  const prev = values[values.length - 2];
  if (now === null || prev === null) return null;
  if (now === prev) return "same";
  return now > prev === higherIsBetter ? "better" : "worse";
}

/** 折れ線の縦軸の範囲。上下に幅の pad 割合だけ余白をとる */
export function valueRange(
  series: (number | null)[][],
  pad = 0.12
): { min: number; max: number } {
  const all = series.flat().filter((v): v is number => v !== null);
  if (all.length === 0) return { min: 0, max: 1 };
  const lo = Math.min(...all);
  const hi = Math.max(...all);
  const p = (hi - lo) * pad || 1;
  return { min: lo - p, max: hi + p };
}

/** 右端のラベルが重ならないよう、上から順に minGap 以上あける */
export function spreadLabels(ys: number[], minGap: number): number[] {
  const order = ys.map((y, i) => ({ y, i })).sort((a, b) => a.y - b.y);
  for (let k = 1; k < order.length; k++) {
    if (order[k].y - order[k - 1].y < minGap) {
      order[k].y = order[k - 1].y + minGap;
    }
  }
  const out = [...ys];
  for (const o of order) out[o.i] = o.y;
  return out;
}

/** null の年度で線を切る折れ線の path */
export function linePath(
  values: (number | null)[],
  x: (i: number) => number,
  y: (v: number) => number
): string {
  let d = "";
  let pen = false;
  values.forEach((v, i) => {
    if (v === null) {
      pen = false;
      return;
    }
    d += `${pen ? "L" : "M"}${x(i).toFixed(1)} ${y(v).toFixed(1)} `;
    pen = true;
  });
  return d.trim();
}

/** 値がある最後の年度の位置。なければ -1 */
export function lastIndexWithValue(values: (number | null)[]): number {
  for (let i = values.length - 1; i >= 0; i--) {
    if (values[i] !== null) return i;
  }
  return -1;
}
