# Usage: .\install.ps1 -Target C:\path\to\project
#        .\install.ps1 -Global
param([string]$Target, [switch]$Global)
$ErrorActionPreference = 'Stop'
$Src = $PSScriptRoot

function Copy-Folder($from, $to) {
    New-Item -ItemType Directory -Force $to | Out-Null
    Copy-Item -Recurse -Force (Join-Path $from '*') $to
}

if ($Global) {
    $Dest = Join-Path $HOME '.claude'
    foreach ($d in 'skills', 'agents', 'commands') { Copy-Folder (Join-Path $Src $d) (Join-Path $Dest $d) }
    Write-Output "Installed globally into $Dest"
    return
}

if (-not $Target -or -not (Test-Path $Target -PathType Container)) { throw 'Pass -Target <existing project dir> or -Global' }

Copy-Folder (Join-Path $Src 'skills')   (Join-Path $Target '.claude\skills')
Copy-Folder (Join-Path $Src 'agents')   (Join-Path $Target '.claude\agents')
Copy-Folder (Join-Path $Src 'commands') (Join-Path $Target '.claude\commands')
Copy-Folder (Join-Path $Src 'commands') (Join-Path $Target '.cursor\commands')
New-Item -ItemType Directory -Force (Join-Path $Target '.claude\hooks') | Out-Null
Copy-Item -Force (Join-Path $Src 'hooks\guard.sh') (Join-Path $Target '.claude\hooks\guard.sh')

foreach ($f in 'AGENTS.md', 'CLAUDE.md') {
    $p = Join-Path $Target $f
    if (Test-Path $p) { Write-Output "Kept existing $f" }
    else { Copy-Item (Join-Path $Src "templates\$f") $p; Write-Output "Created $f" }
}

$settings = Join-Path $Target '.claude\settings.json'
if (Test-Path $settings) {
    Write-Output "NOTE: merge hooks\settings.example.json into $settings to enable guard.sh"
} else {
    Copy-Item (Join-Path $Src 'hooks\settings.example.json') $settings
    Write-Output 'Created .claude\settings.json with the guard hook'
}
Write-Output 'Done. Now fill in AGENTS.md for this project.'
