/**
 * 立川市議会の基本データ（会期・委員会・会派）。
 * いずれも立川市議会の公式ページを確認して手で記載したもの（AI不使用）。
 * 構成が変わったら、出典ページを見てここを更新する。
 */

export type CouncilSessionDef = {
  name: string;
  slug: string;
  startDate: string;
  endDate: string | null;
  /** 議案番号の前に付ける年（議案番号は年ごとに振り直されるため） */
  eraYearLabel: string;
  /** 議案一覧ページ */
  billListUrl: string;
  /** 請願・陳情一覧ページ（ある会期のみ） */
  petitionListUrl?: string;
  /**
   * いまの会期（サイトの「いまの議会」）にするか。
   * 過去の会期を取り込むときは false にして、いまの会期を上書きしないようにする
   */
  isCurrent: boolean;
  /**
   * この会期の議案一覧に出てくる、いまは無い委員会（名称変更前の委員会や、廃止した特別委員会）。
   * 付託先として登録だけし、委員会の一覧には出さない（is_active = false）
   */
  pastCommittees?: { name: string; description: string }[];
};

/**
 * 出典: 令和8年第3回定例会日程表
 * https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026377/1028160.html
 */
export const SESSIONS: Record<string, CouncilSessionDef> = {
  /**
   * 出典: 令和8年第4回定例会日程表（会期は本会議の初日から最終日）
   * https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028726.html
   */
  "r8-4-teireikai": {
    name: "令和8年第4回定例会",
    slug: "r8-4-teireikai",
    startDate: "2026-11-30",
    endDate: "2026-12-18",
    eraYearLabel: "令和8年",
    billListUrl:
      "https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html",
    petitionListUrl:
      "https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028765.html",
    isCurrent: true,
  },
  "r8-3-teireikai": {
    name: "令和8年第3回定例会",
    slug: "r8-3-teireikai",
    startDate: "2026-09-04",
    endDate: "2026-10-02",
    eraYearLabel: "令和8年",
    billListUrl:
      "https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026377/1028161.html",
    petitionListUrl:
      "https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026377/1028162.html",
    isCurrent: false,
  },
  /**
   * 出典: 令和8年第1回臨時会日程表（会期は7月21日の1日）
   * https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1027988/1027990.html
   */
  "r8-1-rinjikai": {
    name: "令和8年第1回臨時会",
    slug: "r8-1-rinjikai",
    startDate: "2026-07-21",
    endDate: "2026-07-21",
    eraYearLabel: "令和8年",
    billListUrl:
      "https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1027988/1028011.html",
    isCurrent: false,
  },
  /**
   * 出典: 令和8年第2回定例会日程表（会期は本会議の初日から最終日）
   * https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026376/1027156.html
   */
  "r8-2-teireikai": {
    name: "令和8年第2回定例会",
    slug: "r8-2-teireikai",
    startDate: "2026-05-07",
    endDate: "2026-05-28",
    eraYearLabel: "令和8年",
    billListUrl:
      "https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026376/1027155.html",
    petitionListUrl:
      "https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026376/1027154.html",
    isCurrent: false,
  },
  /**
   * 出典: 令和8年第1回定例会日程表（会期は本会議の初日から最終日）
   * https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026375/1026379.html
   */
  "r8-1-teireikai": {
    name: "令和8年第1回定例会",
    slug: "r8-1-teireikai",
    startDate: "2026-02-18",
    endDate: "2026-03-24",
    eraYearLabel: "令和8年",
    billListUrl:
      "https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026375/1026380.html",
    petitionListUrl:
      "https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026375/1026381.html",
    isCurrent: false,
  },
  /**
   * 出典: 令和7年第1回臨時会日程表（会期は本会議の初日から最終日）
   * https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1025999/1026021.html
   */
  "r7-1-rinjikai": {
    name: "令和7年第1回臨時会",
    slug: "r7-1-rinjikai",
    startDate: "2025-12-25",
    endDate: "2025-12-25",
    eraYearLabel: "令和7年",
    billListUrl:
      "https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1025999/1026022.html",
    isCurrent: false,
  },
  /**
   * 出典: 令和7年第4回定例会日程表（会期は本会議の初日から最終日）
   * https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025317.html
   */
  "r7-4-teireikai": {
    name: "令和7年第4回定例会",
    slug: "r7-4-teireikai",
    startDate: "2025-11-28",
    endDate: "2025-12-18",
    eraYearLabel: "令和7年",
    billListUrl:
      "https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html",
    petitionListUrl:
      "https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025319.html",
    isCurrent: false,
  },
  /**
   * 出典: 令和7年第3回定例会日程表（会期は本会議の初日から最終日）
   * https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025301.html
   */
  "r7-3-teireikai": {
    name: "令和7年第3回定例会",
    slug: "r7-3-teireikai",
    startDate: "2025-09-01",
    endDate: "2025-09-29",
    eraYearLabel: "令和7年",
    billListUrl:
      "https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html",
    petitionListUrl:
      "https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025304.html",
    isCurrent: false,
  },
  /**
   * 出典: 令和7年第2回定例会日程表（会期は本会議の初日から最終日）
   * https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024612.html
   */
  "r7-2-teireikai": {
    name: "令和7年第2回定例会",
    slug: "r7-2-teireikai",
    startDate: "2025-05-28",
    endDate: "2025-06-26",
    eraYearLabel: "令和7年",
    billListUrl:
      "https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html",
    petitionListUrl:
      "https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024686.html",
    isCurrent: false,
  },
  /**
   * 出典: 令和7年第1回定例会日程表（会期は本会議の初日から最終日）
   * https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023560.html
   */
  "r7-1-teireikai": {
    name: "令和7年第1回定例会",
    slug: "r7-1-teireikai",
    startDate: "2025-02-18",
    endDate: "2025-03-24",
    eraYearLabel: "令和7年",
    billListUrl:
      "https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html",
    petitionListUrl:
      "https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023578.html",
    isCurrent: false,
    pastCommittees: [
      { name: "厚生産業委員会", description: "常任委員会（以前の名称）" },
      { name: "環境建設委員会", description: "常任委員会（以前の名称）" },
      { name: "第5次基本構想審査特別委員会", description: "特別委員会（令和7年第1回定例会）" },
    ],
  },
  /**
   * 出典: 令和6年第4回定例会日程表（会期は本会議の初日から最終日）
   * https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022964.html
   */
  "r6-4-teireikai": {
    name: "令和6年第4回定例会",
    slug: "r6-4-teireikai",
    startDate: "2024-11-29",
    endDate: "2024-12-23",
    eraYearLabel: "令和6年",
    billListUrl:
      "https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html",
    petitionListUrl:
      "https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022967.html",
    isCurrent: false,
    pastCommittees: [
      { name: "厚生産業委員会", description: "常任委員会（以前の名称）" },
      { name: "環境建設委員会", description: "常任委員会（以前の名称）" },
    ],
  },
};

/**
 * 出典: 委員会構成（2026年9月25日更新）
 * https://www.city.tachikawa.lg.jp/shigikai/shokai/1007183.html
 * 予算・決算特別委員会は議案一覧の付託先として登場するため追加。
 */
export const COMMITTEES: { name: string; description: string }[] = [
  { name: "総務委員会", description: "常任委員会" },
  { name: "厚生委員会", description: "常任委員会" },
  { name: "環境まちづくり委員会", description: "常任委員会" },
  { name: "文教委員会", description: "常任委員会" },
  { name: "予算特別委員会", description: "特別委員会" },
  { name: "決算特別委員会", description: "特別委員会" },
  { name: "議会改革特別委員会", description: "特別委員会" },
  { name: "議会運営委員会", description: "議会運営委員会" },
];

/**
 * 出典: 会派・党派（2026年7月23日更新）
 * https://www.city.tachikawa.lg.jp/shigikai/shokai/1021861.html
 * 並び順は公式ページの掲載順。「会派を構成しない議員」は会派ではないため登録しない。
 */
export const FACTIONS: string[] = [
  "公明党",
  "自民党安進会・維新の会",
  "立憲ネット緑たちかわ",
  "日本共産党",
  "立川けやき会",
  "たちかわ自由民主党 参政党",
];
