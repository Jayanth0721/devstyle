$ErrorActionPreference = "Stop"

Write-Host "=== 1. Installing CLI Tools (RTK, Graphify, Strix & SkillSpector) ===" -ForegroundColor Cyan
if (Get-Command winget -ErrorAction SilentlyContinue) {
    winget install rtk-ai.rtk --accept-package-agreements --accept-source-agreements
} else {
    Write-Warning "winget not found. Install RTK manually from https://github.com/rtk-ai/rtk"
}

if (Get-Command uv -ErrorAction SilentlyContinue) {
    uv tool install graphify
    uv tool install strix-agent
    uv tool install --python 3.13 git+https://github.com/NVIDIA/skillspector.git
} else {
    Write-Warning "uv not found. Install uv (https://docs.astral.sh/uv/) to install Graphify, Strix, and SkillSpector."
}

Write-Host "`n=== 2. Installing Global AI Agent Skills ===" -ForegroundColor Cyan
$skills = @(
    "anthropics/skills@frontend-design",
    "anthropics/skills@webapp-testing",
    "upstash/context7",
    "obra/superpowers",
    "mattpocock/skills",
    "DietrichGebert/ponytail",
    "Aryanutkarsh/seecode",
    "usestrix/strix",
    "NVIDIA/SkillSpector",
    "JuliusBrussee/caveman",
    "erkamyaman/unslop-anything"
)

foreach ($s in $skills) {
    npx skills add $s -g
}
npx impeccable install --scope=global

# Helper: Safely merge MCP entries into existing JSON configs without overwriting
function Merge-JsonConfig {
    param (
        [string]$FilePath,
        [string]$RootKey,
        [string]$ServerName,
        [hashtable]$ServerConfig
    )
    $dir = Split-Path -Parent $FilePath
    if (-not (Test-Path $dir)) { New-Item -ItemType Directory -Force -Path $dir | Out-Null }

    if (Test-Path $FilePath) {
        $raw = Get-Content $FilePath -Raw
        $json = if ([string]::IsNullOrWhiteSpace($raw)) { @{} } else { $raw | ConvertFrom-Json -AsHashtable }
    } else {
        $json = @{}
    }

    if (-not $json.ContainsKey($RootKey) -or $null -eq $json[$RootKey]) {
        $json[$RootKey] = @{}
    }
    $json[$RootKey][$ServerName] = $ServerConfig
    $json | ConvertTo-Json -Depth 10 | Set-Content -Path $FilePath -Encoding UTF8
}

$agyPath = "$env:USERPROFILE\.gemini\antigravity\mcp_config.json"
$ocPath  = "$env:USERPROFILE\.config\opencode\opencode.json"

Write-Host "`n=== 3. Optional Toolkits & UI MCP Setup ===" -ForegroundColor Cyan

# Option A: Product Demo Agent Toolkit
$installDemo = Read-Host "Install Product Demo Agent Toolkit (automated browser demo videos with voiceover)? [y/N]"
if ($installDemo -match "^[Yy]$") {
    npx @chapterdev/product-demo-agent-toolkit setup
    Write-Host "Product Demo Agent Toolkit installed!" -ForegroundColor Green
}

# Option B: MotionSites.ai MCP
$installMotion = Read-Host "Configure MotionSites.ai MCP (animated web sections)? [y/N]"
if ($installMotion -match "^[Yy]$") {
    $motionKey = Read-Host "Paste your MotionSites.ai API Key (from motionsites.ai)"
    if (-not [string]::IsNullOrWhiteSpace($motionKey)) {
        Merge-JsonConfig -FilePath $agyPath -RootKey "mcpServers" -ServerName "motionsites" -ServerConfig @{
            command = "npx"
            args    = @("-y", "@motionsites/mcp-server")
            env     = @{ MOTIONSITES_API_KEY = $motionKey }
        }
        Merge-JsonConfig -FilePath $ocPath -RootKey "mcp" -ServerName "motionsites" -ServerConfig @{
            type        = "local"
            command     = @("npx", "-y", "@motionsites/mcp-server")
            environment = @{ MOTIONSITES_API_KEY = $motionKey }
            enabled     = $true
        }
        Write-Host "MotionSites.ai MCP merged into Antigravity & OpenCode!" -ForegroundColor Green
        Write-Host "For Zed: Add the snippet from README.md into your User settings.json under 'context_servers'." -ForegroundColor Yellow
    }
}

Write-Host "`nAll done! Restart Zed, Antigravity, and OpenCode to load your devstyle setup." -ForegroundColor Green
