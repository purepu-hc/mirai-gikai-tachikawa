import { sqlString } from "./build-sql";
import {
  type FactionVoteData,
  type MemberMark,
  validateFactionVoteData,
} from "./faction-votes";

/**
 * 採決（vote_events）と、会派単位（group_votes）・議員単位（member_votes）の賛否を作る。
 * 入力は会派別賛否と同じ supabase/seed-tachikawa/votes/<会期>.json に、
 * 表の「議員名」欄（roster）と議員ごとの記号（split[].memberMarks）を足したもの。
 *
 * 議員の賛否の根拠（basis）
 * - individual_mark   : 表にその議員の記号がある（会派の結合セルと違う記号、会派を構成しない議員の欄、議長の※）
 * - group_expanded    : 会派の結合セルの記号を、その欄に名前が並ぶ議員に展開した
 * - unanimous_expanded: 「全員一致だったもの」の一覧から、表に名前が並ぶ議員全員に展開した
 */

export type VoteOption = MemberMark | "chair";
export type VoteBasis =
  | "individual_mark"
  | "group_expanded"
  | "unanimous_expanded";

export type MemberVoteRow = {
  billNumber: string;
  member: string;
  faction: string | null;
  option: VoteOption;
  basis: VoteBasis;
};

export type GroupVoteRow = {
  billNumber: string;
  faction: string;
  option: "for" | "against" | "absent" | "left" | "split";
  comment: string | null;
};

/** roster と memberMarks の矛盾をチェックし、問題があればメッセージの配列を返す */
export function validateRoster(data: FactionVoteData): string[] {
  const errors: string[] = [];
  const roster = data.roster;
  if (!roster) return ["roster（表の議員名欄）がありません"];
  const factionNames = data.factions.map((f) => f.name);
  const members = roster.columns.map((c) => c.member);
  if (new Set(members).size !== members.length) {
    errors.push("roster: 議員が重複しています");
  }
  if (!members.includes(roster.chair)) {
    errors.push(`roster: 議長「${roster.chair}」が columns にありません`);
  }
  for (const c of roster.columns) {
    if (c.faction !== null && !factionNames.includes(c.faction)) {
      errors.push(`roster: 会派「${c.faction}」が factions にありません`);
    }
  }
  for (const name of factionNames) {
    if (!roster.columns.some((c) => c.faction === name)) {
      errors.push(`roster: 会派「${name}」の議員がいません`);
    }
  }
  const independents = roster.columns.filter(
    (c) => c.faction === null && c.member !== roster.chair
  );
  for (const s of data.split) {
    const marks = s.memberMarks ?? {};
    for (const slug of Object.keys(marks)) {
      if (!members.includes(slug)) {
        errors.push(`${s.billNumber}: 議員「${slug}」が roster にありません`);
      }
      if (slug === roster.chair) {
        errors.push(`${s.billNumber}: 議長「${slug}」に記号があります`);
      }
    }
    for (const c of independents) {
      if (!marks[c.member]) {
        errors.push(
          `${s.billNumber}: 会派を構成しない議員「${c.member}」の記号がありません`
        );
      }
    }
  }
  return errors;
}

function factionOption(
  split: FactionVoteData["split"][number],
  faction: string
): "for" | "against" | "absent" {
  if ((split.absent ?? []).includes(faction)) return "absent";
  return split.against.includes(faction) ? "against" : "for";
}

/** 賛否が分かれたものの、議員単位の賛否 */
export function expandSplitMemberVotes(
  data: FactionVoteData
): MemberVoteRow[] {
  const roster = data.roster;
  if (!roster) throw new Error("roster がありません");
  return data.split.flatMap((s) =>
    roster.columns.map((c): MemberVoteRow => {
      const base = { billNumber: s.billNumber, member: c.member, faction: c.faction };
      if (c.member === roster.chair) {
        return { ...base, option: "chair", basis: "individual_mark" };
      }
      const mark = s.memberMarks?.[c.member];
      if (mark) return { ...base, option: mark, basis: "individual_mark" };
      if (c.faction === null) {
        throw new Error(`${s.billNumber}: ${c.member} の記号がありません`);
      }
      return {
        ...base,
        option: factionOption(s, c.faction),
        basis: "group_expanded",
      };
    })
  );
}

/**
 * 会派の表決を、表に名前が並ぶ所属議員の記号から決める（議長は除く）。
 * - 賛成と反対の両方がいれば split
 * - 賛成か反対のどちらかがいれば、それ（一部の退席・欠席はコメントで補う）
 * - 全員が退席なら left、全員が欠席（または退席と欠席）なら absent
 * - 議長しかいない会派は、会派の欄（against・absent）から決める
 */
export function groupOptionFromMembers(
  options: VoteOption[]
): GroupVoteRow["option"] | null {
  const set = new Set(options.filter((o) => o !== "chair"));
  if (set.size === 0) return null;
  if (set.has("for") && set.has("against")) return "split";
  if (set.has("for")) return "for";
  if (set.has("against")) return "against";
  if (set.size === 1 && set.has("left")) return "left";
  return "absent";
}

/** 賛否が分かれたものの、会派単位の賛否（原典の表の形） */
export function expandSplitGroupVotes(data: FactionVoteData): GroupVoteRow[] {
  const members = expandSplitMemberVotes(data);
  return data.split.flatMap((s) =>
    data.factions.map((f): GroupVoteRow => {
      const options = members
        .filter((m) => m.billNumber === s.billNumber && m.faction === f.name)
        .map((m) => m.option);
      return {
        billNumber: s.billNumber,
        faction: f.name,
        option: groupOptionFromMembers(options) ?? factionOption(s, f.name),
        comment: s.comments?.[f.name] ?? null,
      };
    })
  );
}

/** 全員一致の一括登録の対象になる議員（議長と、出席が確認できない会派の議員を除く） */
export function unanimousMembers(
  data: FactionVoteData
): { member: string; faction: string | null }[] {
  const roster = data.roster;
  if (!roster) throw new Error("roster がありません");
  const excluded = data.unanimousExcluded ?? [];
  return roster.columns.filter(
    (c) =>
      c.member !== roster.chair &&
      (c.faction === null || !excluded.includes(c.faction))
  );
}

const sqlList = (values: string[]) =>
  values.length > 0 ? values.map(sqlString).join(", ") : "''";

/**
 * Supabase の SQL Editor に貼り付けて実行できる SQL を作る（何度流しても同じ結果）。
 * 会派別賛否の SQL（faction-votes.ts）を先に流して、会派が登録済みであること。
 * - 会期内の議案・請願・陳情の件数と、議員・会派の件数が入力と合わないときは、何も変更せずにエラーで止める
 * - 採決は (議案, 本会議, 原案) ごとに上書きし、その採決の会派・議員の賛否は消してから入れ直す
 */
export function buildMemberVoteSql(data: FactionVoteData): string {
  const errors = [...validateFactionVoteData(data), ...validateRoster(data)];
  if (errors.length > 0) throw new Error(errors.join("\n"));
  const roster = data.roster as NonNullable<FactionVoteData["roster"]>;

  const { adoptedPetitions, rejectedPetitions, billCount } = data.unanimous;
  const notVoted = data.notVoted ?? [];
  const slug = sqlString(data.session);
  const inSession = `b.council_session_id = (SELECT id FROM council_sessions WHERE slug = ${slug})`;
  const splitNumbers = data.split.map((s) => s.billNumber);
  const unanimousBills = `b.bill_type <> 'petition' AND b.bill_number NOT IN (${sqlList([...splitNumbers, ...notVoted])})`;
  const adoptedWhere = `b.bill_type = 'petition' AND b.bill_number IN (${sqlList(adoptedPetitions)})`;
  const rejectedWhere = `b.bill_type = 'petition' AND b.bill_number IN (${sqlList(rejectedPetitions)})`;
  const votedWhere = `b.bill_number NOT IN (${sqlList(notVoted)})`;
  const excluded = data.unanimousExcluded ?? [];
  const unanimousFactions = data.factions
    .filter((f) => !excluded.includes(f.name))
    .map((f) => sqlString(f.name))
    .join(", ");
  const memberSlugs = roster.columns.map((c) => c.member);
  const source = `${sqlString(data.source.title)}, ${sqlString(data.source.url)}`;
  const eventOf = (billWhere: string) =>
    `(SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE ${inSession} AND ${billWhere} AND v.body = 'plenary' AND v.motion_type = 'original')`;

  const out: string[] = [
    "-- 生成元: packages/tachikawa-ingest（AI不使用）",
    `-- 出典: ${data.source.title}`,
    `--       ${data.source.url}`,
    `-- 対象: ${data.session}（採決 ${splitNumbers.length + billCount + adoptedPetitions.length + rejectedPetitions.length} 件、議員 ${roster.columns.length} 人。議長は表決に加わらない）`,
    "-- 先に同じ会期の会派別賛否の SQL（<会期>.sql）を流しておくこと",
    "BEGIN;",
    "",
    "-- 件数の確認（合わなければエラーで止まり、何も変更されない）",
    "DO $$",
    "DECLARE n int;",
    "BEGIN",
  ];
  const checks: [string, string, number][] = [
    ["賛否が分かれたもの", `b.bill_number IN (${sqlList(splitNumbers)})`, splitNumbers.length],
    ["全員一致の議案", unanimousBills, billCount],
    ["全員一致で採択の請願・陳情", adoptedWhere, adoptedPetitions.length],
    ["全員一致で不採択の請願・陳情", rejectedWhere, rejectedPetitions.length],
  ];
  for (const [label, where, expected] of checks) {
    out.push(
      `  SELECT count(*) INTO n FROM bills b WHERE ${inSession} AND ${where};`,
      `  IF n <> ${expected} THEN RAISE EXCEPTION '件数が合いません（${label}）: % 件 / 入力 ${expected} 件', n; END IF;`
    );
  }
  out.push(
    `  SELECT count(*) INTO n FROM council_members WHERE slug IN (${sqlList(memberSlugs)});`,
    `  IF n <> ${memberSlugs.length} THEN RAISE EXCEPTION '件数が合いません（議員）: % 人 / 入力 ${memberSlugs.length} 人', n; END IF;`,
    `  SELECT count(*) INTO n FROM factions WHERE name IN (${sqlList(data.factions.map((f) => f.name))});`,
    `  IF n <> ${data.factions.length} THEN RAISE EXCEPTION '件数が合いません（会派。先に <会期>.sql を流す）: % 件 / 入力 ${data.factions.length} 件', n; END IF;`,
    "END $$;",
    ""
  );

  // 採決
  const eventUpsert =
    "ON CONFLICT (bill_id, body, motion_type) DO UPDATE SET result = EXCLUDED.result, granularity = EXCLUDED.granularity, is_unanimous = EXCLUDED.is_unanimous, source_title = EXCLUDED.source_title, source_url = EXCLUDED.source_url, updated_at = now();";
  out.push("-- 採決（本会議・原案）");
  for (const s of data.split) {
    out.push(
      "INSERT INTO vote_events (bill_id, council_session_id, result, granularity, is_unanimous, source_title, source_url)",
      `SELECT b.id, b.council_session_id, ${sqlString(s.result ?? null)}, 'member', false, ${source} FROM bills b WHERE ${inSession} AND b.bill_number = ${sqlString(s.billNumber)}`,
      eventUpsert
    );
  }
  const bulkEvents = (label: string, result: string | null, where: string) =>
    out.push(
      `-- ${label}`,
      "INSERT INTO vote_events (bill_id, council_session_id, result, granularity, is_unanimous, source_title, source_url)",
      `SELECT b.id, b.council_session_id, ${sqlString(result)}, 'member', true, ${source} FROM bills b WHERE ${inSession} AND ${where}`,
      eventUpsert
    );
  bulkEvents("全員一致の議案", null, unanimousBills);
  if (adoptedPetitions.length > 0) bulkEvents("全員一致で採択", "採択", adoptedWhere);
  if (rejectedPetitions.length > 0) bulkEvents("全員一致で不採択", "不採択", rejectedWhere);

  // 採決日と結果（議案一覧の「議決年月日、結果」。例: 令和7年3月24日、可決）
  out.push(
    "",
    "-- 採決日と結果を議案一覧の「議決年月日、結果」から入れる（表の結果欄があればそちらを優先）",
    "UPDATE vote_events v SET vote_date = make_date(2018 + (x.m[1])::int, (x.m[2])::int, (x.m[3])::int), result = COALESCE(v.result, x.m[4]), updated_at = now()",
    `FROM (SELECT b.id, regexp_match(b.status_note, '^令和(\\d+)年(\\d+)月(\\d+)日、(.+)$') AS m FROM bills b WHERE ${inSession}) x`,
    "WHERE x.id = v.bill_id AND x.m IS NOT NULL AND v.body = 'plenary' AND v.motion_type = 'original';"
  );

  // 入れ直し
  out.push(
    "",
    "-- この会期の採決の会派・議員の賛否を入れ直す",
    `DELETE FROM group_votes WHERE vote_event_id IN (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE ${inSession} AND ${votedWhere} AND v.body = 'plenary' AND v.motion_type = 'original');`,
    `DELETE FROM member_votes WHERE vote_event_id IN (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE ${inSession} AND ${votedWhere} AND v.body = 'plenary' AND v.motion_type = 'original');`,
    "",
    "-- 賛否が分かれたもの（会派）"
  );
  for (const g of expandSplitGroupVotes(data)) {
    out.push(
      "INSERT INTO group_votes (vote_event_id, faction_id, option, comment)",
      `SELECT ${eventOf(`b.bill_number = ${sqlString(g.billNumber)}`)}, f.id, '${g.option}', ${sqlString(g.comment)} FROM factions f WHERE f.name = ${sqlString(g.faction)};`
    );
  }
  out.push("", "-- 賛否が分かれたもの（議員）");
  for (const m of expandSplitMemberVotes(data)) {
    const faction = m.faction
      ? `(SELECT id FROM factions WHERE name = ${sqlString(m.faction)})`
      : "NULL";
    out.push(
      "INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)",
      `SELECT ${eventOf(`b.bill_number = ${sqlString(m.billNumber)}`)}, cm.id, ${faction}, '${m.option}', '${m.basis}' FROM council_members cm WHERE cm.slug = ${sqlString(m.member)};`
    );
  }

  // 全員一致
  const chairFactionName =
    roster.columns.find((c) => c.member === roster.chair)?.faction ?? null;
  const chairFaction = chairFactionName
    ? `(SELECT id FROM factions WHERE name = ${sqlString(chairFactionName)})`
    : "NULL";
  const rosterValues = unanimousMembers(data)
    .map((c) => `(${sqlString(c.member)}, ${sqlString(c.faction)})`)
    .join(",\n  ");
  const bulk = (label: string, option: "for" | "against", where: string) => {
    out.push(
      "",
      `-- ${label}（会派）`,
      "INSERT INTO group_votes (vote_event_id, faction_id, option)",
      `SELECT v.id, f.id, '${option}' FROM vote_events v JOIN bills b ON b.id = v.bill_id CROSS JOIN factions f`,
      `WHERE ${inSession} AND ${where} AND v.body = 'plenary' AND v.motion_type = 'original' AND f.name IN (${unanimousFactions});`,
      `-- ${label}（議員）`,
      "INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)",
      `SELECT v.id, cm.id, f.id, '${option}', 'unanimous_expanded'`,
      "FROM vote_events v JOIN bills b ON b.id = v.bill_id",
      `CROSS JOIN (VALUES\n  ${rosterValues}\n) AS r(slug, faction)`,
      "JOIN council_members cm ON cm.slug = r.slug",
      "LEFT JOIN factions f ON f.name = r.faction",
      `WHERE ${inSession} AND ${where} AND v.body = 'plenary' AND v.motion_type = 'original';`,
      `-- ${label}（議長）`,
      "INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)",
      `SELECT v.id, cm.id, ${chairFaction}, 'chair', 'unanimous_expanded'`,
      "FROM vote_events v JOIN bills b ON b.id = v.bill_id",
      `JOIN council_members cm ON cm.slug = ${sqlString(roster.chair)}`,
      `WHERE ${inSession} AND ${where} AND v.body = 'plenary' AND v.motion_type = 'original';`
    );
  };
  bulk("全員一致の議案（全員 賛成）", "for", unanimousBills);
  if (adoptedPetitions.length > 0) {
    bulk("全員一致で採択の請願・陳情（全員 賛成）", "for", adoptedWhere);
  }
  if (rejectedPetitions.length > 0) {
    bulk("全員一致で不採択の請願・陳情（全員 反対＝採択に反対）", "against", rejectedWhere);
  }

  out.push("", "COMMIT;", "");
  return out.join("\n");
}
