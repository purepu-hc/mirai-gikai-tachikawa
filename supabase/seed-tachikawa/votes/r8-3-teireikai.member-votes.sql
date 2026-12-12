-- 生成元: packages/tachikawa-ingest（AI不使用）
-- 出典: たちかわ市議会便り 第345号（令和8年11月10日発行）8ページ「各議案等に対する賛否」
--       https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/639/345-8.pdf
-- 対象: r8-3-teireikai（採決 28 件、議員 28 人。議長は表決に加わらない）
-- 先に同じ会期の会派別賛否の SQL（<会期>.sql）を流しておくこと
BEGIN;

-- 件数の確認（合わなければエラーで止まり、何も変更されない）
DO $$
DECLARE n int;
BEGIN
  SELECT count(*) INTO n FROM bills b WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number IN ('令和8年議案第97号', '令和8年陳情第11号');
  IF n <> 2 THEN RAISE EXCEPTION '件数が合いません（賛否が分かれたもの）: % 件 / 入力 2 件', n; END IF;
  SELECT count(*) INTO n FROM bills b WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_type <> 'petition' AND b.bill_number NOT IN ('令和8年議案第97号', '令和8年陳情第11号', '令和8年請願第1号');
  IF n <> 24 THEN RAISE EXCEPTION '件数が合いません（全員一致の議案）: % 件 / 入力 24 件', n; END IF;
  SELECT count(*) INTO n FROM bills b WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_type = 'petition' AND b.bill_number IN ('令和8年陳情第13号');
  IF n <> 1 THEN RAISE EXCEPTION '件数が合いません（全員一致で採択の請願・陳情）: % 件 / 入力 1 件', n; END IF;
  SELECT count(*) INTO n FROM bills b WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_type = 'petition' AND b.bill_number IN ('令和8年陳情第12号');
  IF n <> 1 THEN RAISE EXCEPTION '件数が合いません（全員一致で不採択の請願・陳情）: % 件 / 入力 1 件', n; END IF;
  SELECT count(*) INTO n FROM council_members WHERE slug IN ('ito-yukihide', 'fukushima-masami', 'kadokura-masako', 'oosawa-junichi', 'se-nobuhiro', 'nakai-akiko', 'kihara-hiroshi', 'toyama-taro', 'eguchi-genki', 'takahata-nami', 'gondo-yoshitsugu', 'inahashi-yumiko', 'watanabe-chuji', 'yamamoto-yosuke', 'abe-misa', 'hara-yuki', 'asakawa-shuichi', 'wakaki-sanae', 'nakamachi-satoshi', 'nagamoto-kyoko', 'sasaki-takamasa', 'yata-kazuhisa', 'hiyama-shogo', 'nakayama-hitomi', 'uebayashi-takaya', 'ichinose-yoko', 'ishitobi-kaori', 'tomita-itaru');
  IF n <> 28 THEN RAISE EXCEPTION '件数が合いません（議員）: % 人 / 入力 28 人', n; END IF;
  SELECT count(*) INTO n FROM factions WHERE name IN ('公明党', '自民党安進会・維新の会', '立憲ネット緑たちかわ', '日本共産党', '立川けやき会', 'たちかわ自由民主党 参政党', '立川の未来', '日本保守党');
  IF n <> 8 THEN RAISE EXCEPTION '件数が合いません（会派。先に <会期>.sql を流す）: % 件 / 入力 8 件', n; END IF;
END $$;

-- 採決（本会議・原案）
INSERT INTO vote_events (bill_id, council_session_id, result, granularity, is_unanimous, source_title, source_url)
SELECT b.id, b.council_session_id, '認定', 'member', false, 'たちかわ市議会便り 第345号（令和8年11月10日発行）8ページ「各議案等に対する賛否」', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/639/345-8.pdf' FROM bills b WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号'
ON CONFLICT (bill_id, body, motion_type) DO UPDATE SET result = EXCLUDED.result, granularity = EXCLUDED.granularity, is_unanimous = EXCLUDED.is_unanimous, source_title = EXCLUDED.source_title, source_url = EXCLUDED.source_url, updated_at = now();
INSERT INTO vote_events (bill_id, council_session_id, result, granularity, is_unanimous, source_title, source_url)
SELECT b.id, b.council_session_id, '採択', 'member', false, 'たちかわ市議会便り 第345号（令和8年11月10日発行）8ページ「各議案等に対する賛否」', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/639/345-8.pdf' FROM bills b WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号'
ON CONFLICT (bill_id, body, motion_type) DO UPDATE SET result = EXCLUDED.result, granularity = EXCLUDED.granularity, is_unanimous = EXCLUDED.is_unanimous, source_title = EXCLUDED.source_title, source_url = EXCLUDED.source_url, updated_at = now();
-- 全員一致の議案
INSERT INTO vote_events (bill_id, council_session_id, result, granularity, is_unanimous, source_title, source_url)
SELECT b.id, b.council_session_id, NULL, 'member', true, 'たちかわ市議会便り 第345号（令和8年11月10日発行）8ページ「各議案等に対する賛否」', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/639/345-8.pdf' FROM bills b WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_type <> 'petition' AND b.bill_number NOT IN ('令和8年議案第97号', '令和8年陳情第11号', '令和8年請願第1号')
ON CONFLICT (bill_id, body, motion_type) DO UPDATE SET result = EXCLUDED.result, granularity = EXCLUDED.granularity, is_unanimous = EXCLUDED.is_unanimous, source_title = EXCLUDED.source_title, source_url = EXCLUDED.source_url, updated_at = now();
-- 全員一致で採択
INSERT INTO vote_events (bill_id, council_session_id, result, granularity, is_unanimous, source_title, source_url)
SELECT b.id, b.council_session_id, '採択', 'member', true, 'たちかわ市議会便り 第345号（令和8年11月10日発行）8ページ「各議案等に対する賛否」', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/639/345-8.pdf' FROM bills b WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_type = 'petition' AND b.bill_number IN ('令和8年陳情第13号')
ON CONFLICT (bill_id, body, motion_type) DO UPDATE SET result = EXCLUDED.result, granularity = EXCLUDED.granularity, is_unanimous = EXCLUDED.is_unanimous, source_title = EXCLUDED.source_title, source_url = EXCLUDED.source_url, updated_at = now();
-- 全員一致で不採択
INSERT INTO vote_events (bill_id, council_session_id, result, granularity, is_unanimous, source_title, source_url)
SELECT b.id, b.council_session_id, '不採択', 'member', true, 'たちかわ市議会便り 第345号（令和8年11月10日発行）8ページ「各議案等に対する賛否」', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/639/345-8.pdf' FROM bills b WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_type = 'petition' AND b.bill_number IN ('令和8年陳情第12号')
ON CONFLICT (bill_id, body, motion_type) DO UPDATE SET result = EXCLUDED.result, granularity = EXCLUDED.granularity, is_unanimous = EXCLUDED.is_unanimous, source_title = EXCLUDED.source_title, source_url = EXCLUDED.source_url, updated_at = now();

-- 採決日と結果を議案一覧の「議決年月日、結果」から入れる（表の結果欄があればそちらを優先）
UPDATE vote_events v SET vote_date = make_date(2018 + (x.m[1])::int, (x.m[2])::int, (x.m[3])::int), result = COALESCE(v.result, x.m[4]), updated_at = now()
FROM (SELECT b.id, regexp_match(b.status_note, '^令和(\d+)年(\d+)月(\d+)日、(.+)$') AS m FROM bills b WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai')) x
WHERE x.id = v.bill_id AND x.m IS NOT NULL AND v.body = 'plenary' AND v.motion_type = 'original';

-- この会期の採決の会派・議員の賛否を入れ直す
DELETE FROM group_votes WHERE vote_event_id IN (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number NOT IN ('令和8年請願第1号') AND v.body = 'plenary' AND v.motion_type = 'original');
DELETE FROM member_votes WHERE vote_event_id IN (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number NOT IN ('令和8年請願第1号') AND v.body = 'plenary' AND v.motion_type = 'original');

-- 賛否が分かれたもの（会派）
INSERT INTO group_votes (vote_event_id, faction_id, option, comment)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), f.id, 'for', NULL FROM factions f WHERE f.name = '公明党';
INSERT INTO group_votes (vote_event_id, faction_id, option, comment)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), f.id, 'for', NULL FROM factions f WHERE f.name = '自民党安進会・維新の会';
INSERT INTO group_votes (vote_event_id, faction_id, option, comment)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), f.id, 'for', NULL FROM factions f WHERE f.name = '立憲ネット緑たちかわ';
INSERT INTO group_votes (vote_event_id, faction_id, option, comment)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), f.id, 'against', NULL FROM factions f WHERE f.name = '日本共産党';
INSERT INTO group_votes (vote_event_id, faction_id, option, comment)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), f.id, 'for', NULL FROM factions f WHERE f.name = '立川けやき会';
INSERT INTO group_votes (vote_event_id, faction_id, option, comment)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), f.id, 'for', NULL FROM factions f WHERE f.name = 'たちかわ自由民主党 参政党';
INSERT INTO group_votes (vote_event_id, faction_id, option, comment)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), f.id, 'absent', NULL FROM factions f WHERE f.name = '立川の未来';
INSERT INTO group_votes (vote_event_id, faction_id, option, comment)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), f.id, 'for', NULL FROM factions f WHERE f.name = '日本保守党';
INSERT INTO group_votes (vote_event_id, faction_id, option, comment)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), f.id, 'for', NULL FROM factions f WHERE f.name = '公明党';
INSERT INTO group_votes (vote_event_id, faction_id, option, comment)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), f.id, 'against', NULL FROM factions f WHERE f.name = '自民党安進会・維新の会';
INSERT INTO group_votes (vote_event_id, faction_id, option, comment)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), f.id, 'for', NULL FROM factions f WHERE f.name = '立憲ネット緑たちかわ';
INSERT INTO group_votes (vote_event_id, faction_id, option, comment)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), f.id, 'for', NULL FROM factions f WHERE f.name = '日本共産党';
INSERT INTO group_votes (vote_event_id, faction_id, option, comment)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), f.id, 'against', NULL FROM factions f WHERE f.name = '立川けやき会';
INSERT INTO group_votes (vote_event_id, faction_id, option, comment)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), f.id, 'against', NULL FROM factions f WHERE f.name = 'たちかわ自由民主党 参政党';
INSERT INTO group_votes (vote_event_id, faction_id, option, comment)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), f.id, 'absent', NULL FROM factions f WHERE f.name = '立川の未来';
INSERT INTO group_votes (vote_event_id, faction_id, option, comment)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), f.id, 'for', NULL FROM factions f WHERE f.name = '日本保守党';

-- 賛否が分かれたもの（議員）
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '公明党'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'ito-yukihide';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '公明党'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'fukushima-masami';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '公明党'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'kadokura-masako';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '公明党'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'oosawa-junichi';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '公明党'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'se-nobuhiro';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '公明党'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'nakai-akiko';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '自民党安進会・維新の会'), 'chair', 'individual_mark' FROM council_members cm WHERE cm.slug = 'kihara-hiroshi';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '自民党安進会・維新の会'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'toyama-taro';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '自民党安進会・維新の会'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'eguchi-genki';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '自民党安進会・維新の会'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'takahata-nami';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '自民党安進会・維新の会'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'gondo-yoshitsugu';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '立憲ネット緑たちかわ'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'inahashi-yumiko';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '立憲ネット緑たちかわ'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'watanabe-chuji';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '立憲ネット緑たちかわ'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'yamamoto-yosuke';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '立憲ネット緑たちかわ'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'abe-misa';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '立憲ネット緑たちかわ'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'hara-yuki';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '日本共産党'), 'against', 'group_expanded' FROM council_members cm WHERE cm.slug = 'asakawa-shuichi';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '日本共産党'), 'against', 'group_expanded' FROM council_members cm WHERE cm.slug = 'wakaki-sanae';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '日本共産党'), 'against', 'group_expanded' FROM council_members cm WHERE cm.slug = 'nakamachi-satoshi';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '日本共産党'), 'against', 'group_expanded' FROM council_members cm WHERE cm.slug = 'nagamoto-kyoko';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '立川けやき会'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'sasaki-takamasa';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '立川けやき会'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'yata-kazuhisa';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '立川けやき会'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'hiyama-shogo';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = 'たちかわ自由民主党 参政党'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'nakayama-hitomi';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = 'たちかわ自由民主党 参政党'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'uebayashi-takaya';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = 'たちかわ自由民主党 参政党'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'ichinose-yoko';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '立川の未来'), 'absent', 'group_expanded' FROM council_members cm WHERE cm.slug = 'ishitobi-kaori';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年議案第97号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '日本保守党'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'tomita-itaru';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '公明党'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'ito-yukihide';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '公明党'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'fukushima-masami';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '公明党'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'kadokura-masako';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '公明党'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'oosawa-junichi';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '公明党'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'se-nobuhiro';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '公明党'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'nakai-akiko';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '自民党安進会・維新の会'), 'chair', 'individual_mark' FROM council_members cm WHERE cm.slug = 'kihara-hiroshi';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '自民党安進会・維新の会'), 'against', 'group_expanded' FROM council_members cm WHERE cm.slug = 'toyama-taro';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '自民党安進会・維新の会'), 'against', 'group_expanded' FROM council_members cm WHERE cm.slug = 'eguchi-genki';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '自民党安進会・維新の会'), 'against', 'group_expanded' FROM council_members cm WHERE cm.slug = 'takahata-nami';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '自民党安進会・維新の会'), 'against', 'group_expanded' FROM council_members cm WHERE cm.slug = 'gondo-yoshitsugu';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '立憲ネット緑たちかわ'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'inahashi-yumiko';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '立憲ネット緑たちかわ'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'watanabe-chuji';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '立憲ネット緑たちかわ'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'yamamoto-yosuke';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '立憲ネット緑たちかわ'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'abe-misa';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '立憲ネット緑たちかわ'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'hara-yuki';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '日本共産党'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'asakawa-shuichi';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '日本共産党'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'wakaki-sanae';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '日本共産党'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'nakamachi-satoshi';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '日本共産党'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'nagamoto-kyoko';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '立川けやき会'), 'against', 'group_expanded' FROM council_members cm WHERE cm.slug = 'sasaki-takamasa';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '立川けやき会'), 'against', 'group_expanded' FROM council_members cm WHERE cm.slug = 'yata-kazuhisa';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '立川けやき会'), 'against', 'group_expanded' FROM council_members cm WHERE cm.slug = 'hiyama-shogo';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = 'たちかわ自由民主党 参政党'), 'against', 'group_expanded' FROM council_members cm WHERE cm.slug = 'nakayama-hitomi';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = 'たちかわ自由民主党 参政党'), 'against', 'group_expanded' FROM council_members cm WHERE cm.slug = 'uebayashi-takaya';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = 'たちかわ自由民主党 参政党'), 'against', 'group_expanded' FROM council_members cm WHERE cm.slug = 'ichinose-yoko';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '立川の未来'), 'absent', 'group_expanded' FROM council_members cm WHERE cm.slug = 'ishitobi-kaori';
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT (SELECT v.id FROM vote_events v JOIN bills b ON b.id = v.bill_id WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_number = '令和8年陳情第11号' AND v.body = 'plenary' AND v.motion_type = 'original'), cm.id, (SELECT id FROM factions WHERE name = '日本保守党'), 'for', 'group_expanded' FROM council_members cm WHERE cm.slug = 'tomita-itaru';

-- 全員一致の議案（全員 賛成）（会派）
INSERT INTO group_votes (vote_event_id, faction_id, option)
SELECT v.id, f.id, 'for' FROM vote_events v JOIN bills b ON b.id = v.bill_id CROSS JOIN factions f
WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_type <> 'petition' AND b.bill_number NOT IN ('令和8年議案第97号', '令和8年陳情第11号', '令和8年請願第1号') AND v.body = 'plenary' AND v.motion_type = 'original' AND f.name IN ('公明党', '自民党安進会・維新の会', '立憲ネット緑たちかわ', '日本共産党', '立川けやき会', 'たちかわ自由民主党 参政党', '日本保守党');
-- 全員一致の議案（全員 賛成）（議員）
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT v.id, cm.id, f.id, 'for', 'unanimous_expanded'
FROM vote_events v JOIN bills b ON b.id = v.bill_id
CROSS JOIN (VALUES
  ('ito-yukihide', '公明党'),
  ('fukushima-masami', '公明党'),
  ('kadokura-masako', '公明党'),
  ('oosawa-junichi', '公明党'),
  ('se-nobuhiro', '公明党'),
  ('nakai-akiko', '公明党'),
  ('toyama-taro', '自民党安進会・維新の会'),
  ('eguchi-genki', '自民党安進会・維新の会'),
  ('takahata-nami', '自民党安進会・維新の会'),
  ('gondo-yoshitsugu', '自民党安進会・維新の会'),
  ('inahashi-yumiko', '立憲ネット緑たちかわ'),
  ('watanabe-chuji', '立憲ネット緑たちかわ'),
  ('yamamoto-yosuke', '立憲ネット緑たちかわ'),
  ('abe-misa', '立憲ネット緑たちかわ'),
  ('hara-yuki', '立憲ネット緑たちかわ'),
  ('asakawa-shuichi', '日本共産党'),
  ('wakaki-sanae', '日本共産党'),
  ('nakamachi-satoshi', '日本共産党'),
  ('nagamoto-kyoko', '日本共産党'),
  ('sasaki-takamasa', '立川けやき会'),
  ('yata-kazuhisa', '立川けやき会'),
  ('hiyama-shogo', '立川けやき会'),
  ('nakayama-hitomi', 'たちかわ自由民主党 参政党'),
  ('uebayashi-takaya', 'たちかわ自由民主党 参政党'),
  ('ichinose-yoko', 'たちかわ自由民主党 参政党'),
  ('tomita-itaru', '日本保守党')
) AS r(slug, faction)
JOIN council_members cm ON cm.slug = r.slug
LEFT JOIN factions f ON f.name = r.faction
WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_type <> 'petition' AND b.bill_number NOT IN ('令和8年議案第97号', '令和8年陳情第11号', '令和8年請願第1号') AND v.body = 'plenary' AND v.motion_type = 'original';
-- 全員一致の議案（全員 賛成）（議長）
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT v.id, cm.id, (SELECT id FROM factions WHERE name = '自民党安進会・維新の会'), 'chair', 'unanimous_expanded'
FROM vote_events v JOIN bills b ON b.id = v.bill_id
JOIN council_members cm ON cm.slug = 'kihara-hiroshi'
WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_type <> 'petition' AND b.bill_number NOT IN ('令和8年議案第97号', '令和8年陳情第11号', '令和8年請願第1号') AND v.body = 'plenary' AND v.motion_type = 'original';

-- 全員一致で採択の請願・陳情（全員 賛成）（会派）
INSERT INTO group_votes (vote_event_id, faction_id, option)
SELECT v.id, f.id, 'for' FROM vote_events v JOIN bills b ON b.id = v.bill_id CROSS JOIN factions f
WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_type = 'petition' AND b.bill_number IN ('令和8年陳情第13号') AND v.body = 'plenary' AND v.motion_type = 'original' AND f.name IN ('公明党', '自民党安進会・維新の会', '立憲ネット緑たちかわ', '日本共産党', '立川けやき会', 'たちかわ自由民主党 参政党', '日本保守党');
-- 全員一致で採択の請願・陳情（全員 賛成）（議員）
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT v.id, cm.id, f.id, 'for', 'unanimous_expanded'
FROM vote_events v JOIN bills b ON b.id = v.bill_id
CROSS JOIN (VALUES
  ('ito-yukihide', '公明党'),
  ('fukushima-masami', '公明党'),
  ('kadokura-masako', '公明党'),
  ('oosawa-junichi', '公明党'),
  ('se-nobuhiro', '公明党'),
  ('nakai-akiko', '公明党'),
  ('toyama-taro', '自民党安進会・維新の会'),
  ('eguchi-genki', '自民党安進会・維新の会'),
  ('takahata-nami', '自民党安進会・維新の会'),
  ('gondo-yoshitsugu', '自民党安進会・維新の会'),
  ('inahashi-yumiko', '立憲ネット緑たちかわ'),
  ('watanabe-chuji', '立憲ネット緑たちかわ'),
  ('yamamoto-yosuke', '立憲ネット緑たちかわ'),
  ('abe-misa', '立憲ネット緑たちかわ'),
  ('hara-yuki', '立憲ネット緑たちかわ'),
  ('asakawa-shuichi', '日本共産党'),
  ('wakaki-sanae', '日本共産党'),
  ('nakamachi-satoshi', '日本共産党'),
  ('nagamoto-kyoko', '日本共産党'),
  ('sasaki-takamasa', '立川けやき会'),
  ('yata-kazuhisa', '立川けやき会'),
  ('hiyama-shogo', '立川けやき会'),
  ('nakayama-hitomi', 'たちかわ自由民主党 参政党'),
  ('uebayashi-takaya', 'たちかわ自由民主党 参政党'),
  ('ichinose-yoko', 'たちかわ自由民主党 参政党'),
  ('tomita-itaru', '日本保守党')
) AS r(slug, faction)
JOIN council_members cm ON cm.slug = r.slug
LEFT JOIN factions f ON f.name = r.faction
WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_type = 'petition' AND b.bill_number IN ('令和8年陳情第13号') AND v.body = 'plenary' AND v.motion_type = 'original';
-- 全員一致で採択の請願・陳情（全員 賛成）（議長）
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT v.id, cm.id, (SELECT id FROM factions WHERE name = '自民党安進会・維新の会'), 'chair', 'unanimous_expanded'
FROM vote_events v JOIN bills b ON b.id = v.bill_id
JOIN council_members cm ON cm.slug = 'kihara-hiroshi'
WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_type = 'petition' AND b.bill_number IN ('令和8年陳情第13号') AND v.body = 'plenary' AND v.motion_type = 'original';

-- 全員一致で不採択の請願・陳情（全員 反対＝採択に反対）（会派）
INSERT INTO group_votes (vote_event_id, faction_id, option)
SELECT v.id, f.id, 'against' FROM vote_events v JOIN bills b ON b.id = v.bill_id CROSS JOIN factions f
WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_type = 'petition' AND b.bill_number IN ('令和8年陳情第12号') AND v.body = 'plenary' AND v.motion_type = 'original' AND f.name IN ('公明党', '自民党安進会・維新の会', '立憲ネット緑たちかわ', '日本共産党', '立川けやき会', 'たちかわ自由民主党 参政党', '日本保守党');
-- 全員一致で不採択の請願・陳情（全員 反対＝採択に反対）（議員）
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT v.id, cm.id, f.id, 'against', 'unanimous_expanded'
FROM vote_events v JOIN bills b ON b.id = v.bill_id
CROSS JOIN (VALUES
  ('ito-yukihide', '公明党'),
  ('fukushima-masami', '公明党'),
  ('kadokura-masako', '公明党'),
  ('oosawa-junichi', '公明党'),
  ('se-nobuhiro', '公明党'),
  ('nakai-akiko', '公明党'),
  ('toyama-taro', '自民党安進会・維新の会'),
  ('eguchi-genki', '自民党安進会・維新の会'),
  ('takahata-nami', '自民党安進会・維新の会'),
  ('gondo-yoshitsugu', '自民党安進会・維新の会'),
  ('inahashi-yumiko', '立憲ネット緑たちかわ'),
  ('watanabe-chuji', '立憲ネット緑たちかわ'),
  ('yamamoto-yosuke', '立憲ネット緑たちかわ'),
  ('abe-misa', '立憲ネット緑たちかわ'),
  ('hara-yuki', '立憲ネット緑たちかわ'),
  ('asakawa-shuichi', '日本共産党'),
  ('wakaki-sanae', '日本共産党'),
  ('nakamachi-satoshi', '日本共産党'),
  ('nagamoto-kyoko', '日本共産党'),
  ('sasaki-takamasa', '立川けやき会'),
  ('yata-kazuhisa', '立川けやき会'),
  ('hiyama-shogo', '立川けやき会'),
  ('nakayama-hitomi', 'たちかわ自由民主党 参政党'),
  ('uebayashi-takaya', 'たちかわ自由民主党 参政党'),
  ('ichinose-yoko', 'たちかわ自由民主党 参政党'),
  ('tomita-itaru', '日本保守党')
) AS r(slug, faction)
JOIN council_members cm ON cm.slug = r.slug
LEFT JOIN factions f ON f.name = r.faction
WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_type = 'petition' AND b.bill_number IN ('令和8年陳情第12号') AND v.body = 'plenary' AND v.motion_type = 'original';
-- 全員一致で不採択の請願・陳情（全員 反対＝採択に反対）（議長）
INSERT INTO member_votes (vote_event_id, member_id, faction_id, option, basis)
SELECT v.id, cm.id, (SELECT id FROM factions WHERE name = '自民党安進会・維新の会'), 'chair', 'unanimous_expanded'
FROM vote_events v JOIN bills b ON b.id = v.bill_id
JOIN council_members cm ON cm.slug = 'kihara-hiroshi'
WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r8-3-teireikai') AND b.bill_type = 'petition' AND b.bill_number IN ('令和8年陳情第12号') AND v.body = 'plenary' AND v.motion_type = 'original';

COMMIT;
