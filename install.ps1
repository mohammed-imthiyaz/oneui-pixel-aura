# One UI Pixel Aura - Windows Installer for Galaxy Watch / Wear OS
$ErrorActionPreference = "Stop"

$Repo = "mohammed-imthiyaz/oneui-pixel-aura"
$PkgName = "com.watchfacestudio.oneuipixelaura"
$ApkUrl = "https://github.com/$Repo/releases/latest/download/$PkgName.apk"
$TempApk = "$env:TEMP\$PkgName.apk"

Write-Host "=========================================" -ForegroundColor Cyan
Write-Host "   ⌚ One UI Pixel Aura Watch Face       " -ForegroundColor Yellow
Write-Host "        Windows Installer (Wear OS)      " -ForegroundColor Yellow
Write-Host "=========================================" -ForegroundColor Cyan

# 1. Check if ADB is available
if (-not (Get-Command adb -ErrorAction SilentlyContinue)) {
    Write-Host "❌ Error: 'adb' was not found in your PATH." -ForegroundColor Red
    Write-Host "   Install ADB on Windows via winget:" -ForegroundColor Yellow
    Write-Host "   winget install Google.PlatformTools" -ForegroundColor Green
    exit 1
}

# 2. Check for connected devices
Write-Host "🔍 Checking for connected devices..." -NoNewline
$devices = adb devices | Where-Object { $_ -match "\bdevice\b" }

if (-not $devices) {
    Write-Host " none found." -ForegroundColor Yellow
    Write-Host ""
    Write-Host "👉 On your Galaxy Watch:" -ForegroundColor Cyan
    Write-Host "   1. Settings > Developer options > Wireless debugging -> ON"
    Write-Host "   2. Note the IP address and Port (e.g., 192.168.1.50:5555)"
    Write-Host ""
    $WatchTarget = Read-Host "Enter Watch IP:Port"
    
    Write-Host "🔌 Connecting to $WatchTarget..." -ForegroundColor Cyan
    adb connect $WatchTarget
    
    $devices = adb devices | Where-Object { $_ -match "\bdevice\b" }
    if (-not $devices) {
        Write-Host "❌ Could not connect to watch. Make sure you tapped 'Always allow' on watch." -ForegroundColor Red
        exit 1
    }
} else {
    Write-Host " device connected!" -ForegroundColor Green
}

# 3. Download APK from GitHub
Write-Host "⬇️  Downloading latest watch face APK..." -ForegroundColor Cyan
Invoke-WebRequest -Uri $ApkUrl -OutFile $TempApk -UseBasicParsing

# 4. Sideload APK
Write-Host "📦 Installing to your watch..." -ForegroundColor Cyan
adb install -r $TempApk

# Cleanup
Remove-Item -Path $TempApk -Force -ErrorAction SilentlyContinue

Write-Host ""
Write-Host "🎉 SUCCESS! One UI Pixel Aura is installed on your watch." -ForegroundColor Green
Write-Host "👉 Long-press your watch face, tap 'Add watch face', and select One UI Pixel Aura!" -ForegroundColor Yellow
