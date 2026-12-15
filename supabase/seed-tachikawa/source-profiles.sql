-- 出典の台帳（立川市議会の資料のクセ）。手で記載（AI要約ではなく確認結果）
-- 確認: 2026-12-12（市議会サイト配下を直接たどって確認）
-- 何度流しても同じ結果になる
BEGIN;

INSERT INTO source_profiles (doc_kind, source_name, url, format, notes, sort_order, checked_at) VALUES
('votes', '市議会だより 8面「各議案等に対する賛否」', 'https://www.city.tachikawa.lg.jp/shigikai/shigikaidayori/1007861/index.html', 'pdf（文字データあり。表の列が崩れるため原本の画像で確認する）',
 '賛否が分かれたものだけ議員ごとの欄（会派の結合セル）で載る。全員一致は件名と結果のみ。件名は一部省略され、議案番号はない。会派の並びと略称は号ごとに変わる。議長は表決に加わらない（※）。会派名の欄が空白の議員（会派を構成しない議員）にも記号がある。改選直後の第344号のように賛否欄がない号がある。閉会から1〜2か月遅れて発行。平成18年分から', 10, '2026-12-12'),
('vote_results', '定例会ごとの「議案一覧」', 'https://www.city.tachikawa.lg.jp/shigikai/gian/1007177.html', 'html',
 '議案番号・議案名・付託委員会・議決年月日と結果（可決・承認・同意など）が載る。賛否はない。公式の「議決結果」「審議結果」「賛否一覧」に当たるページは無い（2026-12-12、市議会サイト配下を直接たどって確認）', 20, '2026-12-12'),
('bills', '議案書', 'https://www.city.tachikawa.lg.jp/shigikai/gian/1007177.html', 'pdf（令和7年は画像、令和8年は文字データあり）',
 'PDFのファイル名は不規則（例: r7-gian88.pdf と r8gian70-2.pdf）。差し替えはファイル名に -2 が付く。URLは組み立てず議案一覧のリンクから取る', 30, '2026-12-12'),
('sessions', '定例会の日程', 'https://www.city.tachikawa.lg.jp/shigikai/index.html', 'html', NULL, 40, '2026-12-12'),
('members', '50音順議員名簿・会派・党派', 'https://www.city.tachikawa.lg.jp/shigikai/shokai/1007182.html', 'html',
 '会派の構成は「会派・党派」のページ（https://www.city.tachikawa.lg.jp/shigikai/shokai/1021861.html）', 50, '2026-12-12'),
('minutes', '会議録検索システム', 'https://ssp.kaigiroku.net/tenant/tachikawa/pg/index.html', 'html',
 '公開は2か月以上遅れる。委員会の採決は起立採決で、誰が起立したかは残らない（委員会の賛否は result_only）', 60, '2026-12-12')
ON CONFLICT (doc_kind) DO UPDATE SET
  source_name = EXCLUDED.source_name, url = EXCLUDED.url, format = EXCLUDED.format,
  notes = EXCLUDED.notes, sort_order = EXCLUDED.sort_order, checked_at = EXCLUDED.checked_at, updated_at = now();

COMMIT;
