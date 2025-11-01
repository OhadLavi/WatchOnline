# PowerShell script to initialize Git repository for WatchOnline project
# Run this script from the project directory by right-clicking and selecting "Run with PowerShell"

Write-Host "Setting up Git repository for Watch Online..." -ForegroundColor Cyan
Write-Host ""

# Get the script's directory
$scriptPath = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $scriptPath

# Get the full path and normalize it
$fullPath = (Resolve-Path $scriptPath).Path

# Add directory as safe directory to avoid ownership issues
Write-Host "Configuring Git safe directory..." -ForegroundColor Yellow
try {
    git config --global --add safe.directory $fullPath | Out-Null
    Write-Host "Safe directory configured successfully." -ForegroundColor Green
} catch {
    Write-Host "Warning: Could not configure safe directory. You may need to run:" -ForegroundColor Yellow
    Write-Host "git config --global --add safe.directory `"$fullPath`"" -ForegroundColor Cyan
}

# Remove any existing .git directory
if (Test-Path .git) {
    Write-Host "Removing existing .git directory..." -ForegroundColor Yellow
    Remove-Item -Recurse -Force .git
}

# Initialize Git repository
Write-Host "Initializing Git repository..." -ForegroundColor Yellow
git init

# Add all project files
Write-Host "Adding project files..." -ForegroundColor Yellow
git add index.html
git add README.md
git add .gitignore
git add images/
git add style/
git add setup-git.ps1

# Check if there are files to commit
$status = git status --short 2>&1 | Out-String
if ($status -and !$status.Contains("fatal")) {
    # Commit the files
    Write-Host "Creating initial commit..." -ForegroundColor Yellow
    git commit -m "Initial commit: Watch Online streaming platform"
    
    Write-Host ""
    Write-Host "Git repository initialized successfully!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Next steps to publish to GitHub:" -ForegroundColor Yellow
    Write-Host "1. Run: git branch -M main" -ForegroundColor White
    Write-Host "2. Run: git remote add origin https://github.com/OhadLavi/WatchOnline.git" -ForegroundColor White
    Write-Host "3. Run: git push -u origin main" -ForegroundColor White
} else {
    Write-Host ""
    if ($status -and $status.Contains("fatal")) {
        Write-Host "Error: $status" -ForegroundColor Red
        Write-Host ""
        Write-Host "Trying to add files with explicit paths..." -ForegroundColor Yellow
        # Try adding files explicitly
        Get-ChildItem -File -Name | ForEach-Object { git add $_ }
        Get-ChildItem -Directory -Name | Where-Object { $_ -ne ".git" } | ForEach-Object { git add "$_/" }
        
        $status2 = git status --short 2>&1 | Out-String
        if ($status2 -and !$status2.Contains("fatal")) {
            git commit -m "Initial commit: Watch Online streaming platform"
            Write-Host "Files committed successfully!" -ForegroundColor Green
        }
    } else {
        Write-Host "No files to commit. Repository may already be set up." -ForegroundColor Yellow
    }
}

# Add remote if it doesn't exist
Write-Host ""
Write-Host "Setting up GitHub remote..." -ForegroundColor Yellow
$remote = git remote get-url origin 2>&1
if ($LASTEXITCODE -ne 0) {
    git remote add origin https://github.com/OhadLavi/WatchOnline.git
    Write-Host "Remote 'origin' added: https://github.com/OhadLavi/WatchOnline.git" -ForegroundColor Green
} else {
    Write-Host "Remote already exists: $remote" -ForegroundColor Cyan
}

# Rename branch to main
Write-Host ""
Write-Host "Renaming branch to 'main'..." -ForegroundColor Yellow
git branch -M main

Write-Host ""
Write-Host "Repository is ready! To push to GitHub, run:" -ForegroundColor Green
Write-Host "git push -u origin main" -ForegroundColor Cyan

Write-Host ""
Write-Host "Press any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

