# DSH / X6 Harness: install every skill under skills\ into %USERPROFILE%\.agents\skills
# 1) Removes the 8 separately installed skills from the earlier pack, if present (exact names only).
# 2) Copies each skills\<name> directory that contains SKILL.md (replacing an older copy).
#
# From a clone:
#   powershell -ExecutionPolicy Bypass -File .\scripts\install-windows.ps1
#   powershell -ExecutionPolicy Bypass -File .\scripts\install-windows.ps1 -Target D:\skills
# One-liner (downloads the main branch zip; no param() block, so irm | iex works):
#   irm https://raw.githubusercontent.com/saigonyangan-dev/skills/main/scripts/install-windows.ps1 | iex
$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"
try { [Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12 } catch {}

$ZipUrl = "https://github.com/saigonyangan-dev/skills/archive/refs/heads/main.zip"
$OldSkills = @(
  "product-design", "frontend-design", "ui-ux-pro-max", "ui-design", "ui-animation",
  "web-interface-guidelines", "typography-audit", "ui-verification"
)

function Show-Usage {
  Write-Host @"
Usage: install-windows.ps1 [-Target DIR]

Install every skill in skills\<name>\ (each directory that contains SKILL.md)
into %USERPROFILE%\.agents\skills, which DeepSeek Harness (DSH) and X6 Harness scan.

Before copying, removes these previously separate skill folders if they exist
under %USERPROFILE%\.agents\skills (exact names only; other folders are left alone):
  product-design, frontend-design, ui-ux-pro-max, ui-design, ui-animation,
  web-interface-guidelines, typography-audit, ui-verification

  -Target DIR   Install skills into DIR instead of %USERPROFILE%\.agents\skills.
                The eight old folders are still removed from %USERPROFILE%\.agents\skills.
  -Help         Show this help.

From a git clone:
  powershell -ExecutionPolicy Bypass -File .\scripts\install-windows.ps1
One-liner:
  irm https://raw.githubusercontent.com/saigonyangan-dev/skills/main/scripts/install-windows.ps1 | iex
"@
}

# No param() block: `irm ... | iex` cannot bind a param block. Read -Target / -Help from $args.
$Target = $null
for ($i = 0; $i -lt $args.Count; $i++) {
  $arg = [string]$args[$i]
  if ($arg -eq "-Help" -or $arg -eq "-?" -or $arg -eq "--help" -or $arg -eq "-h") {
    Show-Usage
    return
  }
  if ($arg -eq "-Target" -or $arg -eq "--target") {
    if (($i + 1) -ge $args.Count -or -not $args[$i + 1]) {
      throw "install-windows.ps1: -Target needs a directory"
    }
    $Target = [string]$args[$i + 1]
    $i++
    continue
  }
  throw "install-windows.ps1: unknown argument: $arg"
}

if (-not $env:USERPROFILE) {
  throw "install-windows.ps1: USERPROFILE is not set"
}

$LegacyRoot = Join-Path $env:USERPROFILE ".agents\skills"
if (-not $Target) { $Target = $LegacyRoot }

# Captured at script scope. $PSScriptRoot is empty inside functions on Windows PowerShell 5.1,
# and empty when this file is executed with `irm ... | iex`.
$script:InstallerDir = $PSScriptRoot
if (-not $script:InstallerDir -and $PSCommandPath) {
  $script:InstallerDir = Split-Path -Parent $PSCommandPath
}

function Test-SkillDir([string]$Dir) {
  return (Test-Path -LiteralPath (Join-Path $Dir "SKILL.md") -PathType Leaf)
}

function Get-LocalRepoRoot {
  $dir = $script:InstallerDir
  if (-not $dir) { return $null }
  if (Test-Path -LiteralPath (Join-Path $dir "skills") -PathType Container) { return $dir }
  $parent = Split-Path -Parent $dir
  if ($parent -and (Test-Path -LiteralPath (Join-Path $parent "skills") -PathType Container)) { return $parent }
  return $null
}

function Get-DownloadedRepoRoot {
  $work = Join-Path ([System.IO.Path]::GetTempPath()) ("skills-install-" + [guid]::NewGuid().ToString("n"))
  New-Item -ItemType Directory -Force -Path $work | Out-Null
  $script:DownloadWork = $work
  $zip = Join-Path $work "repo.zip"
  $extract = Join-Path $work "extract"
  New-Item -ItemType Directory -Force -Path $extract | Out-Null
  Write-Host "Downloading $ZipUrl"
  Invoke-WebRequest -Uri $ZipUrl -OutFile $zip -UseBasicParsing
  Expand-Archive -LiteralPath $zip -DestinationPath $extract -Force
  $top = Get-ChildItem -LiteralPath $extract -Directory | Select-Object -First 1
  if (-not $top) { throw "install-windows.ps1: downloaded archive is empty" }
  $skills = Join-Path $top.FullName "skills"
  if (-not (Test-Path -LiteralPath $skills -PathType Container)) {
    throw "install-windows.ps1: downloaded archive has no skills\ directory"
  }
  return $top.FullName
}

function Remove-OldSkills {
  if (-not (Test-Path -LiteralPath $LegacyRoot -PathType Container)) { return }
  foreach ($name in $OldSkills) {
    $p = Join-Path $LegacyRoot $name
    if (Test-Path -LiteralPath $p -PathType Container) {
      Remove-Item -LiteralPath $p -Recurse -Force
      Write-Host "Removed old separate skill: $p"
    }
  }
}

function Install-FromRepo([string]$RepoRoot) {
  $skillsDir = Join-Path $RepoRoot "skills"
  if (-not (Test-Path -LiteralPath $skillsDir -PathType Container)) {
    throw "install-windows.ps1: skills\ not found in $RepoRoot"
  }
  $skills = @(Get-ChildItem -LiteralPath $skillsDir -Directory | Where-Object { Test-SkillDir $_.FullName })
  if ($skills.Count -eq 0) {
    throw "install-windows.ps1: no skills with SKILL.md under $skillsDir"
  }
  Remove-OldSkills
  New-Item -ItemType Directory -Force -Path $Target | Out-Null
  foreach ($skill in $skills) {
    $dest = Join-Path $Target $skill.Name
    if (Test-Path -LiteralPath $dest) {
      Remove-Item -LiteralPath $dest -Recurse -Force
      Write-Host "Replacing $dest"
    }
    Copy-Item -Recurse -LiteralPath $skill.FullName -Destination $dest
    Write-Host "Installed $($skill.Name) -> $dest"
  }
  Write-Host "Done. Open a new DSH / X6 Harness conversation and type /ui-design-workflow"
}

$script:DownloadWork = $null
try {
  $repoRoot = Get-LocalRepoRoot
  if (-not $repoRoot) { $repoRoot = Get-DownloadedRepoRoot }
  Install-FromRepo $repoRoot
} finally {
  if ($script:DownloadWork -and (Test-Path -LiteralPath $script:DownloadWork)) {
    Remove-Item -LiteralPath $script:DownloadWork -Recurse -Force -ErrorAction SilentlyContinue
  }
}
