$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent (Split-Path -Parent (Split-Path -Parent $PSScriptRoot))
$skillName = "codex-lightweight-scripts"
$targetRoot = Join-Path (Join-Path $HOME ".codex\skills") $skillName

if (Test-Path -LiteralPath $targetRoot) {
    Remove-Item -LiteralPath $targetRoot -Recurse -Force
}

New-Item -ItemType Directory -Path $targetRoot | Out-Null
Copy-Item -LiteralPath (Join-Path $repoRoot "SKILL.md") -Destination $targetRoot
Copy-Item -LiteralPath (Join-Path $repoRoot "agents") -Destination $targetRoot -Recurse
Copy-Item -LiteralPath (Join-Path $repoRoot "scripts") -Destination $targetRoot -Recurse
Remove-Item -LiteralPath (Join-Path $targetRoot "scripts\install-skill\powershell\run.ps1") -Force
Remove-Item -LiteralPath (Join-Path $targetRoot "scripts\install-skill\bash\run.sh") -Force

Write-Output "Installed $skillName to $targetRoot"
