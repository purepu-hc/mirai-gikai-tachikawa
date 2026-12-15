import type {
  MemberVote,
  MemberVoteSession,
  VoteBasis,
  VoteOption,
} from "../types/member";

/** 表決の表示名 */
export const VOTE_OPTION_LABELS: Record<VoteOption, string> = {
  for: "賛成",
  against: "反対",
  abstain: "棄権",
  absent: "欠席",
  left: "退席",
  excluded: "除斥",
  chair: "議長のため表決に加わらず",
};

/** 根拠の説明（表の読み方。賛否が分かれたものだけに付ける） */
export function basisNote(basis: VoteBasis): string | null {
  switch (basis) {
    case "individual_mark":
      return "表のこの議員の欄の記号";
    case "group_expanded":
      return "表の会派の欄の記号";
    default:
      return null;
  }
}

/** 議案番号の並び（例: 令和8年議案第2号 → 令和8年・議案・2） */
function billNumberKey(billNumber: string): [string, number] {
  const m = billNumber.match(/^(.*?第)(\d+)号$/);
  return m ? [m[1], Number(m[2])] : [billNumber, 0];
}

function compareBillNumber(a: string, b: string): number {
  const [pa, na] = billNumberKey(a);
  const [pb, nb] = billNumberKey(b);
  return pa === pb ? na - nb : pa.localeCompare(pb, "ja");
}

/**
 * 会期ごと（新しい順）にまとめる。全員一致だったものは件数を出さず、あったかどうかだけを持つ
 * （議員どうしを数で比べないため）
 */
export function groupVotesBySession(votes: MemberVote[]): MemberVoteSession[] {
  const map = new Map<string, MemberVoteSession>();
  for (const v of votes) {
    const key = `${v.sessionStartDate}|${v.sessionName}`;
    const s = map.get(key) ?? {
      sessionName: v.sessionName,
      sessionStartDate: v.sessionStartDate,
      splitVotes: [],
      hasUnanimous: false,
      sources: [],
    };
    if (v.isUnanimous) s.hasUnanimous = true;
    else s.splitVotes.push(v);
    if (!s.sources.some((x) => x.url === v.sourceUrl)) {
      s.sources.push({ title: v.sourceTitle, url: v.sourceUrl });
    }
    map.set(key, s);
  }
  return [...map.values()]
    .map((s) => ({
      ...s,
      splitVotes: [...s.splitVotes].sort((a, b) =>
        compareBillNumber(a.billNumber, b.billNumber)
      ),
    }))
    .sort((a, b) => b.sessionStartDate.localeCompare(a.sessionStartDate));
}
