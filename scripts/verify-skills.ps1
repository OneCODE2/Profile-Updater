Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$required = @(
  ".\WORKFLOW.md",
  ".\instruction.md",
  ".\execution.md",
  ".\.cursor\rules\karpathy-guidelines.mdc",
  ".\.agents\skills\karpathy-guidelines\SKILL.md",
  ".\.agents\skills\ponytail\SKILL.md",
  ".\.agents\skills\ponytail-review\SKILL.md",
  ".\.agents\skills\ponytail-audit\SKILL.md",
  ".\.agents\skills\ponytail-debt\SKILL.md",
  ".\.agents\skills\ponytail-gain\SKILL.md",
  ".\.agents\skills\ponytail-help\SKILL.md",
  ".\gsd-core",
  ".\gsd-core\README.md",
  ".\gsd-core\skills\gsd-onboard\SKILL.md",
  ".\gsd-core\skills\gsd-help\SKILL.md"
)

$missing = @()
foreach ($path in $required) {
  if (-not (Test-Path $path)) {
    $missing += $path
  }
}

if ($missing.Count -gt 0) {
  Write-Host "Missing required setup files:" -ForegroundColor Red
  $missing | ForEach-Object { Write-Host " - $_" -ForegroundColor Red }
  exit 1
}

# Basic readability check: ensure key skill files are not empty.
$keyFiles = @(
  ".\.agents\skills\karpathy-guidelines\SKILL.md",
  ".\.agents\skills\ponytail\SKILL.md",
  ".\gsd-core\skills\gsd-onboard\SKILL.md"
)
foreach ($file in $keyFiles) {
  $content = Get-Content -Raw $file
  if ([string]::IsNullOrWhiteSpace($content)) {
    Write-Host "File exists but is empty: $file" -ForegroundColor Red
    exit 1
  }
}

$gsdCommit = git -C .\gsd-core rev-parse --short HEAD
Write-Host "Skill setup verified." -ForegroundColor Green
Write-Host "gsd-core revision: $gsdCommit"
