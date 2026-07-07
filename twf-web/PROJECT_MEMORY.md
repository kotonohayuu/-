# プロジェクトメモリ — The Walten Files 考察サイト（TWF）

> Cursor 等の AI エージェント向け。**このフォルダ（`twf-web/`）で作業するときだけ**読む。

---

## プロジェクト概要

**目的:** Obsidian の考察ノートを、検索・目次・年表付きの静的 Web サイトとして公開する。

**本番 URL（canonical）:** `https://twf-web.vercel.app/`

**正本:** GitHub `main` ブランチ（詳細は `.cursor/rules/github-main-source-of-truth.mdc`）

---

## リポジトリ構成

| レイヤ | パス | 備考 |
|--------|------|------|
| 作業フォルダ | `C:\Users\PC_User\twf-web`（単体・.git無し） | 2026-07-07 に保管庫から独立 |
| 公開用クローン | `%USERPROFILE%\.twf-publish-repo` | `push.ps1` が自動管理（初回cloneのみ） |
| リモート | `kotonohayuu/-`（main が正本） | Vercel Root Directory は **`twf-web`** 必須 |
| 元ノート | `C:\Users\PC_User\かろーんの保管庫\The Walten Files 考察ノート.md` | `sync-note.ps1` の同期元 |

**重要:** リモートリポジトリのルートには過去の構成の名残がある。公開対象は `twf-web/` のみで、Vercel の Root Directory 設定を変えないこと。保管庫本体（個人ノート・git履歴）はプッシュ経路に含まれない。

**シルバー事件とは完全分離。** シルバー事件は `kotonohayuu/silver-jiken-analysis`（`ゲーム/シルバー事件/`）。2026-06-18 に誤って TWF リポジトリへ載った件は revert 済み。

---

## ファイル構成（正本）

| ファイル | 役割 |
|---------|------|
| `The Walten Files 考察ノート.md`（`かろーんの保管庫\` 直下） | **考察本文の編集正本** |
| `twf-web/note.md` | サイト配信用（`sync-note.ps1` で同期） |
| `twf-web/index.html` | ページ骨格・ヒーロー・目次枠 |
| `twf-web/app.js` | Markdown パース、目次生成、検索 |
| `twf-web/styles.css` | スタイル |
| `twf-web/bon.png` | ヒーロー画像 |
| `twf-web/vercel.json` | `cleanUrls: true` |
| `twf-web/sync-note.ps1` | 保管庫直下の `The Walten Files*.md`（BunnyFarm 除く）→ `note.md` |
| `twf-web/push.ps1` | **標準の公開手段**。note.md同期 → 公開用クローンへミラー → commit/push |
| `twf-web/publish.ps1` | `sync-note.ps1` → `vercel --prod`（CLI直接デプロイ・旧手段） |
| `twf-web/DEPLOY.md` | デプロイ手順（人間向け） |
| `twf-web/PROJECT_MEMORY.md` | **AI 作業メモ**（このファイル） |

**別ノート:** `The Walten Files 3 - BunnyFarm 整理ノート.md` は sync 対象外。

---

## 更新フロー

1. `かろーんの保管庫\The Walten Files 考察ノート.md` を編集
2. `push.ps1` を実行（同期→commit→push まで一括。**ユーザー明示指示時のみ**。同期不要なら `-NoSync`）
3. Vercel 自動再デプロイを待つ（または `publish.ps1` でCLI直接デプロイ）

**Framework:** 静的サイト（Build Command 空欄、Output Directory 空欄）

---

## サイト仕様（要約）

- クライアント側で `note.md` を fetch → 簡易 Markdown → HTML 変換
- 目次（`#` / `##`）、キーワード検索、年表 UI
- `note.md` 欠落時は `app.js` 内 FALLBACK_NOTE を表示

---

## 本番反映の確認手順

不一致時は `.cursor/skills/github-main-vercel-sync/SKILL.md` に従う。要約:

1. GitHub `main` のコミット・対象ファイル
2. ローカルが `origin/main` と一致しているか
3. Vercel Production の Source Commit
4. 本番 URL で `app.js` / `note.md` 等の配信実体を取得して照合

**分類:** `local behind` / `deployment stale` / `alias mismatch` / `cache artifact`

---

## 作業ルール（ユーザー偏好）

- git commit / push は **ユーザー明示指示時のみ**
- ユーザーへの返答は **敬語（タメ口禁止）**
- `main` 未反映の変更は未確定扱い
- シルバー事件ファイルを TWF リポジトリに載せない

---

## 既知の履歴

- **2026-04-18:** Manus でサイト作り（画像追加等）。のち Manus 解約（コスパ）
- **2026-06-18:** シルバー事件レポートが誤って TWF リポジトリに push → revert。ルート `.gitignore` で `ゲーム/` 除外を追加
- **2026-07-07:** twf-web を保管庫から独立させ `C:\Users\PC_User\twf-web` へ。`push.ps1` 新設（公開用クローン方式）。sync-note.ps1 の同期元を保管庫直下の明示パスに変更

---

## 次にやりうること

- [ ] （未記載 — 作業発生時に追記）

---

*最終更新: 2026-07-07（単体フォルダ化・push.ps1 導入）*
