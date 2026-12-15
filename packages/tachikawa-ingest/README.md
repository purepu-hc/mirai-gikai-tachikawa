# @mirai-gikai/tachikawa-ingest

立川市議会の公開ページ（会期ごとの「議案一覧」）を読み取り、Supabase に投入するための SQL を生成します。
**AI は使いません**（HTML の表をそのまま読み取るだけなので、API 費用はかかりません）。

## 何をするか

1. 議案一覧ページの表（caption に「議案一覧」を含む表）から、番号・議案名・議案書PDF・付託委員会・議決結果を読み取る
2. 付託委員会と議決結果から審議状況を判定する
   - 可決・承認・同意・認定・採択 → `approved`／否決・不採択など → `rejected`
   - 議決前で委員会に付託 → `in_committee`／付託省略 → `plenary_session`／どちらも空欄 → `submitted`
3. 会期・委員会・会派（`src/masters.ts`）と議案をまとめた SQL を `supabase/seed-tachikawa/<会期>.sql` に書き出す

生成される SQL は何度流しても同じ結果になります。

- 議案は議案番号（例: `令和8年議案第95号`）で上書き更新するので、議決結果が出たら再生成して流し直せば反映される
- 解説（`bill_contents`）は、無い場合だけ「解説準備中」の仮コンテンツを入れる。書いた解説は上書きしない

## 使い方

```bash
# 公式ページから取得して SQL を生成（ネットに出られる環境で）
pnpm --filter @mirai-gikai/tachikawa-ingest build-sql -- --session r8-3-teireikai

# 保存した HTML から生成（テスト用・オフライン）
pnpm --filter @mirai-gikai/tachikawa-ingest build-sql -- --session r8-3-teireikai --html src/__fixtures__/r8-3-bill-list.html
```

生成した SQL は、Supabase のダッシュボード → **SQL Editor** に貼り付けて実行します（API キーをどこにも渡さずに済みます）。

## 会期を追加するとき

`src/masters.ts` の `SESSIONS` に会期を追加します（名称・スラッグ・会期の日付・議案番号に付ける年・議案一覧ページのURL）。
委員会・会派の構成が変わったときも、出典ページを確認して `masters.ts` を更新してください。
過去の会期の議案一覧に、いまは無い委員会（名称変更前の委員会や廃止した特別委員会）が付託先として出てくるときは、その会期の `pastCommittees` に書きます（`is_active = false` で登録され、委員会の一覧には出ません）。

## テスト

```bash
pnpm --filter @mirai-gikai/tachikawa-ingest test
```

`src/__fixtures__/` に保存した実際のページの HTML を使ってテストしています。

## 原典PDFの差し替え監視

`supabase/seed-tachikawa/` の `.sql`・`.json` に書かれた市のPDFを週1回取得し、前回と比べます（`.github/workflows/source_pdf_watch.yml`、毎週月曜 7:17）。

- 中身が変わった（差し替え）・取得できなくなったPDFがあれば、GitHub に Issue を自動で作ります
- 前回の取得結果は Actions のアーティファクト（`source-pdf-manifest`、90日保存）に残します。初回は基準を保存するだけで、Issue は作りません
- 手動実行：GitHub の Actions タブ →「Source PDF Watch」→「Run workflow」
- 手元での実行：`pnpm --filter @mirai-gikai/tachikawa-ingest watch-sources -- --out-dir tmp/watch [--prev 前回のmanifest.json]`
