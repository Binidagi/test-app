# sync-to-mobile.ps1
# Automates the sync between the React/Vite development and the Flutter mobile app assets.

$ErrorActionPreference = "Stop"

$rootPath = Resolve-Path "$PSScriptRoot\.."
$webDistPath = Join-Path $rootPath "dist"
$mobileAssetsPath = Join-Path $rootPath "mobile_app/assets/www"

Write-Host "--- Starting Sync to Mobile ---" -ForegroundColor Cyan

# 1. Run Web Build
Write-Host "Step 1: Building Web Application..." -ForegroundColor Yellow
Set-Location $rootPath
npm run build

# 2. Clear Build Assets in Mobile
Write-Host "Step 2: Clearing old mobile assets..." -ForegroundColor Yellow
if (Test-Path $mobileAssetsPath) {
    Remove-Item -Path "$mobileAssetsPath\*" -Recurse -Force
}
else {
    New-Item -ItemType Directory -Path $mobileAssetsPath -Force
}

# 3. Copy Assets
Write-Host "Step 3: Copying fresh build to mobile assets..." -ForegroundColor Yellow
Copy-Item -Path "$webDistPath\*" -Destination $mobileAssetsPath -Recurse -Force

Write-Host "--- Sync Completed Successfully ---" -ForegroundColor Green
Write-Host "You can now run 'flutter build apk' or 'flutter run' in the mobile_app directory."
