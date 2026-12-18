# Install awesome-grok-build skills into your project.
# Usage: irm https://raw.githubusercontent.com/DominikTobureto/awesome-grok-build/main/install.ps1 | iex
# Or:    .\install.ps1 [-Target <path>] [-Agents fullstack|library|docs|security|skip] [-Ignore default|node|python|skip] [-SkillsOnly] [-CoreOnly]
#
# Without flags, an interactive console gets menus; with redirected input
# (non-interactive) AGENTS.md/.grokignore are skipped with a hint about the flags.

param(
    [string]$Target = ".",

    # Values are validated in the body: [ValidateSet] breaks `irm ... | iex`
    # because Invoke-Expression validates the empty default against the set.
    [string]$Agents,

    [string]$Ignore,

    [switch]$SkillsOnly,
    [switch]$CoreOnly
)

$ErrorActionPreference = "Stop"
$RepoUrl = "https://github.com/DominikTobureto/awesome-grok-build.git"
$TmpDir = Join-Path $env:TEMP "awesome-grok-build-install-$(Get-Random)"
$Interactive = -not [Console]::IsInputRedirected

function Write-Step($msg) { Write-Host "`n$msg" -ForegroundColor Cyan }
function Write-Ok($msg)   { Write-Host "  ✓ $msg" -ForegroundColor Green }
function Write-Warn($msg) { Write-Host "  ⚠ $msg" -ForegroundColor Yellow }
function Write-Err($msg)  { Write-Host "  ✗ $msg" -ForegroundColor Red }

try {
    if ($PSBoundParameters.ContainsKey("Agents") -and $Agents -notin @("fullstack", "library", "docs", "security", "skip")) {
        Write-Err "Invalid -Agents value: '$Agents' (use fullstack|library|docs|security|skip)"
        exit 1
    }
    if ($PSBoundParameters.ContainsKey("Ignore") -and $Ignore -notin @("default", "node", "python", "skip")) {
        Write-Err "Invalid -Ignore value: '$Ignore' (use default|node|python|skip)"
        exit 1
    }

    Write-Host "`n🚀 awesome-grok-build installer`n" -ForegroundColor Magenta

    # --- Clone ---
    Write-Step "Cloning awesome-grok-build..."
    Remove-Item -Recurse -Force $TmpDir -ErrorAction SilentlyContinue | Out-Null
    # git writes progress to stderr; under EAP=Stop PS 5.1 turns that into a
    # terminating NativeCommandError, so relax EAP just for the clone call.
    $prevEap = $ErrorActionPreference
    $ErrorActionPreference = "Continue"
    git clone --depth 1 $RepoUrl $TmpDir 2>&1 | Out-Null
    $ErrorActionPreference = $prevEap
    if ($LASTEXITCODE -ne 0) {
        Write-Err "Failed to clone. Check your git installation and network."
        exit 1
    }
    Write-Ok "Cloned successfully"

    # --- Skills ---
    Write-Step "Installing skills..."
    $SkillsDir = Join-Path $Target ".grok\skills"
    New-Item -ItemType Directory -Force $SkillsDir | Out-Null
    $SkillCount = 0
    $ConsensusInstalled = $false
    $script:BackupDir = $null
    Get-ChildItem "$TmpDir\.grok\skills" -Directory | ForEach-Object {
        $skillName = $_.Name
        $skillFile = Join-Path $_.FullName "SKILL.md"
        if (Test-Path $skillFile) {
            if ($CoreOnly -and $skillName -eq "consensus-search") {
                Write-Warn "consensus-search skipped (-CoreOnly)"
                return
            }
            $dest = Join-Path $SkillsDir $skillName
            if (Test-Path $dest) {
                if (-not $script:BackupDir) {
                    $script:BackupDir = Join-Path $Target ".grok\skills-backup-$(Get-Date -Format 'yyyyMMdd-HHmmss')"
                    New-Item -ItemType Directory -Force $script:BackupDir | Out-Null
                    Write-Host "  Backing up existing skills to $script:BackupDir"
                }
                Copy-Item -Recurse $dest (Join-Path $script:BackupDir $skillName)
            }
            New-Item -ItemType Directory -Force $dest | Out-Null
            Copy-Item -Recurse -Force (Join-Path $_.FullName "*") $dest
            Write-Ok $skillName
            $script:SkillCount++
            if ($skillName -eq "consensus-search") { $script:ConsensusInstalled = $true }
        }
    }
    Write-Host "  → $SkillCount skills installed to $SkillsDir"
    if ($ConsensusInstalled) {
        Write-Warn "consensus-search requires the free-search MCP server: https://github.com/terry2010/cursor-free-search"
    }

    if ($SkillsOnly) {
        Write-Step "-SkillsOnly: skipping AGENTS.md and .grokignore"
    } else {
        # --- AGENTS.md ---
        Write-Step "AGENTS.md"
        $AgentsFile = Join-Path $Target "AGENTS.md"
        if (Test-Path $AgentsFile) {
            Write-Warn "AGENTS.md already exists — skipping."
        } else {
            $agentsKind = $null
            if ($PSBoundParameters.ContainsKey("Agents")) {
                $agentsKind = $Agents
            } elseif ($Interactive) {
                Write-Host ""
                Write-Host "  Pick an AGENTS.md template:"
                Write-Host "    1) Full-stack (SaaS, dashboards)"
                Write-Host "    2) Library / SDK"
                Write-Host "    3) Documentation / awesome list"
                Write-Host "    4) Security-sensitive"
                Write-Host "    5) Skip"
                Write-Host ""
                $choice = Read-Host "  Choice [1-5]"
                switch ($choice) {
                    "1" { $agentsKind = "fullstack" }
                    "2" { $agentsKind = "library" }
                    "3" { $agentsKind = "docs" }
                    "4" { $agentsKind = "security" }
                    "5" { $agentsKind = "skip" }
                    ""  { $agentsKind = "skip" }
                    default { Write-Warn "Invalid choice — skipped AGENTS.md" }
                }
            } else {
                Write-Warn "Non-interactive install: skipped AGENTS.md."
                Write-Host "    Re-run with -Agents fullstack|library|docs|security to install a template."
            }
            if ($agentsKind) {
                switch ($agentsKind) {
                    "fullstack" { Copy-Item "$TmpDir\templates\AGENTS.fullstack.md" $AgentsFile; Write-Ok "Installed AGENTS.fullstack.md" }
                    "library"   { Copy-Item "$TmpDir\templates\AGENTS.library.md"   $AgentsFile; Write-Ok "Installed AGENTS.library.md" }
                    "docs"      { Copy-Item "$TmpDir\templates\AGENTS.docs.md"      $AgentsFile; Write-Ok "Installed AGENTS.docs.md" }
                    "security"  { Copy-Item "$TmpDir\templates\AGENTS.security.md"  $AgentsFile; Write-Ok "Installed AGENTS.security.md" }
                    "skip"      { Write-Warn "Skipped AGENTS.md" }
                }
            }
        }

        # --- .grokignore ---
        Write-Step ".grokignore"
        $IgnoreFile = Join-Path $Target ".grokignore"
        if (Test-Path $IgnoreFile) {
            Write-Warn ".grokignore already exists — skipping."
        } else {
            $ignoreKind = $null
            if ($PSBoundParameters.ContainsKey("Ignore")) {
                $ignoreKind = $Ignore
            } elseif ($Interactive) {
                Write-Host ""
                Write-Host "  Pick a .grokignore variant:"
                Write-Host "    1) Default (universal)"
                Write-Host "    2) Node.js / TypeScript"
                Write-Host "    3) Python"
                Write-Host "    4) Skip"
                Write-Host ""
                $choice = Read-Host "  Choice [1-4]"
                switch ($choice) {
                    "1" { $ignoreKind = "default" }
                    "2" { $ignoreKind = "node" }
                    "3" { $ignoreKind = "python" }
                    "4" { $ignoreKind = "skip" }
                    ""  { $ignoreKind = "skip" }
                    default { Write-Warn "Invalid choice — skipped .grokignore" }
                }
            } else {
                Write-Warn "Non-interactive install: skipped .grokignore."
                Write-Host "    Re-run with -Ignore default|node|python to install a variant."
            }
            if ($ignoreKind) {
                switch ($ignoreKind) {
                    "default" { Copy-Item "$TmpDir\templates\grokignore.default" $IgnoreFile; Write-Ok "Installed grokignore.default" }
                    "node"    { Copy-Item "$TmpDir\templates\grokignore.node"    $IgnoreFile; Write-Ok "Installed grokignore.node" }
                    "python"  { Copy-Item "$TmpDir\templates\grokignore.python"  $IgnoreFile; Write-Ok "Installed grokignore.python" }
                    "skip"    { Write-Warn "Skipped .grokignore" }
                }
            }
        }
    }

    # --- Done ---
    Write-Host "`n✅ Done!`n" -ForegroundColor Green
    Write-Host "  Next steps:"
    Write-Host "    cd $Target"
    Write-Host "    grok inspect"
    Write-Host "    grok"
    Write-Host ""
    Write-Host "  Try your first prompt:"
    Write-Host "    Use repo-health-check. Find the smallest safe PR."
    Write-Host ""

} finally {
    Remove-Item -Recurse -Force $TmpDir -ErrorAction SilentlyContinue | Out-Null
}
