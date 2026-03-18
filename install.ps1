# ============================================================================
# Super GSD Installer v1.0 (PowerShell)
# Installs GSD workflows + Axon code intelligence into any project
# ============================================================================

param(
    [string]$TargetDir = ".",
    [string]$Stack = ""
)

$ErrorActionPreference = "Stop"
$SuperGsdDir = $PSScriptRoot
$Version = if (Test-Path "$SuperGsdDir\VERSION") { Get-Content "$SuperGsdDir\VERSION" } else { "1.0.0" }

# Banner
Write-Host ""
Write-Host "  ╔═══════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "  ║       🚀 Super GSD v$Version             ║" -ForegroundColor Cyan
Write-Host "  ║  AI Engineering Workflow Framework     ║" -ForegroundColor Cyan
Write-Host "  ╚═══════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""
Write-Host "  Target: $TargetDir" -ForegroundColor White
Write-Host ""

# ---- Step 1: Copy .agent/ workflows ----
if (Test-Path "$TargetDir\.agent\workflows") {
    Write-Host "⚠  .agent/workflows/ already exists — updating workflows only" -ForegroundColor Yellow
    Copy-Item "$SuperGsdDir\.agent\workflows\*.md" "$TargetDir\.agent\workflows\" -Force
    Write-Host "✓  Workflows updated" -ForegroundColor Green
} else {
    Copy-Item "$SuperGsdDir\.agent" "$TargetDir\.agent" -Recurse -Force
    Write-Host "✓  Workflows installed (10 workflow files)" -ForegroundColor Green
}

# ---- Step 2: Copy .planning/ ----
if (Test-Path "$TargetDir\.planning") {
    Write-Host "⚠  .planning/ already exists — preserving your data" -ForegroundColor Yellow
} else {
    Copy-Item "$SuperGsdDir\.planning" "$TargetDir\.planning" -Recurse -Force
    Write-Host "✓  Planning structure created" -ForegroundColor Green
}

# ---- Step 3: Stack preset ----
if ($Stack) {
    $StackPath = "$SuperGsdDir\stacks\$Stack"
    if (Test-Path $StackPath) {
        Copy-Item "$StackPath\*" "$TargetDir\.agent\" -Force
        Write-Host "✓  Stack preset applied: $Stack" -ForegroundColor Green
    } else {
        Write-Host "✗  Stack '$Stack' not found" -ForegroundColor Red
        $Available = (Get-ChildItem "$SuperGsdDir\stacks" -Directory).Name -join ", "
        Write-Host "   Available: $Available"
    }
} else {
    Write-Host "🔍 Auto-detecting project stack..." -ForegroundColor Blue
    $Detected = ""
    
    if ((Test-Path "$TargetDir\package.json") -and ((Test-Path "$TargetDir\requirements.txt") -or (Test-Path "$TargetDir\pyproject.toml"))) {
        $PkgJson = Get-Content "$TargetDir\package.json" -Raw -ErrorAction SilentlyContinue
        if ($PkgJson -match '"next"') { $Detected = "nextjs-fastapi" }
        else { $Detected = "react-node" }
    } elseif (Test-Path "$TargetDir\manage.py") {
        $Detected = "python-django"
    } elseif (Test-Path "$TargetDir\package.json") {
        $Detected = "react-node"
    }
    
    if ($Detected) {
        Write-Host "✓  Detected stack: $Detected" -ForegroundColor Green
        Copy-Item "$SuperGsdDir\stacks\$Detected\*" "$TargetDir\.agent\" -Force
        Write-Host "✓  Stack preset applied: $Detected" -ForegroundColor Green
    } else {
        Write-Host "⚠  Could not auto-detect stack. Using generic preset." -ForegroundColor Yellow
        Copy-Item "$SuperGsdDir\stacks\generic\*" "$TargetDir\.agent\" -Force
        Write-Host "✓  Generic preset applied" -ForegroundColor Green
    }
}

# ---- Step 4: Install Axon ----
Write-Host ""
$PipCmd = Get-Command pip -ErrorAction SilentlyContinue
if (-not $PipCmd) { $PipCmd = Get-Command pip3 -ErrorAction SilentlyContinue }

if ($PipCmd) {
    Write-Host "📦 Installing Axon code intelligence..." -ForegroundColor Blue
    try {
        & $PipCmd.Source install "$SuperGsdDir\axon" --quiet 2>$null
        Write-Host "✓  Axon installed successfully" -ForegroundColor Green
    } catch {
        Write-Host "⚠  Axon installation failed. Install manually:" -ForegroundColor Yellow
        Write-Host "   pip install $SuperGsdDir\axon"
    }
} else {
    Write-Host "⚠  pip not found. Install Axon manually:" -ForegroundColor Yellow
    Write-Host "   pip install $SuperGsdDir\axon"
}

# ---- Step 5: Version stamp ----
$Version | Out-File "$TargetDir\.gsd-version" -Encoding UTF8 -NoNewline
Write-Host "✓  Version stamped: v$Version" -ForegroundColor Green

# ---- Summary ----
Write-Host ""
Write-Host "  ✅ Super GSD installed successfully!" -ForegroundColor Green
Write-Host ""
Write-Host "  Next steps:" -ForegroundColor White
Write-Host "  1. Edit .agent/identity.md with your project details" -ForegroundColor Cyan
Write-Host "  2. Edit .agent/standards.md with your coding standards" -ForegroundColor Cyan
Write-Host "  3. Edit .planning/PROJECT.md with your vision" -ForegroundColor Cyan
Write-Host "  4. Index your codebase: axon index ." -ForegroundColor Cyan
Write-Host "  5. Add Axon MCP to Antigravity settings" -ForegroundColor Cyan
Write-Host "  6. Start with: /gsd-vision" -ForegroundColor Cyan
Write-Host ""
