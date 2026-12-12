import { readFileSync } from "node:fs";
import { dirname, resolve } from "node:path";
import { fileURLToPath } from "node:url";
import { describe, expect, it } from "vitest";
import type { FactionVoteData } from "./faction-votes";
import { MEMBERS } from "./members";
import {
  buildMemberVoteSql,
  expandSplitGroupVotes,
  expandSplitMemberVotes,
  groupOptionFromMembers,
  unanimousMembers,
  validateRoster,
} from "./member-votes";

const base: FactionVoteData = {
  session: "r8-1-teireikai",
  source: { title: "市議会便り", url: "https://example.com/a.pdf" },
  factions: [
    { name: "A党", abbr: "A" },
    { name: "B党", abbr: "B" },
  ],
  split: [
    {
      billNumber: "令和8年議案第2号",
      title: "予算",
      against: ["B党"],
      result: "可決",
      memberMarks: { solo: "for", b2: "left" },
    },
  ],
  unanimous: {
    billCount: 5,
    adoptedPetitions: [],
    rejectedPetitions: ["令和8年陳情第1号"],
  },
  roster: {
    chair: "a1",
    columns: [
      { member: "a1", faction: "A党" },
      { member: "a2", faction: "A党" },
      { member: "b1", faction: "B党" },
      { member: "b2", faction: "B党" },
      { member: "solo", faction: null },
    ],
  },
};

const here = dirname(fileURLToPath(import.meta.url));
const loadVotes = (session: string) =>
  JSON.parse(
    readFileSync(
      resolve(here, `../../../supabase/seed-tachikawa/votes/${session}.json`),
      "utf8"
    )
  ) as FactionVoteData;

describe("validateRoster", () => {
  it("正しい入力ではエラーなし", () => {
    expect(validateRoster(base)).toEqual([]);
  });

  it("roster が無いとエラー", () => {
    expect(validateRoster({ ...base, roster: undefined })).toEqual([
      "roster（表の議員名欄）がありません",
    ]);
  });

  it("会派を構成しない議員に記号が無いとエラー", () => {
    const data = {
      ...base,
      split: [{ ...base.split[0], memberMarks: {} }],
    };
    expect(validateRoster(data)).toContain(
      "令和8年議案第2号: 会派を構成しない議員「solo」の記号がありません"
    );
  });

  it("議長に記号があるとエラー", () => {
    const data = {
      ...base,
      split: [{ ...base.split[0], memberMarks: { solo: "for" as const, a1: "for" as const } }],
    };
    expect(validateRoster(data)).toContain(
      "令和8年議案第2号: 議長「a1」に記号があります"
    );
  });
});

describe("expandSplitMemberVotes", () => {
  it("議長・個別の記号・会派の展開を区別する", () => {
    expect(expandSplitMemberVotes(base)).toEqual([
      { billNumber: "令和8年議案第2号", member: "a1", faction: "A党", option: "chair", basis: "individual_mark" },
      { billNumber: "令和8年議案第2号", member: "a2", faction: "A党", option: "for", basis: "group_expanded" },
      { billNumber: "令和8年議案第2号", member: "b1", faction: "B党", option: "against", basis: "group_expanded" },
      { billNumber: "令和8年議案第2号", member: "b2", faction: "B党", option: "left", basis: "individual_mark" },
      { billNumber: "令和8年議案第2号", member: "solo", faction: null, option: "for", basis: "individual_mark" },
    ]);
  });

  it("会派が欠席なら所属議員も欠席", () => {
    const data = {
      ...base,
      split: [{ ...base.split[0], against: ["A党"], absent: ["B党"] }],
    };
    const b1 = expandSplitMemberVotes(data).find((m) => m.member === "b1");
    expect(b1?.option).toBe("absent");
  });
});

describe("expandSplitGroupVotes", () => {
  it("会派の結合セルの形のまま（退席だけでは split にしない）", () => {
    expect(expandSplitGroupVotes(base).map((g) => [g.faction, g.option])).toEqual([
      ["A党", "for"],
      ["B党", "against"],
    ]);
  });

  it("会派の中で賛成と反対がいれば split", () => {
    const data = {
      ...base,
      split: [{ ...base.split[0], memberMarks: { solo: "for" as const, b2: "for" as const } }],
    };
    const b = expandSplitGroupVotes(data).find((g) => g.faction === "B党");
    expect(b?.option).toBe("split");
  });
});

describe("groupOptionFromMembers", () => {
  it("議長を除いて決める", () => {
    expect(groupOptionFromMembers(["chair", "for", "for"])).toBe("for");
    expect(groupOptionFromMembers(["for", "left"])).toBe("for");
    expect(groupOptionFromMembers(["for", "against"])).toBe("split");
    expect(groupOptionFromMembers(["left"])).toBe("left");
    expect(groupOptionFromMembers(["absent"])).toBe("absent");
    expect(groupOptionFromMembers(["chair"])).toBeNull();
  });
});

describe("unanimousMembers", () => {
  it("議長と、出席が確認できない会派の議員を除く", () => {
    const data = { ...base, unanimousExcluded: ["B党"] };
    expect(unanimousMembers(data).map((m) => m.member)).toEqual(["a2", "solo"]);
  });
});

describe("buildMemberVoteSql", () => {
  it("件数の確認と、全員一致で不採択の陳情を全員反対で入れる", () => {
    const sql = buildMemberVoteSql(base);
    expect(sql).toContain("BEGIN;");
    expect(sql).toContain("COMMIT;");
    expect(sql).toContain("IF n <> 5 THEN RAISE EXCEPTION");
    expect(sql).toContain("'against', 'unanimous_expanded'");
    expect(sql).toContain("'chair', 'unanimous_expanded'");
    expect(sql).toContain("'可決', 'member', false");
  });

  it("入力に矛盾があると例外", () => {
    expect(() => buildMemberVoteSql({ ...base, roster: undefined })).toThrow();
  });
});

describe("実データ（市議会便り第337〜343・345号）", () => {
  const slugs = new Set(MEMBERS.map((m) => m.slug));
  for (const session of [
    "r6-4-teireikai",
    "r7-1-teireikai",
    "r7-2-teireikai",
    "r7-3-teireikai",
    "r7-4-teireikai",
    "r7-1-rinjikai",
    "r8-1-teireikai",
    "r8-2-teireikai",
    "r8-3-teireikai",
  ]) {
    it(`${session}: 矛盾がなく、議員はすべて登録済み`, () => {
      const data = loadVotes(session);
      expect(validateRoster(data)).toEqual([]);
      for (const c of data.roster?.columns ?? []) {
        expect(slugs.has(c.member)).toBe(true);
      }
      expect(() => buildMemberVoteSql(data)).not.toThrow();
    });
  }

  it("r8-2: 上條議員は退席、江口議員は反対", () => {
    const rows = expandSplitMemberVotes(loadVotes("r8-2-teireikai"));
    expect(rows.find((r) => r.member === "kamijo-shoichi")?.option).toBe("left");
    expect(rows.find((r) => r.member === "eguchi-genki")?.option).toBe("against");
  });

  it("r8-3: 議長は木原議員、表の議員は28人", () => {
    const data = loadVotes("r8-3-teireikai");
    expect(data.roster?.chair).toBe("kihara-hiroshi");
    expect(data.roster?.columns).toHaveLength(28);
  });
});

describe("実データ（令和7年以前）", () => {
  it("r7-3: 補正予算（第6号）は高口議員が退席、公明党は賛成", () => {
    const data = loadVotes("r7-3-teireikai");
    const members = expandSplitMemberVotes(data).filter(
      (m) => m.billNumber === "令和7年議案第80号"
    );
    expect(members.find((m) => m.member === "takaguchi-yasuhiko")).toMatchObject(
      { option: "left", basis: "individual_mark" }
    );
    const groups = expandSplitGroupVotes(data).filter(
      (g) => g.billNumber === "令和7年議案第80号"
    );
    expect(groups.find((g) => g.faction === "公明党")?.option).toBe("for");
  });

  it("r6-4: 一人会派の退席は会派も退席、欠席は会派も欠席", () => {
    const groups = expandSplitGroupVotes(loadVotes("r6-4-teireikai"));
    expect(
      groups.find((g) => g.faction === "都民ファーストの会立川市議会")?.option
    ).toBe("left");
    expect(groups.find((g) => g.faction === "日本維新の会")?.option).toBe(
      "absent"
    );
  });
});
