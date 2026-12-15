-- 生成元: packages/tachikawa-ingest（AI不使用）
-- 出典: https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html
-- 対象: 令和7年第3回定例会（議案 38 件、請願・陳情 0 件）
BEGIN;

-- 会期
INSERT INTO council_sessions (name, slug, start_date, end_date, council_url, is_active)
VALUES ('令和7年第3回定例会', 'r7-3-teireikai', '2025-09-01', '2025-09-29', 'https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html', false)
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
VALUES ('令和7年議案第73号', 'bill', '令和6年度立川市一般会計歳入歳出決算', 'approved', '令和7年9月29日、認定', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian73-78.pdf', (SELECT id FROM committees WHERE name = '決算特別委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和6年度立川市一般会計歳入歳出決算', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第73号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、認定
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian73-78.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第73号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和6年度立川市一般会計歳入歳出決算', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第73号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、認定
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian73-78.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第73号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第74号', 'bill', '令和6年度立川市特別会計競輪事業歳入歳出決算', 'approved', '令和7年9月29日、認定', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian73-78.pdf', (SELECT id FROM committees WHERE name = '決算特別委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和6年度立川市特別会計競輪事業歳入歳出決算', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第74号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、認定
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian73-78.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第74号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和6年度立川市特別会計競輪事業歳入歳出決算', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第74号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、認定
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian73-78.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第74号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第75号', 'bill', '令和6年度立川市特別会計国民健康保険事業歳入歳出決算', 'approved', '令和7年9月29日、認定', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian73-78.pdf', (SELECT id FROM committees WHERE name = '決算特別委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和6年度立川市特別会計国民健康保険事業歳入歳出決算', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第75号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、認定
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian73-78.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第75号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和6年度立川市特別会計国民健康保険事業歳入歳出決算', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第75号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、認定
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian73-78.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第75号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第76号', 'bill', '令和6年度立川市特別会計駐車場事業歳入歳出決算', 'approved', '令和7年9月29日、認定', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian73-78.pdf', (SELECT id FROM committees WHERE name = '決算特別委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和6年度立川市特別会計駐車場事業歳入歳出決算', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第76号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、認定
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian73-78.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第76号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和6年度立川市特別会計駐車場事業歳入歳出決算', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第76号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、認定
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian73-78.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第76号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第77号', 'bill', '令和6年度立川市特別会計介護保険事業歳入歳出決算', 'approved', '令和7年9月29日、認定', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian73-78.pdf', (SELECT id FROM committees WHERE name = '決算特別委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和6年度立川市特別会計介護保険事業歳入歳出決算', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第77号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、認定
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian73-78.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第77号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和6年度立川市特別会計介護保険事業歳入歳出決算', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第77号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、認定
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian73-78.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第77号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第78号', 'bill', '令和6年度立川市特別会計後期高齢者医療事業歳入歳出決算', 'approved', '令和7年9月29日、認定', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian73-78.pdf', (SELECT id FROM committees WHERE name = '決算特別委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和6年度立川市特別会計後期高齢者医療事業歳入歳出決算', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第78号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、認定
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian73-78.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第78号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和6年度立川市特別会計後期高齢者医療事業歳入歳出決算', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第78号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、認定
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian73-78.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第78号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第79号', 'bill', '令和6年度立川市下水道事業会計決算', 'approved', '令和7年9月29日、認定', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian79.pdf', (SELECT id FROM committees WHERE name = '決算特別委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和6年度立川市下水道事業会計決算', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第79号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、認定
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian79.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第79号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和6年度立川市下水道事業会計決算', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第79号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、認定
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian79.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第79号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第80号', 'bill', '令和7年度立川市一般会計補正予算（第6号）', 'approved', '令和7年9月5日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian80.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和7年度立川市一般会計補正予算（第6号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第80号
- 区分：市長提出議案
- 審議の状況：令和7年9月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian80.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第80号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和7年度立川市一般会計補正予算（第6号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第80号
- 区分：市長提出議案
- 審議の状況：令和7年9月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian80.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第80号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第81号', 'bill', '令和7年度立川市特別会計国民健康保険事業補正予算（第1号）', 'approved', '令和7年9月5日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian81.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和7年度立川市特別会計国民健康保険事業補正予算（第1号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第81号
- 区分：市長提出議案
- 審議の状況：令和7年9月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian81.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第81号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和7年度立川市特別会計国民健康保険事業補正予算（第1号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第81号
- 区分：市長提出議案
- 審議の状況：令和7年9月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian81.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第81号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第82号', 'bill', '令和7年度立川市特別会計後期高齢者医療事業補正予算（第1号）', 'approved', '令和7年9月5日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian82.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和7年度立川市特別会計後期高齢者医療事業補正予算（第1号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第82号
- 区分：市長提出議案
- 審議の状況：令和7年9月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian82.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第82号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和7年度立川市特別会計後期高齢者医療事業補正予算（第1号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第82号
- 区分：市長提出議案
- 審議の状況：令和7年9月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian82.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第82号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第83号', 'bill', '消防自動車の買入れについて', 'approved', '令和7年9月5日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian83.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '消防自動車の買入れについて', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第83号
- 区分：市長提出議案
- 審議の状況：令和7年9月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian83.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第83号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '消防自動車の買入れについて', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第83号
- 区分：市長提出議案
- 審議の状況：令和7年9月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian83.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第83号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第84号', 'bill', '立川市道西123号線の認定について', 'approved', '令和7年9月29日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian84.pdf', (SELECT id FROM committees WHERE name = '環境まちづくり委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市道西123号線の認定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第84号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian84.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第84号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市道西123号線の認定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第84号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian84.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第84号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第85号', 'bill', '訴えの提起について', 'approved', '令和7年9月5日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian85.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '訴えの提起について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第85号
- 区分：市長提出議案
- 審議の状況：令和7年9月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian85.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第85号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '訴えの提起について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第85号
- 区分：市長提出議案
- 審議の状況：令和7年9月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian85.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第85号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第86号', 'bill', '訴えの提起について', 'approved', '令和7年9月5日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian86.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '訴えの提起について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第86号
- 区分：市長提出議案
- 審議の状況：令和7年9月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian86.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第86号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '訴えの提起について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第86号
- 区分：市長提出議案
- 審議の状況：令和7年9月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian86.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第86号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第87号', 'bill', '訴えの提起について', 'approved', '令和7年9月5日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian87.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '訴えの提起について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第87号
- 区分：市長提出議案
- 審議の状況：令和7年9月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian87.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第87号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '訴えの提起について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第87号
- 区分：市長提出議案
- 審議の状況：令和7年9月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian87.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第87号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第88号', 'bill', '立川市選挙運動費用公費負担条例の一部を改正する条例', 'approved', '令和7年9月5日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian88.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市選挙運動費用公費負担条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第88号
- 区分：市長提出議案
- 審議の状況：令和7年9月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian88.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第88号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市選挙運動費用公費負担条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第88号
- 区分：市長提出議案
- 審議の状況：令和7年9月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian88.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第88号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第89号', 'bill', '立川市学校給食運営審議会条例の一部を改正する条例', 'approved', '令和7年9月5日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian89.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市学校給食運営審議会条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第89号
- 区分：市長提出議案
- 審議の状況：令和7年9月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian89.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第89号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市学校給食運営審議会条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第89号
- 区分：市長提出議案
- 審議の状況：令和7年9月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian89.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第89号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第90号', 'bill', '立川市子ども未来センター条例の一部を改正する条例', 'approved', '令和7年9月5日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian90.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市子ども未来センター条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第90号
- 区分：市長提出議案
- 審議の状況：令和7年9月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian90.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第90号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市子ども未来センター条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第90号
- 区分：市長提出議案
- 審議の状況：令和7年9月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian90.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第90号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第91号', 'bill', '立川市コミュニティスペース条例', 'approved', '令和7年9月29日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian91.pdf', (SELECT id FROM committees WHERE name = '総務委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市コミュニティスペース条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第91号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian91.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第91号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市コミュニティスペース条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第91号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian91.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第91号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第92号', 'bill', '立川市環境基本条例の一部を改正する条例', 'approved', '令和7年9月5日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian92.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市環境基本条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第92号
- 区分：市長提出議案
- 審議の状況：令和7年9月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian92.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第92号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市環境基本条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第92号
- 区分：市長提出議案
- 審議の状況：令和7年9月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian92.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第92号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第93号', 'bill', '立川市乳児等通園支援事業の設備及び運営に関する基準を定める条例', 'approved', '令和7年9月29日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian93.pdf', (SELECT id FROM committees WHERE name = '厚生委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市乳児等通園支援事業の設備及び運営に関する基準を定める条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第93号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian93.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第93号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市乳児等通園支援事業の設備及び運営に関する基準を定める条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第93号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian93.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第93号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第94号', 'bill', '立川市公契約条例', 'approved', '令和7年9月29日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian94.pdf', (SELECT id FROM committees WHERE name = '総務委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市公契約条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第94号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian94.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第94号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市公契約条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第94号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian94.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第94号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第95号', 'bill', '立川市行政手続における特定の個人を識別するための番号の利用に関する条例の一部を改正する条例', 'approved', '令和7年9月5日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian95.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市行政手続における特定の個人を識別するための番号の利用に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第95号
- 区分：市長提出議案
- 審議の状況：令和7年9月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian95.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第95号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市行政手続における特定の個人を識別するための番号の利用に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第95号
- 区分：市長提出議案
- 審議の状況：令和7年9月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian95.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第95号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第96号', 'bill', '立川市職員育児休業等条例の一部を改正する条例', 'approved', '令和7年9月5日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian96.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市職員育児休業等条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第96号
- 区分：市長提出議案
- 審議の状況：令和7年9月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian96.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第96号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市職員育児休業等条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第96号
- 区分：市長提出議案
- 審議の状況：令和7年9月5日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian96.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第96号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第97号', 'bill', '令和7年度立川市一般会計補正予算（第7号）', 'approved', '令和7年9月29日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian97.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和7年度立川市一般会計補正予算（第7号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第97号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian97.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第97号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和7年度立川市一般会計補正予算（第7号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第97号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian97.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第97号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第98号', 'bill', '令和7年度立川市特別会計競輪事業補正予算（第2号）', 'approved', '令和7年9月29日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian98.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和7年度立川市特別会計競輪事業補正予算（第2号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第98号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian98.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第98号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和7年度立川市特別会計競輪事業補正予算（第2号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第98号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian98.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第98号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第99号', 'bill', '（仮称）立川市砂川学習館・地域コミュニティ機能複合施設建替え工事（建築・解体）請負変更契約', 'approved', '令和7年9月29日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian99.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '（仮称）立川市砂川学習館・地域コミュニティ機能複合施設建替え工事（建築・解体）請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第99号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian99.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第99号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '（仮称）立川市砂川学習館・地域コミュニティ機能複合施設建替え工事（建築・解体）請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第99号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian99.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第99号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第100号', 'bill', '（仮称）立川市砂川学習館・地域コミュニティ機能複合施設建替え工事（電気設備）請負変更契約', 'approved', '令和7年9月29日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian100.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '（仮称）立川市砂川学習館・地域コミュニティ機能複合施設建替え工事（電気設備）請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第100号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian100.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第100号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '（仮称）立川市砂川学習館・地域コミュニティ機能複合施設建替え工事（電気設備）請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第100号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian100.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第100号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第101号', 'bill', '立川競輪場施設改修工事(第2期)(建築・電気設備・機械設備)請負変更契約', 'approved', '令和7年9月29日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian101.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川競輪場施設改修工事(第2期)(建築・電気設備・機械設備)請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第101号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian101.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第101号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川競輪場施設改修工事(第2期)(建築・電気設備・機械設備)請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第101号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian101.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第101号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第102号', 'bill', '立川市地域学習館条例の一部を改正する条例', 'approved', '令和7年9月29日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian102.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市地域学習館条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第102号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian102.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第102号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市地域学習館条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第102号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian102.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第102号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第103号', 'bill', '立川市練成館条例 の一部を改正する条例', 'approved', '令和7年9月29日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian103.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市練成館条例 の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第103号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian103.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第103号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市練成館条例 の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第103号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian103.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第103号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第104号', 'bill', '立川市運動場条例の一部を改正する条例', 'approved', '令和7年9月29日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian104.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市運動場条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第104号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian104.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第104号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市運動場条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第104号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian104.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第104号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第105号', 'bill', '立川市事務手数料条例の一部を改正する条例', 'approved', '令和7年9月29日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian105.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市事務手数料条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第105号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian105.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第105号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市事務手数料条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第105号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian105.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第105号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第106号', 'bill', '立川市ひとり親家庭等医療費助成条例の一部を改正する条例', 'approved', '令和7年9月29日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian106.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市ひとり親家庭等医療費助成条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第106号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian106.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第106号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市ひとり親家庭等医療費助成条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第106号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian106.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第106号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第107号', 'bill', '立川市乳幼児医療費助成条例の一部を改正する条例', 'approved', '令和7年9月29日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian107.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市乳幼児医療費助成条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第107号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian107.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第107号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市乳幼児医療費助成条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第107号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian107.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第107号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第108号', 'bill', '立川市義務教育就学児医療費助成条例の一部を改正する条例', 'approved', '令和7年9月29日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian108.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市義務教育就学児医療費助成条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第108号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian108.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第108号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市義務教育就学児医療費助成条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第108号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian108.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第108号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第109号', 'bill', '立川市高校生等医療費助成条例の一部を改正する条例', 'approved', '令和7年9月29日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian109.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市高校生等医療費助成条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第109号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian109.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第109号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市高校生等医療費助成条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第109号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/025/302/r7-gian109.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第109号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第110号', 'bill', '立川市監査委員の選任について', 'approved', '令和7年9月29日、同意', NULL, NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-3-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市監査委員の選任について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第110号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第110号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市監査委員の選任について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第3回定例会
- 番号：議案第110号
- 区分：市長提出議案
- 審議の状況：令和7年9月29日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1024617/1025302.html' FROM bills WHERE bill_number = '令和7年議案第110号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;

COMMIT;
