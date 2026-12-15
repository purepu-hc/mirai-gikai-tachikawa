-- 生成元: packages/tachikawa-ingest（AI不使用）
-- 出典: https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html
-- 対象: 令和7年第4回定例会（議案 36 件、請願・陳情 0 件）
BEGIN;

-- 会期
INSERT INTO council_sessions (name, slug, start_date, end_date, council_url, is_active)
VALUES ('令和7年第4回定例会', 'r7-4-teireikai', '2025-11-28', '2025-12-18', 'https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html', false)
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
VALUES ('令和7年議員提出議案第5号', 'bill', '脳脊髄液漏出症患者の救済を求める意見書', 'approved', '令和7年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7giingian5.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '脳脊髄液漏出症患者の救済を求める意見書', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議員提出議案第5号
- 区分：議員提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7giingian5.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議員提出議案第5号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '脳脊髄液漏出症患者の救済を求める意見書', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議員提出議案第5号
- 区分：議員提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7giingian5.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議員提出議案第5号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議員提出議案第6号', 'bill', '地方の福祉人材確保の取組に向けた財政措置を求める意見書', 'approved', '令和7年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7giingian6.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '地方の福祉人材確保の取組に向けた財政措置を求める意見書', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議員提出議案第6号
- 区分：議員提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7giingian6.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議員提出議案第6号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '地方の福祉人材確保の取組に向けた財政措置を求める意見書', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議員提出議案第6号
- 区分：議員提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7giingian6.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議員提出議案第6号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議員提出議案第7号', 'bill', '太陽光発電設備のリサイクル推進及び適正な廃棄処理に関する意見書', 'approved', '令和7年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7giingian7.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '太陽光発電設備のリサイクル推進及び適正な廃棄処理に関する意見書', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議員提出議案第7号
- 区分：議員提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7giingian7.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議員提出議案第7号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '太陽光発電設備のリサイクル推進及び適正な廃棄処理に関する意見書', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議員提出議案第7号
- 区分：議員提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7giingian7.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議員提出議案第7号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議員提出議案第8号', 'bill', '学校給食の無償化に関する意見書', 'approved', '令和7年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7giingian8.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '学校給食の無償化に関する意見書', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議員提出議案第8号
- 区分：議員提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7giingian8.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議員提出議案第8号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '学校給食の無償化に関する意見書', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議員提出議案第8号
- 区分：議員提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7giingian8.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議員提出議案第8号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第111号', 'bill', '専決処分について((仮称)立川市砂川学習館・地域コミュニティ機能複合施設建替え工事(建築・解体)請負変更契約)', 'approved', '令和7年11月28日、承認', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian111.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '専決処分について((仮称)立川市砂川学習館・地域コミュニティ機能複合施設建替え工事(建築・解体)請負変更契約)', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第111号
- 区分：市長提出議案
- 審議の状況：令和7年11月28日、承認
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian111.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第111号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '専決処分について((仮称)立川市砂川学習館・地域コミュニティ機能複合施設建替え工事(建築・解体)請負変更契約)', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第111号
- 区分：市長提出議案
- 審議の状況：令和7年11月28日、承認
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian111.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第111号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第112号', 'bill', '専決処分について((仮称)立川市砂川学習館・地域コミュニティ機能複合施設建替え工事(電気設備)請負変更契約)', 'approved', '令和7年11月28日、承認', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian112.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '専決処分について((仮称)立川市砂川学習館・地域コミュニティ機能複合施設建替え工事(電気設備)請負変更契約)', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第112号
- 区分：市長提出議案
- 審議の状況：令和7年11月28日、承認
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian112.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第112号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '専決処分について((仮称)立川市砂川学習館・地域コミュニティ機能複合施設建替え工事(電気設備)請負変更契約)', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第112号
- 区分：市長提出議案
- 審議の状況：令和7年11月28日、承認
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian112.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第112号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第113号', 'bill', '令和7年度立川市一般会計補正予算(第8号)', 'approved', '令和7年11月28日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian113.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和7年度立川市一般会計補正予算(第8号)', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第113号
- 区分：市長提出議案
- 審議の状況：令和7年11月28日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian113.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第113号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和7年度立川市一般会計補正予算(第8号)', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第113号
- 区分：市長提出議案
- 審議の状況：令和7年11月28日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian113.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第113号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第114号', 'bill', '令和7年度立川市特別会計競輪事業補正予算(第3号)', 'approved', '令和7年11月28日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian114.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和7年度立川市特別会計競輪事業補正予算(第3号)', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第114号
- 区分：市長提出議案
- 審議の状況：令和7年11月28日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian114.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第114号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和7年度立川市特別会計競輪事業補正予算(第3号)', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第114号
- 区分：市長提出議案
- 審議の状況：令和7年11月28日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian114.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第114号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第115号', 'bill', '令和7年度立川市下水道事業会計補正予算(第3号)', 'approved', '令和7年11月28日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian115.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和7年度立川市下水道事業会計補正予算(第3号)', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第115号
- 区分：市長提出議案
- 審議の状況：令和7年11月28日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian115.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第115号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和7年度立川市下水道事業会計補正予算(第3号)', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第115号
- 区分：市長提出議案
- 審議の状況：令和7年11月28日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian115.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第115号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第116号', 'bill', '立川市市民体育館の指定管理者の指定について', 'approved', '令和7年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian116.pdf', (SELECT id FROM committees WHERE name = '文教委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市市民体育館の指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第116号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian116.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第116号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市市民体育館の指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第116号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian116.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第116号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第117号', 'bill', '立川市児童館及び立川市学童保育所(北ブロック)の指定管理者の指定について', 'approved', '令和7年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian117.pdf', (SELECT id FROM committees WHERE name = '厚生委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市児童館及び立川市学童保育所(北ブロック)の指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第117号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian117.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第117号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市児童館及び立川市学童保育所(北ブロック)の指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第117号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian117.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第117号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第118号', 'bill', '立川市事務手数料条例の一部を改正する条例', 'approved', '令和7年12月5日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian118.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市事務手数料条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第118号
- 区分：市長提出議案
- 審議の状況：令和7年12月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian118.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第118号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市事務手数料条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第118号
- 区分：市長提出議案
- 審議の状況：令和7年12月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian118.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第118号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第119号', 'bill', '立川市公園条例の一部を改正する条例', 'approved', '令和7年12月5日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian119.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市公園条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第119号
- 区分：市長提出議案
- 審議の状況：令和7年12月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian119.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第119号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市公園条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第119号
- 区分：市長提出議案
- 審議の状況：令和7年12月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian119.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第119号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第120号', 'bill', '立川市下水道条例の一部を改正する条例', 'approved', '令和7年12月5日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian120.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市下水道条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第120号
- 区分：市長提出議案
- 審議の状況：令和7年12月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian120.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第120号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市下水道条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第120号
- 区分：市長提出議案
- 審議の状況：令和7年12月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian120.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第120号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第121号', 'bill', '立川市家庭的保育事業等の設備及び運営に関する基準を定める条例の一部を改正する条例', 'approved', '令和7年12月5日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian121.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市家庭的保育事業等の設備及び運営に関する基準を定める条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第121号
- 区分：市長提出議案
- 審議の状況：令和7年12月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian121.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第121号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市家庭的保育事業等の設備及び運営に関する基準を定める条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第121号
- 区分：市長提出議案
- 審議の状況：令和7年12月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian121.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第121号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第122号', 'bill', '立川市特定教育・保育施設及び特定地域型保育事業の運営に関する基準を定める条例の一部を改正する条例', 'approved', '令和7年12月5日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian122.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市特定教育・保育施設及び特定地域型保育事業の運営に関する基準を定める条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第122号
- 区分：市長提出議案
- 審議の状況：令和7年12月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian122.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第122号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市特定教育・保育施設及び特定地域型保育事業の運営に関する基準を定める条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第122号
- 区分：市長提出議案
- 審議の状況：令和7年12月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian122.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第122号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第123号', 'bill', '立川市乳児等通園支援事業の設備及び運営に関する基準を定める条例の一部を改正する条例', 'approved', '令和7年12月5日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian123.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市乳児等通園支援事業の設備及び運営に関する基準を定める条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第123号
- 区分：市長提出議案
- 審議の状況：令和7年12月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian123.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第123号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市乳児等通園支援事業の設備及び運営に関する基準を定める条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第123号
- 区分：市長提出議案
- 審議の状況：令和7年12月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian123.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第123号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第124号', 'bill', '立川市放課後児童健全育成事業の設備及び運営に関する基準を定める条例の一部を改正する条例', 'approved', '令和7年12月5日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian124.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市放課後児童健全育成事業の設備及び運営に関する基準を定める条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第124号
- 区分：市長提出議案
- 審議の状況：令和7年12月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian124.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第124号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市放課後児童健全育成事業の設備及び運営に関する基準を定める条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第124号
- 区分：市長提出議案
- 審議の状況：令和7年12月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian124.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第124号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第125号', 'bill', '立川市議会議員の報酬及び費用弁償等に関する条例の一部を改正する条例', 'approved', '令和7年11月28日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian125.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市議会議員の報酬及び費用弁償等に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第125号
- 区分：市長提出議案
- 審議の状況：令和7年11月28日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian125.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第125号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市議会議員の報酬及び費用弁償等に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第125号
- 区分：市長提出議案
- 審議の状況：令和7年11月28日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian125.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第125号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第126号', 'bill', '立川市常勤特別職職員給与等支給条例の一部を改正する条例', 'approved', '令和7年11月28日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian126.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市常勤特別職職員給与等支給条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第126号
- 区分：市長提出議案
- 審議の状況：令和7年11月28日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian126.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第126号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市常勤特別職職員給与等支給条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第126号
- 区分：市長提出議案
- 審議の状況：令和7年11月28日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian126.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第126号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第127号', 'bill', '立川市一般職の職員の給与に関する条例の一部を改正する条例', 'approved', '令和7年11月28日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian127.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市一般職の職員の給与に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第127号
- 区分：市長提出議案
- 審議の状況：令和7年11月28日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian127.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第127号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市一般職の職員の給与に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第127号
- 区分：市長提出議案
- 審議の状況：令和7年11月28日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian127.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第127号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第128号', 'bill', '立川市会計年度任用職員の報酬等に関する条例の一部を改正する条例', 'approved', '令和7年11月28日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian128.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市会計年度任用職員の報酬等に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第128号
- 区分：市長提出議案
- 審議の状況：令和7年11月28日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian128.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第128号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市会計年度任用職員の報酬等に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第128号
- 区分：市長提出議案
- 審議の状況：令和7年11月28日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian128.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第128号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第129号', 'bill', '立川市公告式条例の一部を改正する条例', 'approved', '令和7年12月5日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian129.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市公告式条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第129号
- 区分：市長提出議案
- 審議の状況：令和7年12月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian129.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第129号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市公告式条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第129号
- 区分：市長提出議案
- 審議の状況：令和7年12月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian129.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第129号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第130号', 'bill', '令和7年度立川市一般会計補正予算(第9号)', 'approved', '令和7年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian130.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和7年度立川市一般会計補正予算(第9号)', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第130号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian130.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第130号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和7年度立川市一般会計補正予算(第9号)', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第130号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian130.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第130号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第131号', 'bill', '令和7年度立川市特別会計競輪事業補正予算(第4号)', 'approved', '令和7年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian131.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和7年度立川市特別会計競輪事業補正予算(第4号)', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第131号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian131.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第131号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和7年度立川市特別会計競輪事業補正予算(第4号)', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第131号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian131.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第131号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第132号', 'bill', '令和7年度立川市特別会計介護保険事業補正予算(第2号)', 'approved', '令和7年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian132.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和7年度立川市特別会計介護保険事業補正予算(第2号)', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第132号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian132.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第132号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和7年度立川市特別会計介護保険事業補正予算(第2号)', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第132号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian132.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第132号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第133号', 'bill', '立川市立柏小学校屋上防水及び外壁改修工事請負変更契約', 'approved', '令和7年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian133.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市立柏小学校屋上防水及び外壁改修工事請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第133号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian133.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第133号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市立柏小学校屋上防水及び外壁改修工事請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第133号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian133.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第133号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第134号', 'bill', '立川市立立川第九中学校中規模改修工事(建築)請負変更契約', 'approved', '令和7年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian134.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市立立川第九中学校中規模改修工事(建築)請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第134号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian134.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第134号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市立立川第九中学校中規模改修工事(建築)請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第134号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian134.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第134号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第135号', 'bill', '立川競輪場施設改修工事(第2期)(建築・電気設備・機械設備)請負変更契約', 'approved', '令和7年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian135.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川競輪場施設改修工事(第2期)(建築・電気設備・機械設備)請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第135号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian135.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第135号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川競輪場施設改修工事(第2期)(建築・電気設備・機械設備)請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第135号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian135.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第135号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第136号', 'bill', '立川市柴崎市民体育館中規模改修工事(建築)請負変更契約', 'approved', '令和7年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian136.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市柴崎市民体育館中規模改修工事(建築)請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第136号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian136.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第136号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市柴崎市民体育館中規模改修工事(建築)請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第136号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian136.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第136号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第137号', 'bill', '立川市柴崎市民体育館中規模改修工事(電気設備)請負変更契約', 'approved', '令和7年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian137.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市柴崎市民体育館中規模改修工事(電気設備)請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第137号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian137.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第137号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市柴崎市民体育館中規模改修工事(電気設備)請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第137号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian137.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第137号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第138号', 'bill', '立川市柴崎市民体育館中規模改修工事(機械設備)請負変更契約', 'approved', '令和7年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian138.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市柴崎市民体育館中規模改修工事(機械設備)請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第138号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian138.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第138号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市柴崎市民体育館中規模改修工事(機械設備)請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第138号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian138.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第138号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第139号', 'bill', '立川市核兵器廃絶平和都市宣言', 'approved', '令和7年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian139.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市核兵器廃絶平和都市宣言', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第139号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian139.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第139号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市核兵器廃絶平和都市宣言', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第139号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/318/r7-gian139.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第139号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第140号', 'bill', '立川市教育委員会委員の任命について', 'approved', '令和7年12月18日、同意', NULL, NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市教育委員会委員の任命について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第140号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第140号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市教育委員会委員の任命について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第140号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第140号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第141号', 'bill', '立川市固定資産評価審査委員会委員の選任について', 'approved', '令和7年12月18日、同意', NULL, NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市固定資産評価審査委員会委員の選任について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第141号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第141号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市固定資産評価審査委員会委員の選任について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第141号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第141号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第142号', 'bill', '立川市固定資産評価審査委員会委員の選任について', 'approved', '令和7年12月18日、同意', NULL, NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市固定資産評価審査委員会委員の選任について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第142号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第142号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市固定資産評価審査委員会委員の選任について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第4回定例会
- 番号：議案第142号
- 区分：市長提出議案
- 審議の状況：令和7年12月18日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024618/1025318.html' FROM bills WHERE bill_number = '令和7年議案第142号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;

COMMIT;
