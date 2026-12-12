import { describe, expect, it } from "vitest";
import type { MemberVote } from "../types/member";
import { basisNote, groupVotesBySession } from "./member-votes";

const vote = (over: Partial<MemberVote>): MemberVote => ({
  option: "for",
  basis: "group_expanded",
  factionName: "A党",
  isUnanimous: false,
  result: "可決",
  sourceTitle: "市議会便り 第342号",
  sourceUrl: "https://example.com/342.pdf",
  billId: "b1",
  billNumber: "令和8年議案第2号",
  billName: "予算",
  isBillPublished: true,
  sessionName: "令和8年第1回定例会",
  sessionStartDate: "2026-02-18",
  ...over,
});

describe("groupVotesBySession", () => {
  it("会期の新しい順に並べ、賛否が分かれたものは議案番号順", () => {
    const result = groupVotesBySession([
      vote({ billNumber: "令和8年議案第29号" }),
      vote({ billNumber: "令和8年議案第4号" }),
      vote({
        billNumber: "令和8年陳情第11号",
        sessionName: "令和8年第3回定例会",
        sessionStartDate: "2026-09-01",
        sourceUrl: "https://example.com/345.pdf",
      }),
    ]);
    expect(result.map((s) => s.sessionName)).toEqual([
      "令和8年第3回定例会",
      "令和8年第1回定例会",
    ]);
    expect(result[1].splitVotes.map((v) => v.billNumber)).toEqual([
      "令和8年議案第4号",
      "令和8年議案第29号",
    ]);
  });

  it("全員一致のものは一覧に入れず、あったことだけを持つ", () => {
    const [s] = groupVotesBySession([
      vote({ isUnanimous: true, billNumber: "令和8年議案第1号" }),
      vote({ isUnanimous: true, billNumber: "令和8年議案第3号" }),
    ]);
    expect(s.splitVotes).toEqual([]);
    expect(s.hasUnanimous).toBe(true);
  });

  it("出典は重複させない", () => {
    const [s] = groupVotesBySession([
      vote({}),
      vote({ billNumber: "令和8年議案第4号" }),
    ]);
    expect(s.sources).toEqual([
      { title: "市議会便り 第342号", url: "https://example.com/342.pdf" },
    ]);
  });
});

describe("basisNote", () => {
  it("個別の記号と会派の欄を区別する", () => {
    expect(basisNote("individual_mark")).toBe("表のこの議員の欄の記号");
    expect(basisNote("group_expanded")).toBe("表の会派の欄の記号");
    expect(basisNote("unanimous_expanded")).toBeNull();
  });
});
