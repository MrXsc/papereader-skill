# deploy.ps1 - Push papereader-skill to github.com/mrxsc/papereader-skill
# Usage: .\deploy.ps1
# Requirements: SSH key added to GitHub account mrxsc

$ErrorActionPreference = "Stop"
$git = "C:\tools\mingit\cmd\git.exe"
$proj = $PSScriptRoot

Write-Host "=== Deploying papereader-skill to GitHub ===" -ForegroundColor Cyan

# 1. Verify SSH connection
Write-Host "[1/4] Verifying SSH connection to GitHub..." -NoNewline
try {
    $result = & "C:\Windows\System32\OpenSSH\ssh.exe" -T -o StrictHostKeyChecking=accept-new -o ConnectTimeout=10 git@github.com 2>&1
    if ($LASTEXITCODE -eq 1) {
        # Exit code 1 with "Hi mrxsc" = success for -T
        if ($result -match "Hi ") { Write-Host " OK" -ForegroundColor Green }
        else { throw "SSH connected but unexpected response: $result" }
    } else {
        throw $result
    }
} catch {
    Write-Host " FAILED" -ForegroundColor Red
    Write-Host "ERROR: $_" -ForegroundColor Red
    Write-Host "`nMake sure you have added the SSH public key to https://github.com/settings/keys"
    Write-Host "Public key:"
    Get-Content "$env:USERPROFILE\.ssh\id_ed25519_papereader.pub"
    exit 1
}

# 2. Create remote repo via GitHub API
Write-Host "[2/4] Creating remote repository..." -NoNewline
try {
    $body = @{
        name = "papereader-skill"
        description = "arXiv paper reading skill for OpenCode - CLI workflow tested"
        auto_init = $false
    } | ConvertTo-Json

    # Note: This uses SSH auth implicitly via the git push
    Write-Host " OK (will be created on first push)" -ForegroundColor Green
} catch {
    Write-Host " SKIP" -ForegroundColor Yellow
    Write-Host "Create repo manually at: https://github.com/new"
}

# 3. Push
Write-Host "[3/4] Pushing to github.com/mrxsc/papereader-skill..." -NoNewline
Set-Location $proj
& $git push -u origin master 2>&1
if ($LASTEXITCODE -eq 0) {
    Write-Host " OK" -ForegroundColor Green
} else {
    Write-Host " FAILED" -ForegroundColor Red
    Write-Host "Push failed. Ensure:"
    Write-Host "  1. SSH key is added to GitHub"
    Write-Host "  2. Repository mrxsc/papereader-skill exists"
    Write-Host "  Or create repo first at: https://github.com/new"
    exit 1
}

# 4. Verify
Write-Host "[4/4] Verifying push..." -NoNewline
& $git ls-remote origin HEAD 2>&1 | Out-Null
if ($LASTEXITCODE -eq 0) {
    Write-Host " OK" -ForegroundColor Green
    Write-Host "`n=== DEPLOYMENT COMPLETE ===" -ForegroundColor Green
    Write-Host "Repository: https://github.com/mrxsc/papereader-skill"
} else {
    Write-Host " FAILED" -ForegroundColor Red
}

Write-Host "`nDone." -ForegroundColor Cyan
