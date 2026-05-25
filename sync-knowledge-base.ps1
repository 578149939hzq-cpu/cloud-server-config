param(
    [Parameter(Mandatory = $true)]
    [string]$Message,

    [switch]$Push,
    [switch]$WhatIf
)

$ErrorActionPreference = 'Stop'

$repoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $repoRoot

$targets = @(
    'README.md',
    'README-feishu-codex.md',
    'CHANGELOG.md',
    'TODO.md',
    'docs',
    'site',
    '.github',
    'sync-knowledge-base.ps1'
)

Write-Host "Repository: $repoRoot"
Write-Host 'Targets:'
$targets | ForEach-Object { Write-Host "  - $_" }

if ($WhatIf) {
    Write-Host 'WhatIf mode enabled. No git commands will modify history.'
    git status --short -- README.md README-feishu-codex.md CHANGELOG.md TODO.md docs site .github sync-knowledge-base.ps1
    return
}

git add -- @targets
$staged = git diff --cached --name-only

if (-not $staged) {
    Write-Host 'No staged knowledge-base changes found.'
    return
}

git commit -m $Message

if ($Push) {
    $branch = git branch --show-current
    git push origin $branch
}
