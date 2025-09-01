param (
    [string]$CommitMessage = "Update project"
)

# Navigate to repo folder
Set-Location $PSScriptRoot

# Stage all changes
git add .

# Commit changes
git commit -m $CommitMessage

# Pull latest changes to avoid conflicts
git pull origin main --rebase

# Push to GitHub
git push origin main

Write-Host "All changes pushed successfully!" -ForegroundColor Green
