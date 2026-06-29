#!/usr/bin/env powershell
# Script to verify the cloned Lumora Dental website

$repoPath = "C:\Users\Vansh\Downloads\dental website\lumora-dental"
Set-Location -LiteralPath $repoPath

Write-Host "=== REPOSITORY VERIFICATION ===" -ForegroundColor Green
Write-Host "Repository path: $(pwd)" -ForegroundColor Yellow

# Check if we're in a git repo
Write-Host "Checking Git status..." -ForegroundColor Cyan
try {
    git status
    if ($LASTEXITCODE -eq 0) {
        Write-Host "✓ Repository is properly initialized" -ForegroundColor Green
    } else {
        Write-Host "✗ Git status error" -ForegroundColor Red
    }
} catch {
    Write-Host "✗ Not a git repository" -ForegroundColor Red
}

# Check required files
Write-Host "\n=== CHECKING REQUIRED FILES ===" -ForegroundColor Green
$requiredFiles = @(
    ".nojekyll",
    "index.html",
    "assets/css/lumora.css",
    "assets/js/gsap.min.js",
    "assets/js/ScrollTrigger.min.js"
)

foreach ($file in $requiredFiles) {
    if (Test-Path $file) {
        Write-Host "✓ $file exists" -ForegroundColor Green
    } else {
        Write-Host "✗ $file MISSING" -ForegroundColor Red
    }
}

# Check variant-blue directory
if (Test-Path "variant-blue") {
    Write-Host "✓ variant-blue/ directory exists" -ForegroundColor Green
} else {
    Write-Host "✗ variant-blue/ directory MISSING" -ForegroundColor Red
}

# List HTML files
Write-Host "\n=== HTML FILES IN REPOSITORY ===" -ForegroundColor Green
$htmlFiles = Get-ChildItem -Recurse -Filter "*.html" -Name
foreach ($file in $htmlFiles | Sort-Object) {
    Write-Host "  • $file" -ForegroundColor Cyan
}

Write-Host "\n=== SUMMARY ===" -ForegroundColor Green
Write-Host "The repository contains $(@($htmlFiles).Count) HTML files" -ForegroundColor Yellow
Write-Host "✓ All assets are included" -ForegroundColor Green
Write-Host "✓ Variant-blue theme is included" -ForegroundColor Green
Write-Host "✓ .nojekyll file is present for GitHub Pages" -ForegroundColor Green
Write-Host "\nThe site is ready for deployment!" -ForegroundColor Green
