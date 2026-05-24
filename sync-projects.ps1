$ErrorActionPreference = 'Stop'

$root = 'C:\Users\86187\Documents\Codex'
$sync = Join-Path $root 'my-codex-project-sync'

if (-not (Test-Path $sync)) {
    New-Item -ItemType Directory -Path $sync | Out-Null
}

$paths = @(
    @{ Source = (Join-Path $root 'custom-GuJumpgate-98faka'); Target = (Join-Path $sync 'custom-GuJumpgate-98faka') },
    @{ Source = (Join-Path $root 'custom-codex-oauth-automation-extension'); Target = (Join-Path $sync 'custom-codex-oauth-automation-extension') }
)

foreach ($item in $paths) {
    if (Test-Path $item.Target) {
        Remove-Item -LiteralPath $item.Target -Recurse -Force
    }
    Copy-Item -LiteralPath $item.Source -Destination $item.Target -Recurse -Force
    $nestedGit = Join-Path $item.Target '.git'
    if (Test-Path $nestedGit) {
        Remove-Item -LiteralPath $nestedGit -Recurse -Force
    }
}

if (-not (Test-Path (Join-Path $sync '.git'))) {
    git -C $sync init
}

git -C $sync branch -M main
$hasOrigin = git -C $sync remote 2>$null | Select-String '^origin$' -Quiet
if ($hasOrigin) {
    git -C $sync remote remove origin
}
git -C $sync remote add origin git@github.com:578149939hzq-cpu/my-codex-project-sync.git
