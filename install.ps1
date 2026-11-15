$ErrorActionPreference = "Stop"

function Test-CommandExists([string]$Name) {
    return [bool](Get-Command $Name -ErrorAction SilentlyContinue)
}

Write-Host "=== ATLAS Deep Research setup ===" -ForegroundColor Cyan
Write-Host "Workspace: $((Get-Location).Path)"

$missing = @()
foreach ($cmd in @("git", "node", "npm", "claude")) {
    if (-not (Test-CommandExists $cmd)) { $missing += $cmd }
}
if ($missing.Count -gt 0) {
    Write-Warning "Missing prerequisites: $($missing -join ', ')"
    Write-Host "Install the missing tools, then rerun .\install.ps1"
    exit 1
}

$nodeMajor = [int]((node -p "process.versions.node.split('.')[0]") -join "")
if ($nodeMajor -lt 18) {
    throw "Node.js 18 or newer is required. Detected major version: $nodeMajor"
}

$skillRoot = Join-Path (Get-Location) ".claude\skills"
New-Item -ItemType Directory -Force -Path $skillRoot | Out-Null

$repos = @(
    @{
        Name = "deep-research"
        Url  = "https://github.com/violetanvil/claude-deep-research.git"
    },
    @{
        Name = "research-memory"
        Url  = "https://github.com/hec-ovi/research-skill.git"
    }
)

foreach ($repo in $repos) {
    $dest = Join-Path $skillRoot $repo.Name
    if (Test-Path $dest) {
        Write-Host "Already exists; leaving untouched: $dest" -ForegroundColor Yellow
    } else {
        Write-Host "Cloning $($repo.Name)..."
        git clone --depth 1 $repo.Url $dest
        if ($LASTEXITCODE -ne 0) { throw "git clone failed for $($repo.Name)" }
    }
}

Write-Host "`nInstalling selected KalarisLabs skills for Claude Code..." -ForegroundColor Cyan
npx skills add KalarisLabs/research-agent-skills --skill literature-review paper-lookup citation-verification systematic-review-prisma scientific-critical-thinking --agent claude-code --yes
if ($LASTEXITCODE -ne 0) {
    Write-Warning "KalarisLabs skill installation did not complete. See INSTALLATION.md and retry manually."
}

Write-Host "`n=== ATLAS setup completed ===" -ForegroundColor Green
Write-Host "Restart Claude Code, then run it from this workspace."
Write-Host "Try: /atlas-research `"Investigate [topic] with maximum depth.`""
