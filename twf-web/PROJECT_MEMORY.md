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
| Git ルート | Vault ルート（`かろーんの保管庫（ノート）/`） | リモート: `kotonohayuu/-` |
| 公開対象 | `twf-web/` のみ | Vercel Root Directory も **`twf-web`** 必須 |
| 除外 | `ゲーム/`、`.obsidian/`、`.cursor/` | ルート `.gitignore` で管理 |

**重要:** Vault ルートを Vercel に公開しないこと。意図しないノートが外部公開される。

**シルバー事件とは完全分離。** シルバー事件は `kotonohayuu/silver-jiken-analysis`（`ゲーム/シルバー事件/`）。2026-06-18 に誤って TWF リポジトリへ載った件は revert 済み。

---

## ファイル構成（正本）

| ファイル | 役割 |
|---------|------|
| `The Walten Files 考察ノート.md`（Vault ルート） | **考察本文の編集正本** |
| `twf-web/note.md` | サイト配信用（`sync-note.ps1` で同期） |
| `twf-web/index.html` | ページ骨格・ヒーロー・目次枠 |
| `twf-web/app.js` | Markdown パース、目次生成、検索 |
| `twf-web/styles.css` | スタイル |
| `twf-web/bon.png` | ヒーロー画像 |
| `twf-web/vercel.json` | `cleanUrls: true` |
| `twf-web/sync-note.ps1` | 親フォルダの `The Walten Files*.md`（BunnyFarm 除く）→ `note.md` |
| `twf-web/publish.ps1` | `sync-note.ps1` → `vercel --prod` |
| `twf-web/DEPLOY.md` | デプロイ手順（人間向け） |
| `twf-web/PROJECT_MEMORY.md` | **AI 作業メモ**（このファイル） |

**別ノート:** `The Walten Files 3 - BunnyFarm 整理ノート.md` は sync 対象外。

---

## 更新フロー

1. `The Walten Files 考察ノート.md` を編集
2. `twf-web/sync-note.ps1` を実行（`note.md` 更新）
3. `twf-web/` 配下を commit / push（**ユーザー明示指示時**）
4. Vercel 自動再デプロイ、または `publish.ps1` で本番直接デプロイ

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

---

## 次にやりうること

- [ ] （未記載 — 作業発生時に追記）

---

*最終更新: 2026-06-18（プロジェクトフォルダ内へ移動）*
