# Vercel公開手順（高頻度更新向け）

## 重要な注意

この保管庫には他のノートが大量に存在します。  
**必ず Vercel の Root Directory を `twf-web` に設定**してください。  
保管庫ルートを公開すると、意図しないファイルが外部公開される可能性があります。

## 初回セットアップ

1. `twf-web` フォルダで `sync-note.ps1` を実行して `note.md` を作成
2. Vercelでプロジェクト作成
3. Root Directory を `twf-web` に設定
4. Build Command は空欄、Output Directory も空欄（静的配信）
5. デプロイ

## 更新フロー（2026-07-07改訂：twf-web 単体フォルダ運用）

このフォルダは `C:\Users\PC_User\twf-web` に単体で置かれている（保管庫の外・.git無し）。

1. 元ノート `C:\Users\PC_User\かろーんの保管庫\The Walten Files 考察ノート.md` を更新
2. `push.ps1` を実行（note.md同期 → コミット → GitHubへプッシュまで一括。note.mdを変えたくないときは `-NoSync`、メッセージ指定は `-Message "説明"`）
3. Vercel自動再デプロイ完了を待つ

※ `publish.ps1` はVercel CLIで直接デプロイする旧手段。GitHub mainが正本のため、通常は `push.ps1` を使う。

## 補足

- サイト本文は `note.md` を読み込みます
- 目次・検索・年表UIは `index.html`, `app.js`, `styles.css` で管理します
