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
$status = git status --short
if ($status) {
    # Commit the files
    Write-Host "Creating initial commit..." -ForegroundColor Yellow
    git commit -m "Initial commit: Watch Online streaming platform"
    
    Write-Host ""
    Write-Host "Git repository initialized successfully!" -ForegroundColor Green
    Write-Host ""
    Write-Host "Next steps to publish to GitHub:" -ForegroundColor Yellow
    Write-Host "1. Create a new repository on GitHub at https://github.com/new" -ForegroundColor Cyan
    Write-Host "2. Run: git branch -M main" -ForegroundColor White
    Write-Host "3. Run: git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git" -ForegroundColor White
    Write-Host "4. Run: git push -u origin main" -ForegroundColor White
} else {
    Write-Host ""
    Write-Host "No files to commit. Repository may already be set up." -ForegroundColor Yellow
}

Write-Host ""
Write-Host "Press any key to exit..."
$null = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")

