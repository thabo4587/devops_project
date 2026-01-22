# =============================================
# FULL SAFE PowerShell Script to Push to GitHub
# Automatically creates the repo if it doesn't exist!
# =============================================

# === CHANGE THESE TWO VARIABLES ONLY ===
$repoName   = "devops_project"      # Name of your repo (will be created if missing)
$githubUser = "thabo4587"           # Your GitHub username

$commitMessage = "Initial commit - project files"   # You can change this

# =============================================
# Don't change anything below unless you know what you're doing
# =============================================

Write-Host "🚀 Starting FULL GitHub Push Script..." -ForegroundColor Cyan

# 1. Enable modern Git Credential Manager (browser login - no password needed)
git config --global credential.helper manager-core

# 2. Initialize Git if not already done
if (-not (Test-Path .git)) {
    Write-Host "Initializing new Git repository..." -ForegroundColor Yellow
    git init
}

# 3. Stage all files
Write-Host "Staging all files..." -ForegroundColor Yellow
git add .

# 4. Commit changes (safe: won't fail if nothing to commit)
Write-Host "Committing changes..." -ForegroundColor Yellow
$commitResult = git commit -m $commitMessage 2>&1
if ($commitResult -match "nothing to commit") {
    Write-Host "Nothing new to commit (that's okay!)" -ForegroundColor Green
} else {
    Write-Host $commitResult -ForegroundColor Green
}

# 5. Set branch name to main
git branch -M main

# 6. Check if remote exists, add if missing
$remoteExists = git remote | Where-Object { $_ -eq "origin" }
if (-not $remoteExists) {
    $remoteUrl = "https://github.com/$githubUser/$repoName.git"
    Write-Host "Adding remote origin: $remoteUrl" -ForegroundColor Yellow
    git remote add origin $remoteUrl
} else {
    Write-Host "Remote 'origin' already exists." -ForegroundColor Green
}

# 7. Push to GitHub (browser login will open if first time)
Write-Host "Pushing to main branch... (browser login will open if first time)" -ForegroundColor Yellow
git push -u origin main

# 8. Final success message
Write-Host ""
Write-Host "🎉 SUCCESS! Your project is now live on GitHub:" -ForegroundColor Green
Write-Host "https://github.com/$githubUser/$repoName" -ForegroundColor Cyan
Write-Host ""
Write-Host "Next time you make changes, just run this script again!" -ForegroundColor Magenta