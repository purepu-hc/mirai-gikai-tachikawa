-- 生成元: packages/tachikawa-ingest（AI不使用）
-- 出典: https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html
-- 対象: 令和6年第4回定例会（議案 39 件、請願・陳情 0 件）
BEGIN;

-- 会期
INSERT INTO council_sessions (name, slug, start_date, end_date, council_url, is_active)
VALUES ('令和6年第4回定例会', 'r6-4-teireikai', '2024-11-29', '2024-12-23', 'https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html', false)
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
INSERT INTO committees (name, description, sort_order, is_active)
SELECT '厚生産業委員会', '常任委員会（以前の名称）', 101, false
WHERE NOT EXISTS (SELECT 1 FROM committees WHERE name = '厚生産業委員会');
INSERT INTO committees (name, description, sort_order, is_active)
SELECT '環境建設委員会', '常任委員会（以前の名称）', 102, false
WHERE NOT EXISTS (SELECT 1 FROM committees WHERE name = '環境建設委員会');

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
VALUES ('令和6年議案第94号', 'bill', '専決処分について［令和6年度立川市一般会計補正予算（第5号）］', 'approved', '令和6年11月29日、承認', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian94.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '専決処分について［令和6年度立川市一般会計補正予算（第5号）］', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第94号
- 区分：市長提出議案
- 審議の状況：令和6年11月29日、承認
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian94.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第94号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '専決処分について［令和6年度立川市一般会計補正予算（第5号）］', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第94号
- 区分：市長提出議案
- 審議の状況：令和6年11月29日、承認
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian94.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第94号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第95号', 'bill', '令和6年度立川市一般会計補正予算（第6号）', 'approved', '令和6年11月29日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian95.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和6年度立川市一般会計補正予算（第6号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第95号
- 区分：市長提出議案
- 審議の状況：令和6年11月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian95.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第95号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和6年度立川市一般会計補正予算（第6号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第95号
- 区分：市長提出議案
- 審議の状況：令和6年11月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian95.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第95号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第96号', 'bill', '令和6年度立川市特別会計競輪事業補正予算（第3号）', 'approved', '令和6年11月29日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian96.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和6年度立川市特別会計競輪事業補正予算（第3号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第96号
- 区分：市長提出議案
- 審議の状況：令和6年11月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian96.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第96号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和6年度立川市特別会計競輪事業補正予算（第3号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第96号
- 区分：市長提出議案
- 審議の状況：令和6年11月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian96.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第96号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第97号', 'bill', '令和6年度立川市下水道事業会計補正予算（第2号）', 'approved', '令和6年11月29日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian97.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和6年度立川市下水道事業会計補正予算（第2号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第97号
- 区分：市長提出議案
- 審議の状況：令和6年11月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian97.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第97号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和6年度立川市下水道事業会計補正予算（第2号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第97号
- 区分：市長提出議案
- 審議の状況：令和6年11月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian97.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第97号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第98号', 'bill', '新清掃工場整備運営事業基本契約変更契約', 'approved', '令和6年12月6日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian98.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '新清掃工場整備運営事業基本契約変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第98号
- 区分：市長提出議案
- 審議の状況：令和6年12月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian98.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第98号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '新清掃工場整備運営事業基本契約変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第98号
- 区分：市長提出議案
- 審議の状況：令和6年12月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian98.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第98号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第99号', 'bill', '立川市柴崎市民体育館中規模改修工事（建築）請負契約', 'approved', '令和6年12月6日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian99.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市柴崎市民体育館中規模改修工事（建築）請負契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第99号
- 区分：市長提出議案
- 審議の状況：令和6年12月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian99.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第99号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市柴崎市民体育館中規模改修工事（建築）請負契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第99号
- 区分：市長提出議案
- 審議の状況：令和6年12月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian99.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第99号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第100号', 'bill', '立川市柴崎市民体育館中規模改修工事（電気設備）請負契約', 'approved', '令和6年12月6日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian100.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市柴崎市民体育館中規模改修工事（電気設備）請負契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第100号
- 区分：市長提出議案
- 審議の状況：令和6年12月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian100.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第100号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市柴崎市民体育館中規模改修工事（電気設備）請負契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第100号
- 区分：市長提出議案
- 審議の状況：令和6年12月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian100.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第100号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第101号', 'bill', '立川市柴崎市民体育館中規模改修工事（機械設備）請負契約', 'approved', '令和6年12月6日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian101.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市柴崎市民体育館中規模改修工事（機械設備）請負契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第101号
- 区分：市長提出議案
- 審議の状況：令和6年12月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian101.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第101号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市柴崎市民体育館中規模改修工事（機械設備）請負契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第101号
- 区分：市長提出議案
- 審議の状況：令和6年12月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian101.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第101号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第102号', 'bill', '立川市児童館及び立川市学童保育所（南ブロック）の指定管理者の指定について', 'approved', '令和6年12月23日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian102.pdf', (SELECT id FROM committees WHERE name = '厚生産業委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市児童館及び立川市学童保育所（南ブロック）の指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第102号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian102.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第102号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市児童館及び立川市学童保育所（南ブロック）の指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第102号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian102.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第102号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第103号', 'bill', '立川市上砂児童館及び立川市上砂第三学童保育所の指定管理者の指定について', 'approved', '令和6年12月23日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian103.pdf', (SELECT id FROM committees WHERE name = '厚生産業委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市上砂児童館及び立川市上砂第三学童保育所の指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第103号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian103.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第103号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市上砂児童館及び立川市上砂第三学童保育所の指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第103号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian103.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第103号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第104号', 'bill', '訴えの提起について', 'approved', '令和6年12月6日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian104.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '訴えの提起について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第104号
- 区分：市長提出議案
- 審議の状況：令和6年12月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian104.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第104号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '訴えの提起について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第104号
- 区分：市長提出議案
- 審議の状況：令和6年12月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian104.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第104号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第105号', 'bill', '立川市事務手数料条例の一部を改正する条例', 'approved', '令和6年12月6日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian105.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市事務手数料条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第105号
- 区分：市長提出議案
- 審議の状況：令和6年12月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian105.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第105号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市事務手数料条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第105号
- 区分：市長提出議案
- 審議の状況：令和6年12月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian105.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第105号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第106号', 'bill', '立川市地域包括支援センターにおける包括的支援事業の実施に関する基準を定める条例の一部を改正する条例', 'approved', '令和6年12月6日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian106.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市地域包括支援センターにおける包括的支援事業の実施に関する基準を定める条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第106号
- 区分：市長提出議案
- 審議の状況：令和6年12月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian106.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第106号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市地域包括支援センターにおける包括的支援事業の実施に関する基準を定める条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第106号
- 区分：市長提出議案
- 審議の状況：令和6年12月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian106.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第106号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第107号', 'bill', '立川市子育て支援・保健センター条例', 'approved', '令和6年12月23日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian107.pdf', (SELECT id FROM committees WHERE name = '厚生産業委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市子育て支援・保健センター条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第107号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian107.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第107号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市子育て支援・保健センター条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第107号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian107.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第107号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第108号', 'bill', '立川市議会議員の報酬及び費用弁償等に関する条例の一部を改正する条例', 'approved', '令和6年11月29日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian108.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市議会議員の報酬及び費用弁償等に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第108号
- 区分：市長提出議案
- 審議の状況：令和6年11月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian108.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第108号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市議会議員の報酬及び費用弁償等に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第108号
- 区分：市長提出議案
- 審議の状況：令和6年11月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian108.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第108号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第109号', 'bill', '立川市常勤特別職職員給与等支給条例の一部を改正する条例', 'approved', '令和6年11月29日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian109.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市常勤特別職職員給与等支給条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第109号
- 区分：市長提出議案
- 審議の状況：令和6年11月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian109.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第109号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市常勤特別職職員給与等支給条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第109号
- 区分：市長提出議案
- 審議の状況：令和6年11月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian109.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第109号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第110号', 'bill', '立川市一般職の職員の給与に関する条例の一部を改正する条例', 'approved', '令和6年11月29日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian110.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市一般職の職員の給与に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第110号
- 区分：市長提出議案
- 審議の状況：令和6年11月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian110.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第110号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市一般職の職員の給与に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第110号
- 区分：市長提出議案
- 審議の状況：令和6年11月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian110.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第110号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第111号', 'bill', '立川市会計年度任用職員の報酬等に関する条例の一部を改正する条例', 'approved', '令和6年11月29日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian111.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市会計年度任用職員の報酬等に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第111号
- 区分：市長提出議案
- 審議の状況：令和6年11月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian111.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第111号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市会計年度任用職員の報酬等に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第111号
- 区分：市長提出議案
- 審議の状況：令和6年11月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian111.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第111号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第112号', 'bill', '立川市職員退職手当支給条例の一部を改正する条例', 'approved', '令和6年12月6日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian112.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市職員退職手当支給条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第112号
- 区分：市長提出議案
- 審議の状況：令和6年12月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian112.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第112号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市職員退職手当支給条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第112号
- 区分：市長提出議案
- 審議の状況：令和6年12月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian112.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第112号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第113号', 'bill', '立川市組織条例の一部を改正する条例', 'approved', '令和6年12月23日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian113.pdf', (SELECT id FROM committees WHERE name = '総務委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市組織条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第113号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian113.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第113号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市組織条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第113号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian113.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第113号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第114号', 'bill', '刑法等の一部を改正する法律の施行に伴う関係条例の整理に関する条例', 'approved', '令和6年12月6日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian114.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '刑法等の一部を改正する法律の施行に伴う関係条例の整理に関する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第114号
- 区分：市長提出議案
- 審議の状況：令和6年12月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian114.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第114号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '刑法等の一部を改正する法律の施行に伴う関係条例の整理に関する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第114号
- 区分：市長提出議案
- 審議の状況：令和6年12月6日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian114.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第114号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第115号', 'bill', '令和6年度立川市一般会計補正予算（第7号）', 'approved', '令和6年12月23日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian115.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和6年度立川市一般会計補正予算（第7号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第115号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian115.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第115号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和6年度立川市一般会計補正予算（第7号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第115号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian115.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第115号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第116号', 'bill', '令和6年度立川市特別会計競輪事業補正予算（第4号）', 'approved', '令和6年12月23日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian116.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和6年度立川市特別会計競輪事業補正予算（第4号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第116号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian116.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第116号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和6年度立川市特別会計競輪事業補正予算（第4号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第116号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian116.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第116号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第117号', 'bill', '令和6年度立川市特別会計駐車場事業補正予算（第2号）', 'approved', '令和6年12月23日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian117.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和6年度立川市特別会計駐車場事業補正予算（第2号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第117号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian117.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第117号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和6年度立川市特別会計駐車場事業補正予算（第2号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第117号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian117.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第117号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第118号', 'bill', '令和6年度立川市特別会計介護保険事業補正予算（第2号）', 'approved', '令和6年12月23日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian118.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和6年度立川市特別会計介護保険事業補正予算（第2号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第118号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian118.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第118号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和6年度立川市特別会計介護保険事業補正予算（第2号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第118号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian118.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第118号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第119号', 'bill', '令和6年度立川市下水道事業会計補正予算（第3号）', 'approved', '令和6年12月23日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian119.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和6年度立川市下水道事業会計補正予算（第3号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第119号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian119.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第119号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和6年度立川市下水道事業会計補正予算（第3号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第119号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian119.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第119号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第120号', 'bill', '（仮称）立川市砂川学習館・地域コミュニティ機能複合施設建替え工事（建築・解体）請負変更契約', 'approved', '令和6年12月23日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian120.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '（仮称）立川市砂川学習館・地域コミュニティ機能複合施設建替え工事（建築・解体）請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第120号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian120.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第120号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '（仮称）立川市砂川学習館・地域コミュニティ機能複合施設建替え工事（建築・解体）請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第120号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian120.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第120号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第121号', 'bill', '（仮称）立川市砂川学習館・地域コミュニティ機能複合施設建替え工事（電気設備）請負変更契約', 'approved', '令和6年12月23日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian121.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '（仮称）立川市砂川学習館・地域コミュニティ機能複合施設建替え工事（電気設備）請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第121号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian121.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第121号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '（仮称）立川市砂川学習館・地域コミュニティ機能複合施設建替え工事（電気設備）請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第121号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian121.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第121号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第122号', 'bill', '立川市立第二小学校等複合施設整備事業施設整備請負契約', 'approved', '令和6年12月23日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian122.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市立第二小学校等複合施設整備事業施設整備請負契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第122号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian122.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第122号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市立第二小学校等複合施設整備事業施設整備請負契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第122号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian122.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第122号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第123号', 'bill', '立川市立松中小学校中規模改修工事（建築）請負変更契約', 'approved', '令和6年12月23日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian123.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市立松中小学校中規模改修工事（建築）請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第123号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian123.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第123号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市立松中小学校中規模改修工事（建築）請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第123号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian123.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第123号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第124号', 'bill', '立川競輪場施設改修工事（第2期）（建築・電気設備・機械設備）請負変更契約', 'approved', '令和6年12月23日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian124.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川競輪場施設改修工事（第2期）（建築・電気設備・機械設備）請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第124号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian124.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第124号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川競輪場施設改修工事（第2期）（建築・電気設備・機械設備）請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第124号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian124.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第124号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第125号', 'bill', '（仮称）子育て・健康複合施設新築工事（建築）請負変更契約', 'approved', '令和6年12月23日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian125.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '（仮称）子育て・健康複合施設新築工事（建築）請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第125号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian125.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第125号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '（仮称）子育て・健康複合施設新築工事（建築）請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第125号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian125.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第125号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第126号', 'bill', '（仮称）子育て・健康複合施設新築工事（電気設備）請負変更契約', 'approved', '令和6年12月23日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian126.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '（仮称）子育て・健康複合施設新築工事（電気設備）請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第126号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian126.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第126号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '（仮称）子育て・健康複合施設新築工事（電気設備）請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第126号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian126.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第126号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第127号', 'bill', '（仮称）子育て・健康複合施設新築工事（機械設備）請負変更契約', 'approved', '令和6年12月23日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian127.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '（仮称）子育て・健康複合施設新築工事（機械設備）請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第127号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian127.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第127号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '（仮称）子育て・健康複合施設新築工事（機械設備）請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第127号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian127.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第127号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第128号', 'bill', '令和6年度立川市一般会計補正予算（第8号）', 'approved', '令和6年12月23日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian128.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和6年度立川市一般会計補正予算（第8号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第128号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian128.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第128号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和6年度立川市一般会計補正予算（第8号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第128号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/022/966/gian128.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第128号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第129号', 'bill', '立川市教育委員会委員の任命について', 'approved', '令和6年12月23日、同意', NULL, NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市教育委員会委員の任命について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第129号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第129号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市教育委員会委員の任命について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第129号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第129号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第130号', 'bill', '人権擁護委員候補者の推薦について', 'approved', '令和6年12月23日、同意', NULL, NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '人権擁護委員候補者の推薦について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第130号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第130号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '人権擁護委員候補者の推薦について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第130号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第130号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第131号', 'bill', '人権擁護委員候補者の推薦について', 'approved', '令和6年12月23日、同意', NULL, NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '人権擁護委員候補者の推薦について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第131号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第131号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '人権擁護委員候補者の推薦について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第131号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第131号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和6年議案第132号', 'bill', '人権擁護委員候補者の推薦について', 'approved', '令和6年12月23日、同意', NULL, NULL, (SELECT id FROM council_sessions WHERE slug = 'r6-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '人権擁護委員候補者の推薦について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第132号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第132号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '人権擁護委員候補者の推薦について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和6年第4回定例会
- 番号：議案第132号
- 区分：市長提出議案
- 審議の状況：令和6年12月23日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1020501/1022963/1022966.html' FROM bills WHERE bill_number = '令和6年議案第132号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;

COMMIT;
