/** 借金のしくみページ（/budget/debt）のデータ。金額の単位はすべて億円 */
export interface DebtYear {
  label: string;
  kind: "決算" | "予算";
  start: number;
  borrow: number;
  repay: number;
  end: number;
  /** 利子。わからない年度は null */
  interest: number | null;
  caption: string;
  note: string | null;
}

export interface DebtPurpose {
  label: string;
  category: string;
  oku: number;
  rinzai?: boolean;
}

export interface LawIndicator {
  name: string;
  description: string;
  /** 「－」（赤字や負担がない）は null */
  value: number | null;
  valueNote: string | null;
  yellow: number;
  red: number | null;
}

export interface DebtData {
  meta: {
    updated: string;
    population: number;
    sources: { label: string; url: string }[];
  };
  years: DebtYear[];
  kinds: { label: string; total: number; building: number; rinzai: number };
  newBorrowing: DebtPurpose[];
  balanceByPurpose: DebtPurpose[];
  obligations: {
    label: string;
    debt: number;
    futurePayments: number;
    sewer: number;
    total: number;
  };
  health: {
    label: string;
    zaiseiryoku: { value: number; previous: number };
    keijo: {
      value: number;
      previous: number;
      peers: { name: string; value: number }[];
      peerAverage: number;
    };
    jissitsuKosaihi: { label: string; value: number }[];
    law: LawIndicator[];
  };
}

/** 財政4指標の推移（/budget/compare）。tools/budget/build_fiscal_trend.py が作る */
export type FiscalIndicatorKey = "zr" | "kj" | "jk" | "sf";

export interface FiscalIndicatorSeries {
  key: FiscalIndicatorKey;
  /** 立川市。「－」は null */
  target: (number | null)[];
  tamaMedian: number[];
  /** 類似団体の平均。表がまだ出ていない年度は null */
  ruiji: (number | null)[];
  rank: number[];
  dashCount: number[];
}

export interface FiscalTrendData {
  meta: {
    years: string[];
    ruijiCategory: string;
    ruijiCounts: (number | null)[];
    sources: string[];
    note: string;
  };
  indicators: FiscalIndicatorSeries[];
}
