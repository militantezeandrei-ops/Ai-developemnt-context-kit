<#
.SYNOPSIS
  Apply the AI Development Context Kit to a new or existing project (Antigravity-ready).

.DESCRIPTION
  Works both as a remote one-liner from GitHub (PowerShell or wrapped from CMD)
  and directly from a local clone. Supports single or comma-separated profiles
  (core, frontend, mobile, backend, fullstack).

.EXAMPLE
  # Works in BOTH Command Prompt (CMD) and PowerShell:
  powershell -NoProfile -ExecutionPolicy Bypass -Command "irm https://raw.githubusercontent.com/militantezeandrei-ops/Ai-developemnt-context-kit/main/scripts/apply.ps1 | iex"

.EXAMPLE
  # With profile (single or comma-separated, e.g. mobile or backend,mobile):
  powershell -NoProfile -ExecutionPolicy Bypass -Command "& ([scriptblock]::Create((irm https://raw.githubusercontent.com/militantezeandrei-ops/Ai-developemnt-context-kit/main/scripts/apply.ps1))) -Profile mobile"

.EXAMPLE
  # Local clone usage:
  .\scripts\apply.ps1 -Target "C:\path\to\project" -Profile "backend,mobile" -IncludeClaude
#>
[CmdletBinding()]
param(
    [string]$Profile = $(if ($env:AI_KIT_PROFILE) { $env:AI_KIT_PROFILE } else { 'core' }),

    [string]$Target = $(if ($env:AI_KIT_TARGET) { $env:AI_KIT_TARGET } else { (Get-Location).Path }),

    [string]$Ref = $(if ($env:AI_KIT_REF) { $env:AI_KIT_REF } else { 'main' }),

    [switch]$IncludeClaude,
    [switch]$Force,
    [switch]$DryRun,
    [switch]$ListProfiles
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

# Enable TLS 1.2 for Windows PowerShell 5.1
try {
    [Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12
} catch {}

if (-not $IncludeClaude -and $env:AI_KIT_CLAUDE -eq '1') { $IncludeClaude = $true }
if (-not $Force -and $env:AI_KIT_FORCE -eq '1') { $Force = $true }
if (-not $DryRun -and $env:AI_KIT_DRY_RUN -eq '1') { $DryRun = $true }

$RepoSlug = 'militantezeandrei-ops/Ai-developemnt-context-kit'
$RawBase = "https://raw.githubusercontent.com/$RepoSlug/$Ref"

# Detect local clone vs remote piped execution
$LocalRoot = $null
if ($PSScriptRoot) {
    $CandidateRoot = Split-Path -Path $PSScriptRoot -Parent
    if (Test-Path -LiteralPath (Join-Path $CandidateRoot 'kit.json')) {
        $LocalRoot = $CandidateRoot
    }
}

function Get-KitText {
    param([Parameter(Mandatory)][string]$RelativePath)
    if ($LocalRoot) {
        $FullPath = Join-Path $LocalRoot ($RelativePath -replace '/', [IO.Path]::DirectorySeparatorChar)
        return [System.IO.File]::ReadAllText($FullPath, [System.Text.Encoding]::UTF8)
    }
    $Url = "$RawBase/$RelativePath"
    $Response = Invoke-WebRequest -Uri $Url -UseBasicParsing
    return $Response.Content
}

$Manifest = Get-KitText -RelativePath 'kit.json' | ConvertFrom-Json
$ValidProfiles = @($Manifest.profiles.PSObject.Properties.Name)

if ($ListProfiles) {
    Write-Host "Available profiles ($($Manifest.name) v$($Manifest.version)):" -ForegroundColor Cyan
    foreach ($Prop in $Manifest.profiles.PSObject.Properties) {
        Write-Host ("  - {0,-10} {1}" -f $Prop.Name, $Prop.Value.description)
    }
    Write-Host "  Tip: Combine profiles with commas, e.g. -Profile backend,mobile" -ForegroundColor DarkGray
    return
}

function Resolve-SingleProfileFiles {
    param([Parameter(Mandatory)][string]$ProfileName)
    if ($ValidProfiles -notcontains $ProfileName) {
        throw "Unknown profile '$ProfileName'. Valid profiles: $($ValidProfiles -join ', ')."
    }

    $ProfileObj = $Manifest.profiles.$ProfileName
    $Ordered = New-Object System.Collections.Generic.List[object]
    $SeenDest = @{}

    if ($ProfileObj.PSObject.Properties.Name -contains 'extends' -and $ProfileObj.extends) {
        foreach ($ParentItem in (Resolve-SingleProfileFiles -ProfileName $ProfileObj.extends)) {
            $Ordered.Add($ParentItem)
            $SeenDest[$ParentItem.dest] = $true
        }
    }

    foreach ($Item in $ProfileObj.files) {
        if (-not $SeenDest.ContainsKey($Item.dest)) {
            $Ordered.Add($Item)
            $SeenDest[$Item.dest] = $true
        }
    }

    return $Ordered
}

$RequestedProfiles = @(
    $Profile -split ',' |
    ForEach-Object { $_.Trim().ToLowerInvariant() } |
    Where-Object { $_ -ne '' }
)
if ($RequestedProfiles.Count -eq 0) {
    $RequestedProfiles = @('core')
}

$FilesToInstall = New-Object System.Collections.Generic.List[object]
$GlobalSeen = @{}

foreach ($P in $RequestedProfiles) {
    foreach ($Item in (Resolve-SingleProfileFiles -ProfileName $P)) {
        if (-not $GlobalSeen.ContainsKey($Item.dest)) {
            $FilesToInstall.Add($Item)
            $GlobalSeen[$Item.dest] = $true
        }
    }
}

if ($IncludeClaude -and $Manifest.optional.claude) {
    foreach ($Item in $Manifest.optional.claude) {
        if (-not $GlobalSeen.ContainsKey($Item.dest)) {
            $FilesToInstall.Add($Item)
            $GlobalSeen[$Item.dest] = $true
        }
    }
}

$TargetPath = [System.IO.Path]::GetFullPath($Target)
if (-not (Test-Path -LiteralPath $TargetPath)) {
    if ($DryRun) {
        Write-Host "[dry-run] Would create target directory: $TargetPath" -ForegroundColor Yellow
    } else {
        New-Item -ItemType Directory -Path $TargetPath -Force | Out-Null
    }
}

$SourceMode = if ($LocalRoot) { "local ($LocalRoot)" } else { "remote ($RepoSlug@$Ref)" }
Write-Host "Applying AI Development Context Kit" -ForegroundColor Cyan
Write-Host "  Source:  $SourceMode"
Write-Host "  Profile: $($RequestedProfiles -join ', ')"
Write-Host "  Target:  $TargetPath"
if ($DryRun) { Write-Host "  Mode:    DRY RUN (no files will be written)" -ForegroundColor Yellow }
Write-Host ""

$Utf8NoBom = New-Object System.Text.UTF8Encoding($false)
$Written = 0
$Skipped = 0

foreach ($Entry in $FilesToInstall) {
    $DestRelative = $Entry.dest -replace '/', [IO.Path]::DirectorySeparatorChar
    $DestFull = Join-Path $TargetPath $DestRelative
    $Exists = Test-Path -LiteralPath $DestFull

    if ($Exists -and -not $Force) {
        Write-Host "  [skip]  $($Entry.dest) (already exists; use -Force to overwrite)" -ForegroundColor DarkGray
        $Skipped++
        continue
    }

    if ($DryRun) {
        $ActionLabel = if ($Exists) { '[overwrite]' } else { '[write]' }
        Write-Host "  $ActionLabel $($Entry.dest)" -ForegroundColor Green
        $Written++
        continue
    }

    $Content = Get-KitText -RelativePath $Entry.src
    $DestDir = Split-Path -Path $DestFull -Parent
    if ($DestDir -and -not (Test-Path -LiteralPath $DestDir)) {
        New-Item -ItemType Directory -Path $DestDir -Force | Out-Null
    }

    [System.IO.File]::WriteAllText($DestFull, $Content, $Utf8NoBom)
    $ActionLabel = if ($Exists) { '[overwrite]' } else { '[write]' }
    Write-Host "  $ActionLabel $($Entry.dest)" -ForegroundColor Green
    $Written++
}

Write-Host ""
Write-Host "Done. Written: $Written | Skipped: $Skipped" -ForegroundColor Cyan
Write-Host "Next step in Antigravity: run the prompt in docs/ai/prompts/initialize-project.md"
