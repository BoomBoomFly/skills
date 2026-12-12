param(
  [ValidateSet('agents', 'gemini', 'claude', 'all', 'none')]
  [string]$Target = 'all',
  [string]$BotHome = ''
)

$ErrorActionPreference = 'Stop'
$repoRoot = Split-Path -Parent $PSScriptRoot
$skillsRoot = Join-Path $repoRoot 'skills'

if (-not (Test-Path -LiteralPath $skillsRoot)) {
  throw "Skills directory not found: $skillsRoot"
}

$skillDirs = Get-ChildItem -LiteralPath $skillsRoot -Directory | Where-Object {
  Test-Path -LiteralPath (Join-Path $_.FullName 'SKILL.md')
}

if ($skillDirs.Count -eq 0) {
  Write-Host "No skills with SKILL.md found under $skillsRoot yet."
  exit 0
}

$destRoots = New-Object System.Collections.Generic.List[string]
if ($Target -in @('agents', 'all')) { $destRoots.Add((Join-Path $env:USERPROFILE '.agents\skills')) }
if ($Target -in @('gemini', 'all')) { $destRoots.Add((Join-Path $env:USERPROFILE '.gemini\skills')) }
if ($Target -in @('claude', 'all')) { $destRoots.Add((Join-Path $env:USERPROFILE '.claude\skills')) }
if ($BotHome -ne '') { $destRoots.Add((Join-Path $BotHome 'skills')) }

foreach ($destRoot in $destRoots) {
  if (-not (Test-Path -LiteralPath $destRoot)) {
    New-Item -ItemType Directory -Path $destRoot -Force | Out-Null
  }
  foreach ($skill in $skillDirs) {
    $linkPath = Join-Path $destRoot $skill.Name
    if (Test-Path -LiteralPath $linkPath) {
      $item = Get-Item -LiteralPath $linkPath -Force
      if ($item.LinkType) {
        Remove-Item -LiteralPath $linkPath -Force
      } else {
        Write-Warning "Skip existing non-link directory: $linkPath"
        continue
      }
    }
    New-Item -ItemType Junction -Path $linkPath -Target $skill.FullName | Out-Null
    Write-Host "Linked $($skill.Name) -> $linkPath"
  }
}
