-- 生成元: packages/tachikawa-ingest（AI不使用）
-- 出典: https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html
-- 対象: 令和7年第1回定例会（議案 54 件、請願・陳情 0 件）
BEGIN;

-- 会期
INSERT INTO council_sessions (name, slug, start_date, end_date, council_url, is_active)
VALUES ('令和7年第1回定例会', 'r7-1-teireikai', '2025-02-18', '2025-03-24', 'https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html', false)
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
INSERT INTO committees (name, description, sort_order, is_active)
SELECT '第5次基本構想審査特別委員会', '特別委員会（令和7年第1回定例会）', 103, false
WHERE NOT EXISTS (SELECT 1 FROM committees WHERE name = '第5次基本構想審査特別委員会');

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
VALUES ('令和7年委員会提出議案第1号', 'bill', '婚姻の平等に向けて現行民法の改正を求める意見書', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/iinkaigian1.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '婚姻の平等に向けて現行民法の改正を求める意見書', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：委員会提出議案第1号
- 区分：委員会提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/iinkaigian1.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年委員会提出議案第1号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '婚姻の平等に向けて現行民法の改正を求める意見書', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：委員会提出議案第1号
- 区分：委員会提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/iinkaigian1.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年委員会提出議案第1号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年委員会提出議案第2号', 'bill', '立川市議会会議規則の一部を改正する規則', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/iinkaigian2.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市議会会議規則の一部を改正する規則', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：委員会提出議案第2号
- 区分：委員会提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/iinkaigian2.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年委員会提出議案第2号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市議会会議規則の一部を改正する規則', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：委員会提出議案第2号
- 区分：委員会提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/iinkaigian2.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年委員会提出議案第2号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年委員会提出議案第3号', 'bill', '立川市議会委員会条例の一部を改正する条例', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/iinkaigian3.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市議会委員会条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：委員会提出議案第3号
- 区分：委員会提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/iinkaigian3.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年委員会提出議案第3号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市議会委員会条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：委員会提出議案第3号
- 区分：委員会提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/iinkaigian3.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年委員会提出議案第3号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年委員会提出議案第4号', 'bill', '立川市議会の個人情報の保護に関する条例の一部を改正する条例', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/iinkaigian4.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市議会の個人情報の保護に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：委員会提出議案第4号
- 区分：委員会提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/iinkaigian4.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年委員会提出議案第4号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市議会の個人情報の保護に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：委員会提出議案第4号
- 区分：委員会提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/iinkaigian4.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年委員会提出議案第4号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議員提出議案第1号', 'bill', '追悼決議', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/giingian1.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '追悼決議', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議員提出議案第1号
- 区分：議員提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/giingian1.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議員提出議案第1号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '追悼決議', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議員提出議案第1号
- 区分：議員提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/giingian1.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議員提出議案第1号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議員提出議案第2号', 'bill', '大型物流施設及びデータセンター建設に伴う法整備を求める意見書', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/giingian2.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '大型物流施設及びデータセンター建設に伴う法整備を求める意見書', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議員提出議案第2号
- 区分：議員提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/giingian2.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議員提出議案第2号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '大型物流施設及びデータセンター建設に伴う法整備を求める意見書', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議員提出議案第2号
- 区分：議員提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/giingian2.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議員提出議案第2号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議員提出議案第3号', 'bill', '地域公共交通への財政支援強化等を求める意見書', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/giingian3.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '地域公共交通への財政支援強化等を求める意見書', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議員提出議案第3号
- 区分：議員提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/giingian3.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議員提出議案第3号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '地域公共交通への財政支援強化等を求める意見書', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議員提出議案第3号
- 区分：議員提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/giingian3.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議員提出議案第3号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第1号', 'bill', '令和7年度立川市一般会計予算', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian1-6.pdf', (SELECT id FROM committees WHERE name = '予算特別委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和7年度立川市一般会計予算', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第1号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian1-6.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第1号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和7年度立川市一般会計予算', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第1号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian1-6.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第1号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第2号', 'bill', '令和7年度立川市特別会計競輪事業予算', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian1-6.pdf', (SELECT id FROM committees WHERE name = '予算特別委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和7年度立川市特別会計競輪事業予算', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第2号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian1-6.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第2号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和7年度立川市特別会計競輪事業予算', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第2号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian1-6.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第2号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第3号', 'bill', '令和7年度立川市特別会計国民健康保険事業予算', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian1-6.pdf', (SELECT id FROM committees WHERE name = '予算特別委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和7年度立川市特別会計国民健康保険事業予算', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第3号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian1-6.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第3号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和7年度立川市特別会計国民健康保険事業予算', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第3号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian1-6.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第3号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第4号', 'bill', '令和7年度立川市特別会計駐車場事業予算', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian1-6.pdf', (SELECT id FROM committees WHERE name = '予算特別委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和7年度立川市特別会計駐車場事業予算', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第4号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian1-6.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第4号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和7年度立川市特別会計駐車場事業予算', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第4号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian1-6.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第4号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第5号', 'bill', '令和7年度立川市特別会計介護保険事業予算', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian1-6.pdf', (SELECT id FROM committees WHERE name = '予算特別委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和7年度立川市特別会計介護保険事業予算', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第5号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian1-6.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第5号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和7年度立川市特別会計介護保険事業予算', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第5号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian1-6.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第5号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第6号', 'bill', '令和7年度立川市特別会計後期高齢者医療事業予算', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian1-6.pdf', (SELECT id FROM committees WHERE name = '予算特別委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和7年度立川市特別会計後期高齢者医療事業予算', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第6号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian1-6.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第6号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和7年度立川市特別会計後期高齢者医療事業予算', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第6号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian1-6.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第6号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第7号', 'bill', '令和7年度立川市下水道事業会計予算', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian7.pdf', (SELECT id FROM committees WHERE name = '予算特別委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和7年度立川市下水道事業会計予算', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第7号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian7.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第7号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和7年度立川市下水道事業会計予算', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第7号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian7.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第7号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第8号', 'bill', '令和6年度立川市一般会計補正予算（第9号）', 'approved', '令和7年2月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian8.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和6年度立川市一般会計補正予算（第9号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第8号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian8.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第8号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和6年度立川市一般会計補正予算（第9号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第8号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian8.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第8号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第9号', 'bill', '立川市道1級1号線電線共同溝整備工事請負変更契約', 'approved', '令和7年2月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian9.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市道1級1号線電線共同溝整備工事請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第9号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian9.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第9号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市道1級1号線電線共同溝整備工事請負変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第9号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian9.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第9号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第10号', 'bill', '立川市第5次基本構想について', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian10.pdf', (SELECT id FROM committees WHERE name = '第5次基本構想審査特別委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市第5次基本構想について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第10号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian10.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第10号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市第5次基本構想について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第10号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian10.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第10号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第11号', 'bill', '立川市生涯学習推進審議会条例の一部を改正する条例', 'approved', '令和7年2月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian11.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市生涯学習推進審議会条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第11号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian11.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第11号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市生涯学習推進審議会条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第11号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian11.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第11号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第12号', 'bill', '立川市立学校の学校給食費に関する条例の一部を改正する条例', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian12.pdf', (SELECT id FROM committees WHERE name = '予算特別委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市立学校の学校給食費に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第12号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian12.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第12号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市立学校の学校給食費に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第12号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian12.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第12号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第13号', 'bill', '立川市公園条例の一部を改正する条例', 'approved', '令和7年2月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian13.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市公園条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第13号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian13.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第13号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市公園条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第13号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian13.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第13号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第14号', 'bill', '立川市公園における移動等円滑化の基準に関する条例の一部を改正する条例', 'approved', '令和7年2月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian14.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市公園における移動等円滑化の基準に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第14号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian14.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第14号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市公園における移動等円滑化の基準に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第14号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian14.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第14号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第15号', 'bill', '立川市道路占用料等条例の一部を改正する条例', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian15.pdf', (SELECT id FROM committees WHERE name = '予算特別委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市道路占用料等条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第15号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian15.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第15号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市道路占用料等条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第15号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian15.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第15号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第16号', 'bill', '立川市国民健康保険条例の一部を改正する条例', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian16.pdf', (SELECT id FROM committees WHERE name = '予算特別委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市国民健康保険条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第16号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian16.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第16号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市国民健康保険条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第16号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian16.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第16号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第17号', 'bill', '立川市家庭的保育事業等の設備及び運営に関する基準を定める条例の一部を改正する条例', 'approved', '令和7年2月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian17.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市家庭的保育事業等の設備及び運営に関する基準を定める条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第17号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian17.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第17号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市家庭的保育事業等の設備及び運営に関する基準を定める条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第17号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian17.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第17号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第18号', 'bill', '立川市学童保育所条例の一部を改正する条例', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian18.pdf', (SELECT id FROM committees WHERE name = '予算特別委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市学童保育所条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第18号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian18.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第18号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市学童保育所条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第18号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian18.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第18号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第19号', 'bill', '立川市特定空家等の適正管理に関する条例の一部を改正する条例', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian19.pdf', (SELECT id FROM committees WHERE name = '予算特別委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市特定空家等の適正管理に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第19号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian19.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第19号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市特定空家等の適正管理に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第19号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian19.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第19号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第20号', 'bill', '立川市公共施設整備基金条例の一部を改正する条例', 'approved', '令和7年2月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian20.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市公共施設整備基金条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第20号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian20.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第20号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市公共施設整備基金条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第20号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian20.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第20号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第21号', 'bill', '立川市職員の勤務時間、休日、休暇等に関する条例の一部を改正する条例', 'approved', '令和7年2月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian21.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市職員の勤務時間、休日、休暇等に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第21号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian21.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第21号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市職員の勤務時間、休日、休暇等に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第21号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian21.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第21号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第22号', 'bill', '立川市職員育児休業等条例の一部を改正する条例', 'approved', '令和7年2月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian22.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市職員育児休業等条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第22号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian22.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第22号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市職員育児休業等条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第22号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian22.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第22号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第23号', 'bill', '立川市非常勤職員給与等支給条例の一部を改正する条例', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian23.pdf', (SELECT id FROM committees WHERE name = '予算特別委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市非常勤職員給与等支給条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第23号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian23.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第23号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市非常勤職員給与等支給条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第23号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian23.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第23号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第24号', 'bill', '立川市常勤特別職職員給与等支給条例の一部を改正する条例', 'approved', '令和7年2月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian24.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市常勤特別職職員給与等支給条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第24号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian24.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第24号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市常勤特別職職員給与等支給条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第24号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian24.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第24号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第25号', 'bill', '立川市一般職の職員の旅費に関する条例の一部を改正する条例', 'approved', '令和7年2月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian25.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市一般職の職員の旅費に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第25号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian25.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第25号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市一般職の職員の旅費に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第25号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian25.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第25号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第26号', 'bill', '立川市一般職の職員の給与に関する条例の一部を改正する条例', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian26.pdf', (SELECT id FROM committees WHERE name = '予算特別委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市一般職の職員の給与に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第26号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian26.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第26号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市一般職の職員の給与に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第26号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian26.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第26号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第27号', 'bill', '立川市行政手続における特定の個人を識別するための番号の利用に関する条例の一部を改正する条例', 'approved', '令和7年2月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian27.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市行政手続における特定の個人を識別するための番号の利用に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第27号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian27.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第27号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市行政手続における特定の個人を識別するための番号の利用に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第27号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian27.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第27号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第28号', 'bill', '立川市情報通信技術を活用した行政の推進に関する条例の一部を改正する条例', 'approved', '令和7年2月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian28.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市情報通信技術を活用した行政の推進に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第28号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian28.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第28号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市情報通信技術を活用した行政の推進に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第28号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian28.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第28号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第29号', 'bill', '立川市市税賦課徴収条例の一部を改正する条例', 'approved', '令和7年2月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian29.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市市税賦課徴収条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第29号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian29.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第29号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市市税賦課徴収条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第29号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian29.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第29号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第30号', 'bill', '立川市都市計画税条例の一部を改正する条例', 'approved', '令和7年2月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian30.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市都市計画税条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第30号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian30.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第30号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市都市計画税条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第30号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian30.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第30号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第31号', 'bill', '立川市指定地域密着型サービスの事業の人員、設備及び運営に関する基準を定める条例の一部を改正する条例', 'approved', '令和7年2月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian31.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市指定地域密着型サービスの事業の人員、設備及び運営に関する基準を定める条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第31号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian31.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第31号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市指定地域密着型サービスの事業の人員、設備及び運営に関する基準を定める条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第31号
- 区分：市長提出議案
- 審議の状況：令和7年2月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian31.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第31号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第32号', 'bill', '令和6年度立川市一般会計補正予算（第10号）', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian32.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和6年度立川市一般会計補正予算（第10号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第32号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian32.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第32号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和6年度立川市一般会計補正予算（第10号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第32号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian32.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第32号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第33号', 'bill', '令和6年度立川市特別会計競輪事業補正予算（第5号）', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian33.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和6年度立川市特別会計競輪事業補正予算（第5号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第33号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian33.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第33号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和6年度立川市特別会計競輪事業補正予算（第5号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第33号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian33.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第33号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第34号', 'bill', '令和6年度立川市特別会計国民健康保険事業補正予算（第1号）', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian34.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和6年度立川市特別会計国民健康保険事業補正予算（第1号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第34号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian34.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第34号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和6年度立川市特別会計国民健康保険事業補正予算（第1号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第34号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian34.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第34号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第35号', 'bill', '令和6年度立川市特別会計駐車場事業補正予算（第3号）', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian35.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和6年度立川市特別会計駐車場事業補正予算（第3号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第35号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian35.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第35号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和6年度立川市特別会計駐車場事業補正予算（第3号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第35号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian35.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第35号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第36号', 'bill', '令和6年度立川市特別会計後期高齢者医療事業補正予算(第2号)', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian36.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和6年度立川市特別会計後期高齢者医療事業補正予算(第2号)', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第36号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian36.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第36号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和6年度立川市特別会計後期高齢者医療事業補正予算(第2号)', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第36号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian36.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第36号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第37号', 'bill', '令和6年度立川市下水道事業会計補正予算（第4号）', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian37.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和6年度立川市下水道事業会計補正予算（第4号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第37号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian37.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第37号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和6年度立川市下水道事業会計補正予算（第4号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第37号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian37.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第37号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第38号', 'bill', '立川市事務手数料条例の一部を改正する条例', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian38.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市事務手数料条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第38号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian38.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第38号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市事務手数料条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第38号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian38.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第38号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第39号', 'bill', '立川市家庭的保育事業等の設備及び運営に関する基準を定める条例の一部を改正する条例', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian39.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市家庭的保育事業等の設備及び運営に関する基準を定める条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第39号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian39.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第39号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市家庭的保育事業等の設備及び運営に関する基準を定める条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第39号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian39.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第39号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第40号', 'bill', '立川市特定教育・保育施設及び特定地域型保育事業の運営に関する基準を定める条例の一部を改正する条例', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian40.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市特定教育・保育施設及び特定地域型保育事業の運営に関する基準を定める条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第40号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian40.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第40号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市特定教育・保育施設及び特定地域型保育事業の運営に関する基準を定める条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第40号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian40.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第40号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第41号', 'bill', '立川市監査委員条例の一部を改正する条例', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian41.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市監査委員条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第41号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian41.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第41号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市監査委員条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第41号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian41.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第41号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第42号', 'bill', '立川市特別職報酬等審議会条例の一部を改正する条例', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian42.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市特別職報酬等審議会条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第42号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian42.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第42号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市特別職報酬等審議会条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第42号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian42.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第42号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第43号', 'bill', '令和7年度立川市一般会計補正予算（第1号）', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian43.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和7年度立川市一般会計補正予算（第1号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第43号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian43.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第43号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和7年度立川市一般会計補正予算（第1号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第43号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian43.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第43号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第44号', 'bill', '令和7年度立川市一般会計補正予算（第2号）', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian44.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和7年度立川市一般会計補正予算（第2号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第44号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian44.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第44号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和7年度立川市一般会計補正予算（第2号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第44号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian44.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第44号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第45号', 'bill', '立川市議会議員の報酬及び費用弁償等に関する条例の一部を改正する条例', 'approved', '令和7年3月24日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian45.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市議会議員の報酬及び費用弁償等に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第45号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian45.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第45号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市議会議員の報酬及び費用弁償等に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第45号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/023/565/r7gian45.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第45号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第46号', 'bill', '立川市教育委員会教育長の任命について', 'approved', '令和7年3月24日、同意', NULL, NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市教育委員会教育長の任命について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第46号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第46号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市教育委員会教育長の任命について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第46号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第46号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和7年議案第47号', 'bill', '立川市固定資産評価員の選任について', 'approved', '令和7年3月24日、同意', NULL, NULL, (SELECT id FROM council_sessions WHERE slug = 'r7-1-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市固定資産評価員の選任について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第47号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第47号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市固定資産評価員の選任について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和7年第1回定例会
- 番号：議案第47号
- 区分：市長提出議案
- 審議の状況：令和7年3月24日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1023558/1023559/1023565.html' FROM bills WHERE bill_number = '令和7年議案第47号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;

COMMIT;
