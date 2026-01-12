#!/bin/bash

# Script untuk download SauceLabs Demo App
# https://github.com/saucelabs/my-demo-app-rn

APP_DIR="../apps"
APP_URL="https://github.com/saucelabs/my-demo-app-rn/releases/download/v1.3.0/Android-MyDemoAppRN.1.3.0.build-244.apk"
APP_NAME="Android-MyDemoAppRN.1.3.0.build-244.apk"

echo "=========================================="
echo "  SauceLabs Demo App Downloader"
echo "=========================================="

# Buat folder apps jika belum ada
mkdir -p "$APP_DIR"

# Check apakah file sudah ada
if [ -f "$APP_DIR/$APP_NAME" ]; then
    echo "✓ App sudah tersedia di: $APP_DIR/$APP_NAME"
    exit 0
fi

echo "⬇ Downloading SauceLabs Demo App..."
echo "  URL: $APP_URL"

# Download menggunakan curl
curl -L -o "$APP_DIR/$APP_NAME" "$APP_URL"

if [ $? -eq 0 ]; then
    echo "✓ Download berhasil!"
    echo "  Lokasi: $APP_DIR/$APP_NAME"
else
    echo "✗ Download gagal. Silakan download manual dari:"
    echo "  $APP_URL"
    exit 1
fi

echo ""
echo "=========================================="
echo "  Download Complete!"
echo "=========================================="
