-- 生成元: packages/tachikawa-ingest（AI不使用）
-- 出典: https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html
-- 対象: 令和7年第2回定例会（議案 28 件、請願・陳情 0 件）
BEGIN;

-- 会期
INSERT INTO council_sessions (name, slug, start_date, end_date, council_url, is_active)
VALUES ('令和7年第2回定例会', 'r7-2-teireikai', '2025-05-28', '2025-06-26', 'https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html', false)
ON CONFLICT (slug) DO UPDATE SET name = EXCLUDED.name, start_date = EXCLUDED.start_date, end_date = EXCLUDED.end_date, council_url = EXCLUDED.council_url;
-- 過去の会期のため、いまの会期（is_active）は変更しない

-- 委員会
INSERT INTO committees (name, description, sort_order)
SELECT '総務委員会', '常任委員会', 1
WHERE NOT EXISTS (SELECT 1 FROM committees WHERE name = '総務委員会');
INSERT INTO committees (name, description, sort_order)
SELECT '厚生委員会', '常任委員会', 2
WHERE NOT EXISTS (SELECT 1 FROM committees WHERE name = '厚生委員会');
INSERT INTO committees (name, description, sort_order)
SELECT '環境まちづくり委員会', '常任委員会', 3
WHERE NOT EXISTS (SELECT 1 FROM committees WHERE name = '環境まちづくり委員会');
INSERT INTO committees (name, description, sort_order)
SELECT '文教委員会', '常任委員会', 4
WHERE NOT EXISTS (SELECT 1 FROM committees WHERE name = '文教委員会');
INSERT INTO committees (name, description, sort_order)
SELECT '予算特別委員会', '特別委員会', 5
WHERE NOT EXISTS (SELECT 1 FROM committees WHERE name = '予算特別委員会');
INSERT INTO committees (name, description, sort_order)
SELECT '決算特別委員会', '特別委員会', 6
WHERE NOT EXISTS (SELECT 1 FROM committees WHERE name = '決算特別委員会');
INSERT INTO committees (name, description, sort_order)
SELECT '議会改革特別委員会', '特別委員会', 7
WHERE NOT EXISTS (SELECT 1 FROM committees WHERE name = '議会改革特別委員会');
INSERT INTO committees (name, description, sort_order)
SELECT '議会運営委員会', '議会運営委員会', 8
WHERE NOT EXISTS (SELECT 1 FROM committees WHERE name = '議会運営委員会');

-- 会派
INSERT INTO factions (name, display_name, sort_order)
SELECT '公明党', '公明党', 1
WHERE NOT EXISTS (SELECT 1 FROM factions WHERE name = '公明党');
INSERT INTO factions (name, display_name, sort_order)
SELECT '自民党安進会・維新の会', '自民党安進会・維新の会', 2
WHERE NOT EXISTS (SELECT 1 FROM factions WHERE name = '自民党安進会・維新の会');
INSERT INTO factions (name, display_name, sort_order)
SELECT '立憲ネット緑たちかわ', '立憲ネット緑たちかわ', 3
WHERE NOT EXISTS (SELECT 1 FROM factions WHERE name = '立憲ネット緑たちかわ');
INSERT INTO factions (name, display_name, sort_order)
SELECT '日本共産党', '日本共産党', 4
WHERE NOT EXISTS (SELECT 1 FROM factions WHERE name = '日本共産党');
INSERT INTO factions (name, display_name, sort_order)
SELECT '立川けやき会', '立川けやき会', 5
WHERE NOT EXISTS (SELECT 1 FROM factions WHERE name = '立川けやき会');
INSERT INTO factions (name, display_name, sort_order)
SELECT 'たちかわ自由民主党 参政党', 'たちかわ自由民主党 参政党', 6
WHERE NOT EXISTS (SELECT 1 FROM factions WHERE name = 'たちかわ自由民主党 参政党');

-- 議案・請願・陳情
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年委員会提出議案第5号', 'bill', '日本政府が核兵器禁止条約に署名・批准することを求める意見書', 'approved', '令和7年6月26日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-iinkaigian5.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-2-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '日本政府が核兵器禁止条約に署名・批准することを求める意見書', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：委員会提出議案第5号
- 区分：委員会提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-iinkaigian5.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年委員会提出議案第5号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '日本政府が核兵器禁止条約に署名・批准することを求める意見書', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：委員会提出議案第5号
- 区分：委員会提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-iinkaigian5.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年委員会提出議案第5号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年委員会提出議案第6号', 'bill', '立川市議会議員政治倫理条例の一部を改正する条例', 'approved', '令和7年6月26日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-iinkaigian6.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-2-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市議会議員政治倫理条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：委員会提出議案第6号
- 区分：委員会提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-iinkaigian6.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年委員会提出議案第6号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市議会議員政治倫理条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：委員会提出議案第6号
- 区分：委員会提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-iinkaigian6.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年委員会提出議案第6号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議員提出議案第4号', 'bill', '地方消費者行政に対する恒久的な財源確保等を求める意見書', 'approved', '令和7年6月26日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7giingian4.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-2-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '地方消費者行政に対する恒久的な財源確保等を求める意見書', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議員提出議案第4号
- 区分：議員提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7giingian4.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議員提出議案第4号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '地方消費者行政に対する恒久的な財源確保等を求める意見書', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議員提出議案第4号
- 区分：議員提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7giingian4.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議員提出議案第4号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第48号', 'bill', '専決処分について（立川市市税賦課徴収条例の一部を改正する条例）', 'approved', '令和7年6月6日、承認', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian48.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-2-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '専決処分について（立川市市税賦課徴収条例の一部を改正する条例）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第48号
- 区分：市長提出議案
- 審議の状況：令和7年6月6日、承認
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian48.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第48号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '専決処分について（立川市市税賦課徴収条例の一部を改正する条例）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第48号
- 区分：市長提出議案
- 審議の状況：令和7年6月6日、承認
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian48.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第48号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第49号', 'bill', '専決処分について（立川市都市計画税条例の一部を改正する条例）', 'approved', '令和7年6月6日、承認', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian49.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-2-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '専決処分について（立川市都市計画税条例の一部を改正する条例）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第49号
- 区分：市長提出議案
- 審議の状況：令和7年6月6日、承認
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian49.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第49号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '専決処分について（立川市都市計画税条例の一部を改正する条例）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第49号
- 区分：市長提出議案
- 審議の状況：令和7年6月6日、承認
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian49.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第49号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第50号', 'bill', '専決処分について［令和7年度立川市一般会計補正予算（第3号）］', 'approved', '令和7年6月6日、承認', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian50.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-2-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '専決処分について［令和7年度立川市一般会計補正予算（第3号）］', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第50号
- 区分：市長提出議案
- 審議の状況：令和7年6月6日、承認
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian50.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第50号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '専決処分について［令和7年度立川市一般会計補正予算（第3号）］', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第50号
- 区分：市長提出議案
- 審議の状況：令和7年6月6日、承認
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian50.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第50号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第51号', 'bill', '専決処分について［令和7年度立川市下水道事業会計補正予算（第1号）］', 'approved', '令和7年6月6日、承認', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian51.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-2-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '専決処分について［令和7年度立川市下水道事業会計補正予算（第1号）］', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第51号
- 区分：市長提出議案
- 審議の状況：令和7年6月6日、承認
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian51.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第51号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '専決処分について［令和7年度立川市下水道事業会計補正予算（第1号）］', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第51号
- 区分：市長提出議案
- 審議の状況：令和7年6月6日、承認
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian51.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第51号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第52号', 'bill', '令和7年度立川市一般会計補正予算（第4号）', 'approved', '令和7年6月6日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian52.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-2-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和7年度立川市一般会計補正予算（第4号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第52号
- 区分：市長提出議案
- 審議の状況：令和7年6月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian52.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第52号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和7年度立川市一般会計補正予算（第4号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第52号
- 区分：市長提出議案
- 審議の状況：令和7年6月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian52.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第52号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第53号', 'bill', '立川市道西122号線の認定について', 'approved', '令和7年6月26日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian53.pdf', (SELECT id FROM committees WHERE name = '環境まちづくり委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-2-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市道西122号線の認定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第53号
- 区分：市長提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian53.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第53号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市道西122号線の認定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第53号
- 区分：市長提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian53.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第53号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第54号', 'bill', '立川市市税賦課徴収条例の一部を改正する条例', 'approved', '令和7年6月6日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian54.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-2-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市市税賦課徴収条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第54号
- 区分：市長提出議案
- 審議の状況：令和7年6月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian54.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第54号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市市税賦課徴収条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第54号
- 区分：市長提出議案
- 審議の状況：令和7年6月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian54.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第54号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第55号', 'bill', '立川市地区計画区域内建築物制限条例の一部を改正する条例', 'approved', '令和7年6月6日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian55.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-2-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市地区計画区域内建築物制限条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第55号
- 区分：市長提出議案
- 審議の状況：令和7年6月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian55.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第55号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市地区計画区域内建築物制限条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第55号
- 区分：市長提出議案
- 審議の状況：令和7年6月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian55.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第55号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第56号', 'bill', '立川市一般廃棄物処理施設に係る生活環境影響調査結果の縦覧等の手続に関する条例の一部を改正する条例', 'approved', '令和7年6月6日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian56.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-2-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市一般廃棄物処理施設に係る生活環境影響調査結果の縦覧等の手続に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第56号
- 区分：市長提出議案
- 審議の状況：令和7年6月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian56.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第56号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市一般廃棄物処理施設に係る生活環境影響調査結果の縦覧等の手続に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第56号
- 区分：市長提出議案
- 審議の状況：令和7年6月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian56.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第56号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第57号', 'bill', '立川市医療事故対策審議会条例の一部を改正する条例', 'approved', '令和7年6月26日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian57.pdf', (SELECT id FROM committees WHERE name = '厚生委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-2-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市医療事故対策審議会条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第57号
- 区分：市長提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian57.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第57号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市医療事故対策審議会条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第57号
- 区分：市長提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian57.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第57号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第58号', 'bill', '立川市予防接種健康被害調査委員会条例', 'approved', '令和7年6月26日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian58.pdf', (SELECT id FROM committees WHERE name = '厚生委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-2-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市予防接種健康被害調査委員会条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第58号
- 区分：市長提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian58.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第58号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市予防接種健康被害調査委員会条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第58号
- 区分：市長提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian58.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第58号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第59号', 'bill', '立川市高齢者住居改良資金貸付条例を廃止する条例', 'approved', '令和7年6月6日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian59.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-2-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市高齢者住居改良資金貸付条例を廃止する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第59号
- 区分：市長提出議案
- 審議の状況：令和7年6月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian59.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第59号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市高齢者住居改良資金貸付条例を廃止する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第59号
- 区分：市長提出議案
- 審議の状況：令和7年6月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian59.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第59号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第60号', 'bill', '立川市特定教育・保育施設及び特定地域型保育事業の利用者負担に関する条例の一部を改正する条例', 'approved', '令和7年6月6日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian60.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-2-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市特定教育・保育施設及び特定地域型保育事業の利用者負担に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第60号
- 区分：市長提出議案
- 審議の状況：令和7年6月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian60.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第60号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市特定教育・保育施設及び特定地域型保育事業の利用者負担に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第60号
- 区分：市長提出議案
- 審議の状況：令和7年6月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian60.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第60号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第61号', 'bill', '立川市非常勤職員給与等支給条例の一部を改正する条例', 'approved', '令和7年6月6日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian61.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-2-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市非常勤職員給与等支給条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第61号
- 区分：市長提出議案
- 審議の状況：令和7年6月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian61.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第61号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市非常勤職員給与等支給条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第61号
- 区分：市長提出議案
- 審議の状況：令和7年6月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian61.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第61号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第62号', 'bill', '令和7年度立川市一般会計補正予算（第5号）', 'approved', '令和7年6月26日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian62.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-2-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和7年度立川市一般会計補正予算（第5号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第62号
- 区分：市長提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian62.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第62号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和7年度立川市一般会計補正予算（第5号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第62号
- 区分：市長提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian62.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第62号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第63号', 'bill', '令和7年度立川市特別会計競輪事業補正予算（第1号）', 'approved', '令和7年6月26日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian63.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-2-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和7年度立川市特別会計競輪事業補正予算（第1号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第63号
- 区分：市長提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian63.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第63号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和7年度立川市特別会計競輪事業補正予算（第1号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第63号
- 区分：市長提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian63.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第63号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第64号', 'bill', '令和7年度立川市特別会計介護保険事業補正予算（第1号）', 'approved', '令和7年6月26日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian64.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-2-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和7年度立川市特別会計介護保険事業補正予算（第1号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第64号
- 区分：市長提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian64.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第64号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和7年度立川市特別会計介護保険事業補正予算（第1号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第64号
- 区分：市長提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian64.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第64号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第65号', 'bill', '令和7年度立川市下水道事業会計補正予算（第2号）', 'approved', '令和7年6月26日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian65.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-2-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和7年度立川市下水道事業会計補正予算（第2号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第65号
- 区分：市長提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian65.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第65号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和7年度立川市下水道事業会計補正予算（第2号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第65号
- 区分：市長提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian65.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第65号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第66号', 'bill', '（仮称）立川市砂川学習館・地域コミュニティ機能複合施設建替え工事（建築・解体）請負変更契約', 'approved', '令和7年6月26日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian66.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-2-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '（仮称）立川市砂川学習館・地域コミュニティ機能複合施設建替え工事（建築・解体）請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第66号
- 区分：市長提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian66.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第66号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '（仮称）立川市砂川学習館・地域コミュニティ機能複合施設建替え工事（建築・解体）請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第66号
- 区分：市長提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian66.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第66号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第67号', 'bill', '（仮称）立川市砂川学習館・地域コミュニティ機能複合施設建替え工事（電気設備）請負変更契約', 'approved', '令和7年6月26日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian67.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-2-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '（仮称）立川市砂川学習館・地域コミュニティ機能複合施設建替え工事（電気設備）請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第67号
- 区分：市長提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian67.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第67号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '（仮称）立川市砂川学習館・地域コミュニティ機能複合施設建替え工事（電気設備）請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第67号
- 区分：市長提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian67.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第67号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第68号', 'bill', '立川市立柏小学校屋上防水及び外壁改修工事請負契約', 'approved', '令和7年6月26日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian68.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-2-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市立柏小学校屋上防水及び外壁改修工事請負契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第68号
- 区分：市長提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian68.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第68号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市立柏小学校屋上防水及び外壁改修工事請負契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第68号
- 区分：市長提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian68.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第68号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第69号', 'bill', '立川市立立川第九中学校中規模改修工事（建築）請負契約', 'approved', '令和7年6月26日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian69.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-2-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市立立川第九中学校中規模改修工事（建築）請負契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第69号
- 区分：市長提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian69.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第69号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市立立川第九中学校中規模改修工事（建築）請負契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第69号
- 区分：市長提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian69.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第69号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第70号', 'bill', '立川市西砂学童保育所・西砂小くるプレルーム（仮称）建替工事（建築）請負契約', 'approved', '令和7年6月26日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian70.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-2-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市西砂学童保育所・西砂小くるプレルーム（仮称）建替工事（建築）請負契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第70号
- 区分：市長提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian70.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第70号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市西砂学童保育所・西砂小くるプレルーム（仮称）建替工事（建築）請負契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第70号
- 区分：市長提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian70.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第70号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第71号', 'bill', '立川市ゼロカーボンシティ宣言', 'approved', '令和7年6月26日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian71.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-2-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市ゼロカーボンシティ宣言', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第71号
- 区分：市長提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian71.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第71号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市ゼロカーボンシティ宣言', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第71号
- 区分：市長提出議案
- 審議の状況：令和7年6月26日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/024/684/r7-gian71.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第71号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第72号', 'bill', '立川市固定資産評価審査委員会委員の選任について', 'approved', '令和7年6月26日、同意', NULL, NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-2-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市固定資産評価審査委員会委員の選任について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第72号
- 区分：市長提出議案
- 審議の状況：令和7年6月26日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第72号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市固定資産評価審査委員会委員の選任について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第2回定例会
- 番号：議案第72号
- 区分：市長提出議案
- 審議の状況：令和7年6月26日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024613/1024684.html' FROM bills WHERE bill_number = '令和7年議案第72号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;

COMMIT;
