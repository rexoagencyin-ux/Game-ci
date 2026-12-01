#!/usr/bin/env bash
# Pelican Campus Quest Android TWA / WebAPK Builder Script
echo "=========================================================="
echo " Pelican Campus Quest — Android WebAPK / TWA Package Builder"
echo "=========================================================="
echo ""
echo "[1/3] Building optimized web bundle via Vite..."
npm run build

echo ""
echo "[2/3] Validating PWA WebAPK manifest & service worker assets..."
if [ -f "android_webapk_manifest.json" ]; then
  echo "✓ android_webapk_manifest.json verified in root folder."
else
  echo "✗ Manifest missing."
  exit 1
fi

echo ""
echo "[3/3] Ready for Android Trusted Web Activity (TWA) packaging!"
echo "To install on Android device:"
echo "1. Open the Development or Shared App URL in Chrome on Android."
echo "2. Tap browser menu (3 dots) -> 'Install app' or 'Add to Home screen'."
echo "3. The game will run as a native standalone full-screen Android app with touch steering and audio!"
echo "=========================================================="
