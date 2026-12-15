/** 期間つきの記録（終わっていなければ endDate は null） */
export type Period = {
  startDate: string;
  endDate: string | null;
};

export type MemberTerm = {
  termStart: string;
  termEnd: string | null;
  seatNumber: number | null;
  endReason: string | null;
};

export type MemberFaction = Period & {
  factionName: string;
  sourceUrl: string | null;
};

export type MemberRole = Period & {
  role: string;
  sourceUrl: string | null;
};

export type Member = {
  id: string;
  slug: string;
  name: string;
  nameKana: string;
  homepageUrl: string | null;
  xUrl: string | null;
  linksCheckedAt: string | null;
  isCurrent: boolean;
  terms: MemberTerm[];
  factions: MemberFaction[];
  roles: MemberRole[];
};

export type GeneralQuestionItem = {
  id: string;
  parentId: string | null;
  itemNumber: number;
  text: string;
  sortOrder: number;
};

export type GeneralQuestionTopic = {
  number: number;
  title: string;
  subs: string[];
};

export type GeneralQuestion = {
  id: string;
  sessionName: string;
  sessionSlug: string;
  sessionStartDate: string;
  orderNumber: number;
  factionLabel: string | null;
  questionStyle: string | null;
  aids: string[];
  questionDate: string | null;
  sourceUrl: string;
  sourceFetchedAt: string;
  minutesUrl: string | null;
  items: GeneralQuestionItem[];
};

export type MemberPledge = {
  text: string;
  sourceType: string;
  sourceUrl: string;
  checkedAt: string;
};

export type ElectionBlackout = Period & {
  electionName: string;
  memberId: string | null;
};

/** 議員の表決（vote_option_enum） */
export type VoteOption =
  | "for"
  | "against"
  | "abstain"
  | "absent"
  | "left"
  | "excluded"
  | "chair";

/** 議員の賛否の根拠（vote_basis_enum） */
export type VoteBasis =
  | "recorded_individual"
  | "individual_mark"
  | "group_expanded"
  | "inferred_from_membership"
  | "unanimous_expanded";

/** 本会議の採決での、議員1人の表決 */
export type MemberVote = {
  option: VoteOption;
  basis: VoteBasis;
  factionName: string | null;
  isUnanimous: boolean;
  result: string | null;
  sourceTitle: string;
  sourceUrl: string;
  billId: string;
  billNumber: string;
  billName: string;
  isBillPublished: boolean;
  sessionName: string;
  sessionStartDate: string;
};

/** 会期ごとにまとめた表決 */
export type MemberVoteSession = {
  sessionName: string;
  sessionStartDate: string;
  /** 賛否が分かれたもの（議案番号順） */
  splitVotes: MemberVote[];
  /** 全員一致だったものがあるか */
  hasUnanimous: boolean;
  /** 出典（市議会だより） */
  sources: { title: string; url: string }[];
};
