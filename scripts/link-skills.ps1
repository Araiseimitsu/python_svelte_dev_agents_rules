# .agents/skills/<name> を正本とし、Claude Code 用に .claude/skills/<name> のジャンクションを作る。
# Claude Code は .agents/ を読まず、Git は Windows のジャンクションを保存できないため、clone・コピー後とスキル追加時に実行する。
# 管理者権限・開発者モードは不要。既存の実ディレクトリは上書きしない。
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$source = Join-Path $root '.agents/skills'
$target = Join-Path $root '.claude/skills'
New-Item -ItemType Directory -Force $target | Out-Null

foreach ($skill in Get-ChildItem -Directory $source) {
    $link = Join-Path $target $skill.Name
    if (Test-Path $link) {
        $item = Get-Item $link -Force
        if ($item.LinkType -eq 'Junction' -and $item.Target -contains $skill.FullName) { continue }
        Write-Warning "スキップ: $link は既に存在し、$($skill.FullName) へのジャンクションではない"
        continue
    }
    New-Item -ItemType Junction -Path $link -Target $skill.FullName | Out-Null
    Write-Host "作成: .claude/skills/$($skill.Name)"
}

# 正本から消えたスキルのジャンクションを片付ける（ジャンクション以外は触らない）
foreach ($item in Get-ChildItem -Force $target) {
    if ($item.LinkType -eq 'Junction' -and -not (Test-Path (Join-Path $source $item.Name))) {
        $item.Delete()
        Write-Host "削除: .claude/skills/$($item.Name)"
    }
}
