#!/usr/bin/env bash
set -e

REPO="mohammed-imthiyaz/oneui-pixel-aura"
PKG_NAME="com.watchfacestudio.oneuipixelaura"
TMP_DIR="$(mktemp -d)"
APK_PATH="$TMP_DIR/$PKG_NAME.apk"

# Cleanup on exit
trap 'rm -rf "$TMP_DIR"' EXIT

echo "========================================="
echo "   ⌚ One UI Pixel Aura Watch Face       "
echo "        Installer for Wear OS            "
echo "========================================="

# 1. Verify ADB is installed
if ! command -v adb &> /dev/null; then
  echo "❌ Error: 'adb' is not installed or not in your PATH."
  echo "   Install it on Mac via: brew install android-platform-tools"
  exit 1
fi

# 2. Check for connected ADB devices
echo -n "🔍 Checking for connected devices... "
CONNECTED_DEVICE=$(adb devices | grep -w "device" | awk '{print $1}' | head -n 1)

if [ -z "$CONNECTED_DEVICE" ]; then
  echo "none detected."
  echo ""
  echo "👉 On your Galaxy Watch:"
  echo "   1. Settings > Developer options > Wireless debugging -> ON"
  echo "   2. Look at the IP address and Port (e.g. 192.168.1.50:5555)"
  echo ""
  read -p "Enter Watch IP:Port: " WATCH_TARGET
  echo "🔌 Connecting to $WATCH_TARGET..."
  adb connect "$WATCH_TARGET"
  
  # Verify connection
  CONNECTED_DEVICE=$(adb devices | grep -w "device" | awk '{print $1}' | head -n 1)
  if [ -z "$CONNECTED_DEVICE" ]; then
    echo "❌ Failed to connect to watch. Make sure you tapped 'Always allow' on watch screen."
    exit 1
  fi
else
  echo "found: $CONNECTED_DEVICE"
fi

# 3. Fetch latest release APK from GitHub
echo "⬇️  Fetching latest APK from GitHub Releases ($REPO)..."
LATEST_URL=$(curl -s "https://api.github.com/repos/$REPO/releases/latest" \
  | grep "browser_download_url.*apk" \
  | cut -d '"' -f 4)

if [ -z "$LATEST_URL" ]; then
  echo "⚠️  Could not find release asset via API. Falling back to default release URL..."
  LATEST_URL="https://github.com/$REPO/releases/latest/download/$PKG_NAME.apk"
fi

echo "📥 Downloading $PKG_NAME.apk..."
curl -L -f -o "$APK_PATH" "$LATEST_URL" --progress-bar

# 4. Sideload to Watch
echo "📦 Installing watch face on $CONNECTED_DEVICE..."
adb -s "$CONNECTED_DEVICE" install -r "$APK_PATH"

echo ""
echo "🎉 SUCCESS! One UI Pixel Aura is installed on your watch."
echo "👉 Long-press your watch face, tap 'Add watch face', and select it!"
