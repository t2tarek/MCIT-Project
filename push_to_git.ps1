# Check if .git directory exists
if (!(Test-Path .git)) {
    Write-Host "Initializing git repository..."
    git init
}

# Check if origin remote exists
$remote = git remote get-url origin 2>$null
if ($null -eq $remote) {
    Write-Host "Adding remote origin..."
    git remote add origin git@github.com:t2tarek/MCIT-Project.git
} else {
    Write-Host "Updating remote origin..."
    git remote set-url origin git@github.com:t2tarek/MCIT-Project.git
}

# Add all files
Write-Host "Staging files..."
git add .

# Commit changes
Write-Host "Committing changes..."
git commit -m "Initial commit or update from Antigravity"

# Ensure branch is main
Write-Host "Setting branch to main..."
git branch -M main

# Push to origin
Write-Host "Pushing to GitHub..."
git push -u origin main
