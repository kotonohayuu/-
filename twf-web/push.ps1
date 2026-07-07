param(
  [string]$Message = "Update twf-web",
  [switch]$NoSync
)
$ErrorActionPreference = "Stop"

# twf-web 単体フォルダから GitHub（kotonohayuu/-）の main へ公開するスクリプト。
# 保管庫の .git（個人ノートの履歴を含む）には触れず、公開用の浅いクローンを使う。
# 使い方:
#   .\push.ps1                          … note.md 同期 → 差分があればコミット＆プッシュ
#   .\push.ps1 -NoSync                  … note.md を同期せず現状のままプッシュ
#   .\push.ps1 -Message "説明"          … コミットメッセージを指定

# 1) note.md を元ノートから同期
if (-not $NoSync) {
  & (Join-Path $PSScriptRoot "sync-note.ps1")
}

# 2) 公開用クローンを準備（初回のみ clone、以後は fetch で最新化）
$repoCache = Join-Path $env:USERPROFILE ".twf-publish-repo"
$remote = "https://github.com/kotonohayuu/-.git"
if (-not (Test-Path (Join-Path $repoCache ".git"))) {
  git clone --depth 1 $remote $repoCache
  if ($LASTEXITCODE -ne 0) { throw "git clone failed" }
}
git -C $repoCache fetch --depth 1 origin main
if ($LASTEXITCODE -ne 0) { throw "git fetch failed" }
git -C $repoCache checkout -B main origin/main 2>$null | Out-Null
git -C $repoCache clean -fd | Out-Null

# 3) このフォルダの内容をクローン内の twf-web/ へミラー（削除も反映）
robocopy $PSScriptRoot (Join-Path $repoCache "twf-web") /MIR /XD .git /NFL /NDL /NJH /NJS | Out-Null
if ($LASTEXITCODE -ge 8) { throw "robocopy failed: exit $LASTEXITCODE" }

# 4) 差分があればコミットしてプッシュ
git -C $repoCache add -A
$pending = git -C $repoCache status --porcelain
if (-not $pending) {
  Write-Host "変更なし。GitHub は既に最新です。"
  exit 0
}
git -C $repoCache commit -m $Message
if ($LASTEXITCODE -ne 0) { throw "git commit failed" }
git -C $repoCache push origin main
if ($LASTEXITCODE -ne 0) { throw "git push failed" }
Write-Host "プッシュ完了。Vercel の自動再デプロイを待ってください。"
