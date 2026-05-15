# BS Infra — Full Auto Deploy Script
# Run this AFTER: gh auth login --web -h github.com
# Usage: Right-click -> Run with PowerShell  OR  powershell -ExecutionPolicy Bypass -File deploy.ps1

Set-ExecutionPolicy -Scope CurrentUser -ExecutionPolicy RemoteSigned -Force
$env:PATH = [System.Environment]::GetEnvironmentVariable('PATH','Machine') + ';' + [System.Environment]::GetEnvironmentVariable('PATH','User')

$ROOT    = "C:\Users\asus\OneDrive\Desktop\BS INFRA"
$BACKEND = "$ROOT\backend"

Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  BS Infra — Auto Deploy" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""

# ── Check gh auth ────────────────────────────────────────────────
Write-Host "[ 1/7 ] Checking GitHub login..." -ForegroundColor Yellow
$authCheck = gh auth status 2>&1
if ($authCheck -match "not logged") {
    Write-Host ""
    Write-Host "  ERROR: Not logged into GitHub." -ForegroundColor Red
    Write-Host "  Run this first, then re-run deploy.ps1:" -ForegroundColor Red
    Write-Host ""
    Write-Host "    gh auth login --web -h github.com" -ForegroundColor White
    Write-Host ""
    Read-Host "Press Enter to exit"
    exit 1
}

# Extract GitHub username
$USERNAME = gh api user --jq ".login" 2>&1
Write-Host "  Logged in as: $USERNAME" -ForegroundColor Green

# ── Create backend repo ──────────────────────────────────────────
Write-Host ""
Write-Host "[ 2/7 ] Creating GitHub repo: bs-infra-backend..." -ForegroundColor Yellow
gh repo create bs-infra-backend --public --description "BS Infra Management System - Backend API" 2>&1 | Out-Null
Write-Host "  Done: https://github.com/$USERNAME/bs-infra-backend" -ForegroundColor Green

# ── Push backend ─────────────────────────────────────────────────
Write-Host ""
Write-Host "[ 3/7 ] Pushing backend code to GitHub..." -ForegroundColor Yellow
Set-Location $BACKEND

# Remove old remote if exists
git remote remove origin 2>&1 | Out-Null
git remote add origin "https://github.com/$USERNAME/bs-infra-backend.git"
git branch -M main
git push -u origin main 2>&1
Write-Host "  Backend pushed!" -ForegroundColor Green

# ── Create frontend repo ─────────────────────────────────────────
Write-Host ""
Write-Host "[ 4/7 ] Creating GitHub repo: bs-infra-frontend..." -ForegroundColor Yellow
Set-Location $ROOT
gh repo create bs-infra-frontend --public --description "BS Infra Management System - Frontend" 2>&1 | Out-Null
Write-Host "  Done: https://github.com/$USERNAME/bs-infra-frontend" -ForegroundColor Green

# ── Push frontend ────────────────────────────────────────────────
Write-Host ""
Write-Host "[ 5/7 ] Pushing frontend code to GitHub..." -ForegroundColor Yellow
git remote remove origin 2>&1 | Out-Null
git remote add origin "https://github.com/$USERNAME/bs-infra-frontend.git"
git branch -M main
git push -u origin main 2>&1
Write-Host "  Frontend pushed!" -ForegroundColor Green

# ── Install Vercel CLI if needed ─────────────────────────────────
Write-Host ""
Write-Host "[ 6/7 ] Deploying frontend to Vercel..." -ForegroundColor Yellow
Set-Location $ROOT
$vercelCheck = vercel --version 2>&1
if ($vercelCheck -match "not recognized" -or $LASTEXITCODE -ne 0) {
    Write-Host "  Installing Vercel CLI..." -ForegroundColor Gray
    npm install -g vercel 2>&1 | Out-Null
}

# Deploy frontend (--yes skips prompts, --prod deploys to production)
vercel --yes --prod 2>&1
Write-Host "  Frontend deployed to Vercel!" -ForegroundColor Green

# ── Summary ──────────────────────────────────────────────────────
Write-Host ""
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  DONE! Here's what was deployed:" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host ""
Write-Host "  GitHub Repos:" -ForegroundColor White
Write-Host "    Backend  -> https://github.com/$USERNAME/bs-infra-backend" -ForegroundColor Green
Write-Host "    Frontend -> https://github.com/$USERNAME/bs-infra-frontend" -ForegroundColor Green
Write-Host ""
Write-Host "  Frontend (Vercel) -> check output above for URL" -ForegroundColor Green
Write-Host ""
Write-Host "  NEXT - Deploy Backend on Railway (free):" -ForegroundColor Yellow
Write-Host "    1. Go to https://railway.app -> Sign up with GitHub" -ForegroundColor White
Write-Host "    2. New Project -> Deploy from GitHub -> bs-infra-backend" -ForegroundColor White
Write-Host "    3. Add Variables (see RAILWAY_ENV.txt on your Desktop)" -ForegroundColor White
Write-Host ""
Write-Host "  NEXT - Set up Database on Neon (free):" -ForegroundColor Yellow
Write-Host "    1. Go to https://neon.tech -> Sign up with Google" -ForegroundColor White
Write-Host "    2. New Project -> bs-infra" -ForegroundColor White
Write-Host "    3. SQL Editor -> paste ALL_MIGRATIONS.sql -> Run" -ForegroundColor White
Write-Host "    4. SQL Editor -> paste demo_data.sql -> Run" -ForegroundColor White
Write-Host ""
Write-Host "  Files to use:" -ForegroundColor Yellow
Write-Host "    Migrations: $BACKEND\migrations\ALL_MIGRATIONS.sql" -ForegroundColor White
Write-Host "    Seed data:  $BACKEND\seeds\demo_data.sql" -ForegroundColor White
Write-Host ""
Read-Host "Press Enter to exit"
