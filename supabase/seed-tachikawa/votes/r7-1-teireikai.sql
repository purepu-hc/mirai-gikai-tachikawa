-- 生成元: packages/tachikawa-ingest（AI不使用）
-- 出典: たちかわ市議会便り 第338号（令和7年4月25日発行）8ページ「各議案等に対する賛否」
--       https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/380/07-338-8.pdf
-- 対象: r7-1-teireikai（賛否が分かれたもの 7 件、全員一致の議案 48 件、全員一致の請願・陳情 採択 2 件・不採択 3 件、表決なし 0 件）
BEGIN;

-- 会派（当時の会派。無ければ過去の会派として追加）
INSERT INTO factions (name, display_name, sort_order, is_active)
SELECT '公明党', '公明党', 101, false
WHERE NOT EXISTS (SELECT 1 FROM factions WHERE name = '公明党');
INSERT INTO factions (name, display_name, sort_order, is_active)
SELECT '日本共産党', '日本共産党', 102, false
WHERE NOT EXISTS (SELECT 1 FROM factions WHERE name = '日本共産党');
INSERT INTO factions (name, display_name, sort_order, is_active)
SELECT '立憲ネット緑たちかわ', '立憲ネット緑たちかわ', 103, false
WHERE NOT EXISTS (SELECT 1 FROM factions WHERE name = '立憲ネット緑たちかわ');
INSERT INTO factions (name, display_name, sort_order, is_active)
SELECT 'たちかわ自民党・安進会', 'たちかわ自民党・安進会', 104, false
WHERE NOT EXISTS (SELECT 1 FROM factions WHERE name = 'たちかわ自民党・安進会');
INSERT INTO factions (name, display_name, sort_order, is_active)
SELECT '自民党クラブ', '自民党クラブ', 105, false
WHERE NOT EXISTS (SELECT 1 FROM factions WHERE name = '自民党クラブ');
INSERT INTO factions (name, display_name, sort_order, is_active)
SELECT '国民民主党', '国民民主党', 106, false
WHERE NOT EXISTS (SELECT 1 FROM factions WHERE name = '国民民主党');
INSERT INTO factions (name, display_name, sort_order, is_active)
SELECT '自由民主党', '自由民主党', 107, false
WHERE NOT EXISTS (SELECT 1 FROM factions WHERE name = '自由民主党');
INSERT INTO factions (name, display_name, sort_order, is_active)
SELECT '都民ファーストの会立川市議会', '都民ファーストの会立川市議会', 108, false
WHERE NOT EXISTS (SELECT 1 FROM factions WHERE name = '都民ファーストの会立川市議会');

-- 件数の確認（合わなければエラーで止まり、何も変更されない）
DO $$
DECLARE n int;
BEGIN
  SELECT count(*) INTO n FROM bills b WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number IN ('令和7年議案第1号', '令和7年議案第3号', '令和7年議案第44号', '令和7年議案第16号', '令和7年議案第45号', '令和7年陳情第4号', '令和7年委員会提出議案第1号');
  IF n <> 7 THEN RAISE EXCEPTION '件数が合いません（賛否が分かれたもの）: % 件 / 入力 7 件', n; END IF;
  SELECT count(*) INTO n FROM bills b WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_type <> 'petition' AND b.bill_number NOT IN ('令和7年議案第1号', '令和7年議案第3号', '令和7年議案第44号', '令和7年議案第16号', '令和7年議案第45号', '令和7年陳情第4号', '令和7年委員会提出議案第1号');
  IF n <> 48 THEN RAISE EXCEPTION '件数が合いません（全員一致の議案）: % 件 / 入力 48 件', n; END IF;
  SELECT count(*) INTO n FROM bills b WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_type = 'petition' AND b.bill_number IN ('令和7年請願第1号', '令和7年請願第2号');
  IF n <> 2 THEN RAISE EXCEPTION '件数が合いません（全員一致で採択の請願・陳情）: % 件 / 入力 2 件', n; END IF;
  SELECT count(*) INTO n FROM bills b WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_type = 'petition' AND b.bill_number IN ('令和7年陳情第1号', '令和7年陳情第2号', '令和7年陳情第3号');
  IF n <> 3 THEN RAISE EXCEPTION '件数が合いません（全員一致で不採択の請願・陳情）: % 件 / 入力 3 件', n; END IF;
  SELECT count(*) INTO n FROM bills b WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number IN ('');
  IF n <> 0 THEN RAISE EXCEPTION '件数が合いません（表決がなかったもの）: % 件 / 入力 0 件', n; END IF;
  SELECT count(*) INTO n FROM bills b WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_type = 'petition' AND b.bill_number NOT IN ('令和7年議案第1号', '令和7年議案第3号', '令和7年議案第44号', '令和7年議案第16号', '令和7年議案第45号', '令和7年陳情第4号', '令和7年委員会提出議案第1号', '令和7年請願第1号', '令和7年請願第2号', '令和7年陳情第1号', '令和7年陳情第2号', '令和7年陳情第3号');
  IF n <> 0 THEN RAISE EXCEPTION '件数が合いません（入力にない請願・陳情）: % 件 / 入力 0 件', n; END IF;
  SELECT count(*) INTO n FROM factions WHERE name IN ('公明党', '日本共産党', '立憲ネット緑たちかわ', 'たちかわ自民党・安進会', '自民党クラブ', '国民民主党', '自由民主党', '都民ファーストの会立川市議会');
  IF n <> 8 THEN RAISE EXCEPTION '件数が合いません（会派）: % 件 / 入力 8 件', n; END IF;
END $$;

-- 賛否が分かれたもの
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第1号' AND f.name = '公明党'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第1号' AND f.name = '日本共産党'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第1号' AND f.name = '立憲ネット緑たちかわ'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第1号' AND f.name = 'たちかわ自民党・安進会'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第1号' AND f.name = '自民党クラブ'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第1号' AND f.name = '国民民主党'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'against', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第1号' AND f.name = '自由民主党'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第1号' AND f.name = '都民ファーストの会立川市議会'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第3号' AND f.name = '公明党'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'against', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第3号' AND f.name = '日本共産党'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第3号' AND f.name = '立憲ネット緑たちかわ'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第3号' AND f.name = 'たちかわ自民党・安進会'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第3号' AND f.name = '自民党クラブ'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第3号' AND f.name = '国民民主党'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第3号' AND f.name = '自由民主党'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第3号' AND f.name = '都民ファーストの会立川市議会'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第44号' AND f.name = '公明党'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'against', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第44号' AND f.name = '日本共産党'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'against', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第44号' AND f.name = '立憲ネット緑たちかわ'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第44号' AND f.name = 'たちかわ自民党・安進会'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第44号' AND f.name = '自民党クラブ'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第44号' AND f.name = '国民民主党'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第44号' AND f.name = '自由民主党'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第44号' AND f.name = '都民ファーストの会立川市議会'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第16号' AND f.name = '公明党'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'against', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第16号' AND f.name = '日本共産党'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第16号' AND f.name = '立憲ネット緑たちかわ'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第16号' AND f.name = 'たちかわ自民党・安進会'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第16号' AND f.name = '自民党クラブ'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第16号' AND f.name = '国民民主党'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第16号' AND f.name = '自由民主党'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第16号' AND f.name = '都民ファーストの会立川市議会'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第45号' AND f.name = '公明党'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'against', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第45号' AND f.name = '日本共産党'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'against', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第45号' AND f.name = '立憲ネット緑たちかわ'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第45号' AND f.name = 'たちかわ自民党・安進会'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第45号' AND f.name = '自民党クラブ'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第45号' AND f.name = '国民民主党'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第45号' AND f.name = '自由民主党'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年議案第45号' AND f.name = '都民ファーストの会立川市議会'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年陳情第4号' AND f.name = '公明党'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年陳情第4号' AND f.name = '日本共産党'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年陳情第4号' AND f.name = '立憲ネット緑たちかわ'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'against', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年陳情第4号' AND f.name = 'たちかわ自民党・安進会'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'against', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年陳情第4号' AND f.name = '自民党クラブ'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年陳情第4号' AND f.name = '国民民主党'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年陳情第4号' AND f.name = '自由民主党'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年陳情第4号' AND f.name = '都民ファーストの会立川市議会'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年委員会提出議案第1号' AND f.name = '公明党'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年委員会提出議案第1号' AND f.name = '日本共産党'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年委員会提出議案第1号' AND f.name = '立憲ネット緑たちかわ'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'against', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年委員会提出議案第1号' AND f.name = 'たちかわ自民党・安進会'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'against', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年委員会提出議案第1号' AND f.name = '自民党クラブ'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年委員会提出議案第1号' AND f.name = '国民民主党'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年委員会提出議案第1号' AND f.name = '自由民主党'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b, factions f WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_number = '令和7年委員会提出議案第1号' AND f.name = '都民ファーストの会立川市議会'
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();

-- 全員一致の議案（全会派 賛成）
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b CROSS JOIN factions f
WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_type <> 'petition' AND b.bill_number NOT IN ('令和7年議案第1号', '令和7年議案第3号', '令和7年議案第44号', '令和7年議案第16号', '令和7年議案第45号', '令和7年陳情第4号', '令和7年委員会提出議案第1号') AND f.name IN ('公明党', '日本共産党', '立憲ネット緑たちかわ', 'たちかわ自民党・安進会', '自民党クラブ', '国民民主党', '自由民主党', '都民ファーストの会立川市議会')
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();

-- 全員一致で採択の請願・陳情（全会派 賛成）
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'for', NULL FROM bills b CROSS JOIN factions f
WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_type = 'petition' AND b.bill_number IN ('令和7年請願第1号', '令和7年請願第2号') AND f.name IN ('公明党', '日本共産党', '立憲ネット緑たちかわ', 'たちかわ自民党・安進会', '自民党クラブ', '国民民主党', '自由民主党', '都民ファーストの会立川市議会')
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();

-- 全員一致で不採択の請願・陳情（全会派 反対＝採択に反対）
INSERT INTO faction_stances (bill_id, faction_id, type, comment)
SELECT b.id, f.id, 'against', NULL FROM bills b CROSS JOIN factions f
WHERE b.council_session_id = (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai') AND b.bill_type = 'petition' AND b.bill_number IN ('令和7年陳情第1号', '令和7年陳情第2号', '令和7年陳情第3号') AND f.name IN ('公明党', '日本共産党', '立憲ネット緑たちかわ', 'たちかわ自民党・安進会', '自民党クラブ', '国民民主党', '自由民主党', '都民ファーストの会立川市議会')
ON CONFLICT (bill_id, faction_id) DO UPDATE SET type = EXCLUDED.type, comment = EXCLUDED.comment, updated_at = now();

COMMIT;
