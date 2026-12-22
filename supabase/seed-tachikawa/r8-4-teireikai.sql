-- 生成元: packages/tachikawa-ingest（AI不使用）
-- 出典: https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html
-- 対象: 令和8年第4回定例会（議案 45 件、請願・陳情 0 件）
BEGIN;

-- 会期
INSERT INTO council_sessions (name, slug, start_date, end_date, council_url, is_active)
VALUES ('令和8年第4回定例会', 'r8-4-teireikai', '2026-11-30', '2026-12-18', 'https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html', false)
ON CONFLICT (slug) DO UPDATE SET name = EXCLUDED.name, start_date = EXCLUDED.start_date, end_date = EXCLUDED.end_date, council_url = EXCLUDED.council_url;
SELECT set_active_council_session((SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'));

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
VALUES ('令和8年委員会提出議案第3号', 'bill', 'ゲノム編集食品の表示の義務化を求める意見書', 'approved', '令和8年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-iinkaigian3.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', 'ゲノム編集食品の表示の義務化を求める意見書', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：委員会提出議案第3号
- 区分：委員会提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-iinkaigian3.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年委員会提出議案第3号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', 'ゲノム編集食品の表示の義務化を求める意見書', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：委員会提出議案第3号
- 区分：委員会提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-iinkaigian3.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年委員会提出議案第3号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年委員会提出議案第4号', 'bill', '立川市議会の個人情報の保護に関する条例の一部を改正する条例', 'approved', '令和8年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/iinkaigian4.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市議会の個人情報の保護に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：委員会提出議案第4号
- 区分：委員会提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/iinkaigian4.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年委員会提出議案第4号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市議会の個人情報の保護に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：委員会提出議案第4号
- 区分：委員会提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/iinkaigian4.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年委員会提出議案第4号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第117号', 'bill', '令和8年度立川市一般会計補正予算(第5号)', 'approved', '令和8年11月30日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian117.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和8年度立川市一般会計補正予算(第5号)', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第117号
- 区分：市長提出議案
- 審議の状況：令和8年11月30日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian117.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第117号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和8年度立川市一般会計補正予算(第5号)', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第117号
- 区分：市長提出議案
- 審議の状況：令和8年11月30日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian117.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第117号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第118号', 'bill', '令和8年度立川市下水道事業会計補正予算(第2号)', 'approved', '令和8年11月30日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian118.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和8年度立川市下水道事業会計補正予算(第2号)', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第118号
- 区分：市長提出議案
- 審議の状況：令和8年11月30日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian118.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第118号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和8年度立川市下水道事業会計補正予算(第2号)', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第118号
- 区分：市長提出議案
- 審議の状況：令和8年11月30日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian118.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第118号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第119号', 'bill', '立川市滝ノ上会館指定管理者の指定について', 'approved', '令和8年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf', (SELECT id FROM committees WHERE name = '文教委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市滝ノ上会館指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第119号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第119号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市滝ノ上会館指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第119号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第119号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第120号', 'bill', '立川市こんぴら橋会館指定管理者の指定について', 'approved', '令和8年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf', (SELECT id FROM committees WHERE name = '文教委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市こんぴら橋会館指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第120号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第120号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市こんぴら橋会館指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第120号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第120号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第121号', 'bill', '立川市高松会館指定管理者の指定について', 'approved', '令和8年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf', (SELECT id FROM committees WHERE name = '文教委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市高松会館指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第121号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第121号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市高松会館指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第121号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第121号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第122号', 'bill', '立川市若葉会館指定管理者の指定について', 'approved', '令和8年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf', (SELECT id FROM committees WHERE name = '文教委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市若葉会館指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第122号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第122号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市若葉会館指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第122号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第122号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第123号', 'bill', '立川市こぶし会館指定管理者の指定について', 'approved', '令和8年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf', (SELECT id FROM committees WHERE name = '文教委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市こぶし会館指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第123号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第123号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市こぶし会館指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第123号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第123号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第124号', 'bill', '立川市羽衣中央会館指定管理者の指定について', 'approved', '令和8年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf', (SELECT id FROM committees WHERE name = '文教委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市羽衣中央会館指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第124号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第124号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市羽衣中央会館指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第124号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第124号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第125号', 'bill', '立川市天王橋会館指定管理者の指定について', 'approved', '令和8年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf', (SELECT id FROM committees WHERE name = '文教委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市天王橋会館指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第125号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第125号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市天王橋会館指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第125号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第125号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第126号', 'bill', '立川市柴崎会館指定管理者の指定について', 'approved', '令和8年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf', (SELECT id FROM committees WHERE name = '文教委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市柴崎会館指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第126号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第126号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市柴崎会館指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第126号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第126号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第127号', 'bill', '立川市さかえ会館指定管理者の指定について', 'approved', '令和8年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf', (SELECT id FROM committees WHERE name = '文教委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市さかえ会館指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第127号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第127号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市さかえ会館指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第127号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第127号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第128号', 'bill', '立川市西砂会館指定管理者の指定について', 'approved', '令和8年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf', (SELECT id FROM committees WHERE name = '文教委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市西砂会館指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第128号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第128号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市西砂会館指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第128号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第128号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第129号', 'bill', '立川市上砂会館指定管理者の指定について', 'approved', '令和8年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf', (SELECT id FROM committees WHERE name = '文教委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市上砂会館指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第129号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第129号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市上砂会館指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第129号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian119.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第129号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第130号', 'bill', '立川市総合福祉センター指定管理者の指定について', 'approved', '令和8年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian130.pdf', (SELECT id FROM committees WHERE name = '厚生委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市総合福祉センター指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第130号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian130.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第130号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市総合福祉センター指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第130号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian130.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第130号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第131号', 'bill', '立川市斎場指定管理者の指定について', 'approved', '令和8年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian131.pdf', (SELECT id FROM committees WHERE name = '厚生委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市斎場指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第131号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian131.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第131号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市斎場指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第131号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian131.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第131号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第132号', 'bill', '立川市柏地域福祉サービスセンター指定管理者の指定について', 'approved', '令和8年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian132-134.pdf', (SELECT id FROM committees WHERE name = '厚生委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市柏地域福祉サービスセンター指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第132号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian132-134.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第132号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市柏地域福祉サービスセンター指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第132号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian132-134.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第132号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第133号', 'bill', '立川市羽衣地域福祉サービスセンター指定管理者の指定について', 'approved', '令和8年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian132-134.pdf', (SELECT id FROM committees WHERE name = '厚生委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市羽衣地域福祉サービスセンター指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第133号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian132-134.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第133号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市羽衣地域福祉サービスセンター指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第133号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian132-134.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第133号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第134号', 'bill', '立川市上砂地域福祉サービスセンター指定管理者の指定について', 'approved', '令和8年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian132-134.pdf', (SELECT id FROM committees WHERE name = '厚生委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市上砂地域福祉サービスセンター指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第134号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian132-134.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第134号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市上砂地域福祉サービスセンター指定管理者の指定について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第134号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian132-134.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第134号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第135号', 'bill', '権利の放棄について', 'approved', '令和8年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian135.pdf', (SELECT id FROM committees WHERE name = '総務委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '権利の放棄について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第135号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian135.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第135号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '権利の放棄について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第135号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian135.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第135号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第136号', 'bill', '立川市一般職の任期付職員の採用及び給与の特例に関する条例', 'approved', '令和8年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian136.pdf', (SELECT id FROM committees WHERE name = '総務委員会' LIMIT 1), (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市一般職の任期付職員の採用及び給与の特例に関する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第136号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian136.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第136号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市一般職の任期付職員の採用及び給与の特例に関する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第136号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian136.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第136号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第137号', 'bill', '立川市都市計画税条例の一部を改正する条例', 'approved', '令和8年12月7日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian137.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市都市計画税条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第137号
- 区分：市長提出議案
- 審議の状況：令和8年12月7日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian137.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第137号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市都市計画税条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第137号
- 区分：市長提出議案
- 審議の状況：令和8年12月7日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian137.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第137号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第138号', 'bill', '立川市下水道条例の一部を改正する条例', 'approved', '令和8年12月7日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian138.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市下水道条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第138号
- 区分：市長提出議案
- 審議の状況：令和8年12月7日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian138.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第138号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市下水道条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第138号
- 区分：市長提出議案
- 審議の状況：令和8年12月7日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian138.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第138号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第139号', 'bill', '立川市家庭的保育事業等の設備及び運営に関する基準を定める条例の一部を改正する条例', 'approved', '令和8年12月7日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian139.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市家庭的保育事業等の設備及び運営に関する基準を定める条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第139号
- 区分：市長提出議案
- 審議の状況：令和8年12月7日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian139.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第139号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市家庭的保育事業等の設備及び運営に関する基準を定める条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第139号
- 区分：市長提出議案
- 審議の状況：令和8年12月7日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian139.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第139号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第140号', 'bill', '立川市乳児等通園支援事業の設備及び運営に関する基準を定める条例の一部を改正する条例', 'approved', '令和8年12月7日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian140.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市乳児等通園支援事業の設備及び運営に関する基準を定める条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第140号
- 区分：市長提出議案
- 審議の状況：令和8年12月7日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian140.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第140号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市乳児等通園支援事業の設備及び運営に関する基準を定める条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第140号
- 区分：市長提出議案
- 審議の状況：令和8年12月7日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian140.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第140号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第141号', 'bill', '立川市学童保育所条例の一部を改正する条例', 'approved', '令和8年12月7日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian141.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市学童保育所条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第141号
- 区分：市長提出議案
- 審議の状況：令和8年12月7日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian141.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第141号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市学童保育所条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第141号
- 区分：市長提出議案
- 審議の状況：令和8年12月7日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian141.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第141号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第142号', 'bill', '立川市放課後児童健全育成事業の設備及び運営に関する基準を定める条例の一部を改正する条例', 'approved', '令和8年12月7日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian142.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市放課後児童健全育成事業の設備及び運営に関する基準を定める条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第142号
- 区分：市長提出議案
- 審議の状況：令和8年12月7日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian142.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第142号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市放課後児童健全育成事業の設備及び運営に関する基準を定める条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第142号
- 区分：市長提出議案
- 審議の状況：令和8年12月7日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian142.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第142号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第143号', 'bill', '立川市議会議員の報酬及び費用弁償等に関する条例の一部を改正する条例', 'approved', '令和8年11月30日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian143.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市議会議員の報酬及び費用弁償等に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第143号
- 区分：市長提出議案
- 審議の状況：令和8年11月30日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian143.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第143号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市議会議員の報酬及び費用弁償等に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第143号
- 区分：市長提出議案
- 審議の状況：令和8年11月30日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian143.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第143号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第144号', 'bill', '立川市常勤特別職職員給与等支給条例の一部を改正する条例', 'approved', '令和8年11月30日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian144.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市常勤特別職職員給与等支給条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第144号
- 区分：市長提出議案
- 審議の状況：令和8年11月30日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian144.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第144号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市常勤特別職職員給与等支給条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第144号
- 区分：市長提出議案
- 審議の状況：令和8年11月30日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian144.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第144号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第145号', 'bill', '立川市一般職の職員の給与に関する条例の一部を改正する条例', 'approved', '令和8年11月30日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian145.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市一般職の職員の給与に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第145号
- 区分：市長提出議案
- 審議の状況：令和8年11月30日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian145.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第145号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市一般職の職員の給与に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第145号
- 区分：市長提出議案
- 審議の状況：令和8年11月30日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian145.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第145号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第146号', 'bill', '立川市会計年度任用職員の報酬等に関する条例の一部を改正する条例', 'approved', '令和8年11月30日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian146.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市会計年度任用職員の報酬等に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第146号
- 区分：市長提出議案
- 審議の状況：令和8年11月30日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian146.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第146号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市会計年度任用職員の報酬等に関する条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第146号
- 区分：市長提出議案
- 審議の状況：令和8年11月30日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian146.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第146号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第147号', 'bill', '立川市一般職職員特殊勤務手当支給条例の一部を改正する条例', 'approved', '令和8年12月7日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian147.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市一般職職員特殊勤務手当支給条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第147号
- 区分：市長提出議案
- 審議の状況：令和8年12月7日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian147.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第147号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市一般職職員特殊勤務手当支給条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第147号
- 区分：市長提出議案
- 審議の状況：令和8年12月7日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian147.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第147号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第148号', 'bill', '令和8年度立川市一般会計補正予算（第6号）', 'approved', '令和8年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-giann148.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和8年度立川市一般会計補正予算（第6号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第148号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-giann148.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第148号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和8年度立川市一般会計補正予算（第6号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第148号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-giann148.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第148号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第149号', 'bill', '令和8年度立川市特別会計競輪事業補正予算（第2号）', 'approved', '令和8年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian149.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和8年度立川市特別会計競輪事業補正予算（第2号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第149号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian149.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第149号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和8年度立川市特別会計競輪事業補正予算（第2号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第149号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian149.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第149号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第150号', 'bill', '令和8年度立川市特別会計駐車場事業補正予算（第1号）', 'approved', '令和8年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian150.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和8年度立川市特別会計駐車場事業補正予算（第1号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第150号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian150.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第150号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和8年度立川市特別会計駐車場事業補正予算（第1号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第150号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian150.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第150号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第151号', 'bill', '令和8年度立川市特別会計介護保険事業補正予算（第2号）', 'approved', '令和8年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian151.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '令和8年度立川市特別会計介護保険事業補正予算（第2号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第151号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian151.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第151号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '令和8年度立川市特別会計介護保険事業補正予算（第2号）', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第151号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian151.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第151号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第152号', 'bill', '立川市新学校給食共同調理場（仮称）整備運営事業変更契約', 'approved', '令和8年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian152.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市新学校給食共同調理場（仮称）整備運営事業変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第152号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian152.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第152号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市新学校給食共同調理場（仮称）整備運営事業変更契約', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第152号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian152.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第152号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第153号', 'bill', '立川市非常勤職員給与等支給条例の一部を改正する条例', 'approved', '令和8年12月18日、可決', 'https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian153.pdf', NULL, (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市非常勤職員給与等支給条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第153号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian153.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第153号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市非常勤職員給与等支給条例の一部を改正する条例', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第153号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、可決
- 議案書（PDF）：https://www.city.tachikawa.lg.jp/_res/projects/default_project/_page_/001/028/762/r8-gian153.pdf
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第153号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第154号', 'bill', '立川市教育委員会委員の任命について', 'approved', '令和8年12月18日、同意', NULL, NULL, (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '立川市教育委員会委員の任命について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第154号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第154号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '立川市教育委員会委員の任命について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第154号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第154号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第155号', 'bill', '人権擁護委員候補者の推薦について', 'approved', '令和8年12月18日、同意', NULL, NULL, (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '人権擁護委員候補者の推薦について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第155号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第155号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '人権擁護委員候補者の推薦について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第155号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第155号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第156号', 'bill', '人権擁護委員候補者の推薦について', 'approved', '令和8年12月18日、同意', NULL, NULL, (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '人権擁護委員候補者の推薦について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第156号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第156号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '人権擁護委員候補者の推薦について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第156号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第156号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第157号', 'bill', '人権擁護委員候補者の推薦について', 'approved', '令和8年12月18日、同意', NULL, NULL, (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '人権擁護委員候補者の推薦について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第157号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第157号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '人権擁護委員候補者の推薦について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第157号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第157号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第158号', 'bill', '人権擁護委員候補者の推薦について', 'approved', '令和8年12月18日、同意', NULL, NULL, (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '人権擁護委員候補者の推薦について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第158号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第158号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '人権擁護委員候補者の推薦について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第158号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第158号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bills (bill_number, bill_type, name, status, status_note, pdf_url, committee_id, council_session_id, publish_status)
VALUES ('令和8年議案第159号', 'bill', '人権擁護委員候補者の推薦について', 'approved', '令和8年12月18日、同意', NULL, NULL, (SELECT id FROM council_sessions WHERE slug = 'r8-4-teireikai'), 'published')
ON CONFLICT (bill_number) WHERE bill_number != '' DO UPDATE SET bill_type = EXCLUDED.bill_type, name = EXCLUDED.name, status = EXCLUDED.status, status_note = EXCLUDED.status_note, pdf_url = EXCLUDED.pdf_url, committee_id = EXCLUDED.committee_id, council_session_id = EXCLUDED.council_session_id;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'normal', '人権擁護委員候補者の推薦について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第159号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第159号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;
INSERT INTO bill_contents (bill_id, difficulty_level, title, summary, content)
SELECT id, 'hard', '人権擁護委員候補者の推薦について', 'やさしい解説は準備中です。', '## この議案について

やさしい解説は準備中です。まずは公式の情報をご覧ください。

- 会期：令和8年第4回定例会
- 番号：議案第159号
- 区分：市長提出議案
- 審議の状況：令和8年12月18日、同意
- 出典：https://www.city.tachikawa.lg.jp/shigikai/katsudo/1007184/1026374/1026378/1028762.html' FROM bills WHERE bill_number = '令和8年議案第159号'
ON CONFLICT (bill_id, difficulty_level) DO NOTHING;

COMMIT;
