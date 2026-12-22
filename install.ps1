<#
.SYNOPSIS
  AI Agency Kit installer for Google Antigravity (Windows PowerShell)

.EXAMPLE
  powershell -ExecutionPolicy Bypass -File .\install.ps1 -Plugin
  powershell -ExecutionPolicy Bypass -File .\install.ps1 -Workspace "$HOME\my-ai-agency"
  powershell -ExecutionPolicy Bypass -File .\install.ps1 -All -Workspace "$HOME\my-ai-agency"
#>
param(
  [string]$Workspace = "",
  [switch]$Global,
  [switch]$Plugin,
  [switch]$All,
  [switch]$Force,
  [switch]$DryRun
)

$ErrorActionPreference = "Stop"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$Timestamp = Get-Date -Format "yyyyMMdd-HHmmss"

if (-not $Workspace -and -not $Global -and -not $Plugin -and -not $All) {
  $All = $true
  $Workspace = Join-Path $HOME "my-ai-agency"
} elseif ($All -and -not $Workspace) {
  $Workspace = Join-Path $HOME "my-ai-agency"
}

function Ensure-Dir([string]$Path) {
  if ($DryRun) {
    Write-Host "[dry-run] mkdir $Path"
  } elseif (-not (Test-Path $Path)) {
    New-Item -ItemType Directory -Path $Path -Force | Out-Null
  }
}

function Copy-FileSafe([string]$Src, [string]$Dst) {
  $Parent = Split-Path -Parent $Dst
  Ensure-Dir $Parent
  if ((Test-Path $Dst) -and -not $Force) {
    Write-Host "  kept existing: $Dst (use -Force to replace with backup)"
    return
  }
  if (Test-Path $Dst) {
    $Bak = "$Dst.bak-$Timestamp"
    Write-Host "  backup: $Dst -> $Bak"
    if (-not $DryRun) { Copy-Item $Dst $Bak -Force }
  }
  if ($DryRun) {
    Write-Host "[dry-run] copy $Src -> $Dst"
  } else {
    Copy-Item $Src $Dst -Force
    Write-Host "  OK $Dst"
  }
}

function Copy-Tree([string]$SrcDir, [string]$DstDir) {
  Ensure-Dir $DstDir
  if ($DryRun) {
    Write-Host "[dry-run] copy tree $SrcDir -> $DstDir"
    return
  }
  Get-ChildItem -Path $SrcDir -Recurse -File | Where-Object {
    $_.Extension -ne ".env" -and $_.Extension -ne ".pyc" -and $_.Name -ne ".DS_Store"
  } | ForEach-Object {
    $Rel = $_.FullName.Substring($SrcDir.Length).TrimStart('\', '/')
    $Target = Join-Path $DstDir $Rel
    $TargetParent = Split-Path -Parent $Target
    if (-not (Test-Path $TargetParent)) { New-Item -ItemType Directory -Path $TargetParent -Force | Out-Null }
    Copy-Item $_.FullName $Target -Force
  }
  Write-Host "  OK synced $DstDir"
}

Write-Host "=== AI Agency Kit for Google Antigravity ==="

if ($Plugin -or $All) {
  $AgyCmd = Get-Command agy -ErrorAction SilentlyContinue
  if ($AgyCmd) {
    if ($DryRun) {
      Write-Host "[dry-run] agy plugin install `"$ScriptDir`""
    } else {
      & agy plugin install $ScriptDir
      Write-Host "  OK plugin installed: antigravity-agency-kit"
    }
  } else {
    Write-Host "  WARN: 'agy' CLI not found. Skipping plugin install."
  }
}

if ($Global) {
  $SkillsDir = Join-Path $HOME ".agents\skills"
  $ConfigDir = Join-Path $HOME ".gemini\config"
  Copy-Tree (Join-Path $ScriptDir "skills") $SkillsDir
  Copy-Tree (Join-Path $ScriptDir "agents") (Join-Path $ConfigDir "agents")
  Copy-FileSafe (Join-Path $ScriptDir "rules\subscription-coach.md") (Join-Path $ConfigDir "rules\subscription-coach.md")
  $GlobalRule = Join-Path $ConfigDir "rules\ai-agency-kit.md"
  Ensure-Dir (Split-Path -Parent $GlobalRule)
  if ((-not (Test-Path $GlobalRule)) -or $Force) {
    if ($DryRun) {
      Write-Host "[dry-run] write $GlobalRule with always_on frontmatter"
    } else {
      $Header = "---`ntrigger: always_on`ndescription: `"AI Agency Kit core coach and proactive Antigravity feature guide`"`n---`n`n"
      $Body = Get-Content (Join-Path $ScriptDir "rules\AGENTS.md") -Raw -Encoding UTF8
      Set-Content -Path $GlobalRule -Value ($Header + $Body) -Encoding UTF8
      Write-Host "  OK $GlobalRule"
    }
  } else {
    Write-Host "  kept existing: $GlobalRule (use -Force to replace)"
  }
}

if ($Workspace) {
  Ensure-Dir (Join-Path $Workspace ".agents\skills")
  Ensure-Dir (Join-Path $Workspace ".agents\rules")
  Ensure-Dir (Join-Path $Workspace ".agents\agents")
  Ensure-Dir (Join-Path $Workspace "agency\playbooks")

  Copy-Tree (Join-Path $ScriptDir "skills") (Join-Path $Workspace ".agents\skills")
  Copy-Tree (Join-Path $ScriptDir "agents") (Join-Path $Workspace ".agents\agents")
  Copy-FileSafe (Join-Path $ScriptDir "rules\subscription-coach.md") (Join-Path $Workspace ".agents\rules\subscription-coach.md")

  $RootAgents = Join-Path $Workspace "AGENTS.md"
  if ((Test-Path $RootAgents) -and -not $Force) {
    $RuleDst = Join-Path $Workspace ".agents\rules\ai-agency-kit.md"
    if ($DryRun) {
      Write-Host "[dry-run] write $RuleDst with always_on frontmatter"
    } else {
      $Header = "---`ntrigger: always_on`ndescription: `"AI Agency Kit core coach and proactive Antigravity feature guide`"`n---`n`n"
      $Body = Get-Content (Join-Path $ScriptDir "rules\AGENTS.md") -Raw -Encoding UTF8
      Set-Content -Path $RuleDst -Value ($Header + $Body) -Encoding UTF8
      Write-Host "  OK $RuleDst"
    }
  } else {
    Copy-FileSafe (Join-Path $ScriptDir "rules\AGENTS.md") $RootAgents
  }

  foreach ($f in @("profile.md", "plan.md", "services.md", "pipeline.md", "roadmap-30-days.md")) {
    Copy-FileSafe (Join-Path $ScriptDir "templates\agency\$f") (Join-Path $Workspace "agency\$f")
  }
  Copy-FileSafe (Join-Path $ScriptDir "templates\agency\playbooks\client-intake.md") (Join-Path $Workspace "agency\playbooks\client-intake.md")

  $Gi = Join-Path $Workspace ".gitignore"
  $Marker = "# AI Agency Kit safety"
  if (-not $DryRun) {
    if (-not (Test-Path $Gi)) { New-Item -ItemType File -Path $Gi -Force | Out-Null }
    $Existing = Get-Content $Gi -Raw -ErrorAction SilentlyContinue
    if (-not $Existing -or $Existing -notmatch [regex]::Escape($Marker)) {
      Add-Content -Path $Gi -Value "`n$Marker`n.env`n.env.*`n!.env.example`nagency/private/`nagency/secrets/`n*.bak-*`n"
      Write-Host "  OK updated $Gi"
    }
  }
}

Write-Host ""
Write-Host "Done! Open your workspace in Google Antigravity and run: /agency-start"
