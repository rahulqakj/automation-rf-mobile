#!/bin/bash

# Script untuk mengecek environment setup
echo "=========================================="
echo "  Environment Check untuk Mobile Testing"
echo "=========================================="
echo ""

# Check Java
echo "1. Java Installation:"
if command -v java &> /dev/null; then
    java -version 2>&1 | head -n 1
    echo "   ✓ Java tersedia"
else
    echo "   ✗ Java tidak ditemukan. Silakan install JDK 11+"
fi
echo ""

# Check Android SDK
echo "2. Android SDK:"
if [ -n "$ANDROID_HOME" ]; then
    echo "   ANDROID_HOME: $ANDROID_HOME"
    echo "   ✓ ANDROID_HOME sudah di-set"
else
    echo "   ✗ ANDROID_HOME belum di-set"
    echo "   Tambahkan ke ~/.zshrc atau ~/.bashrc:"
    echo "   export ANDROID_HOME=\$HOME/Library/Android/sdk"
    echo "   export PATH=\$PATH:\$ANDROID_HOME/platform-tools"
fi
echo ""

# Check ADB
echo "3. ADB (Android Debug Bridge):"
if command -v adb &> /dev/null; then
    adb version | head -n 1
    echo "   ✓ ADB tersedia"
else
    echo "   ✗ ADB tidak ditemukan"
    echo "   Install via Android Studio atau:"
    echo "   brew install android-platform-tools"
fi
echo ""

# Check connected devices
echo "4. Connected Devices/Emulators:"
if command -v adb &> /dev/null; then
    devices=$(adb devices | grep -v "List" | grep -v "^$")
    if [ -n "$devices" ]; then
        echo "$devices"
        echo "   ✓ Device terdeteksi"
    else
        echo "   ✗ Tidak ada device yang terkoneksi"
        echo "   Jalankan emulator atau hubungkan device dengan USB debugging enabled"
    fi
else
    echo "   ✗ Tidak dapat mengecek - ADB tidak tersedia"
fi
echo ""

# Check Node.js (untuk Appium)
echo "5. Node.js:"
if command -v node &> /dev/null; then
    echo "   Version: $(node -v)"
    echo "   ✓ Node.js tersedia"
else
    echo "   ✗ Node.js tidak ditemukan"
    echo "   Install via: brew install node"
fi
echo ""

# Check Appium
echo "6. Appium Server:"
if command -v appium &> /dev/null; then
    echo "   Version: $(appium -v)"
    echo "   ✓ Appium tersedia"
else
    echo "   ✗ Appium tidak ditemukan"
    echo "   Install via: npm install -g appium"
fi
echo ""

# Check Appium Drivers
echo "7. Appium Drivers:"
if command -v appium &> /dev/null; then
    if appium driver list --installed 2>/dev/null | grep -q "uiautomator2"; then
        echo "   ✓ UiAutomator2 driver tersedia"
    else
        echo "   ✗ UiAutomator2 driver belum diinstall"
        echo "   Install via: appium driver install uiautomator2"
    fi
else
    echo "   ✗ Tidak dapat mengecek - Appium tidak tersedia"
fi
echo ""

# Check Python
echo "8. Python:"
if command -v python3 &> /dev/null; then
    echo "   Version: $(python3 --version)"
    echo "   ✓ Python tersedia"
else
    echo "   ✗ Python tidak ditemukan"
fi
echo ""

# Check Robot Framework
echo "9. Robot Framework:"
if command -v robot &> /dev/null; then
    echo "   Version: $(robot --version 2>&1)"
    echo "   ✓ Robot Framework tersedia"
else
    echo "   ✗ Robot Framework belum diinstall"
    echo "   Install via: pip install robotframework"
fi
echo ""

echo "=========================================="
echo "  Check Complete!"
echo "=========================================="
