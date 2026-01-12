# Mobile Automation Test - Robot Framework

Automated testing for Android mobile application using Robot Framework and Appium.

## Application Under Test

**SauceLabs My Demo App RN** - E-commerce demo application

## Prerequisites

- Java JDK 11+
- Android SDK with platform-tools
- Node.js (for Appium)
- Python 3.10+
- Android Emulator or physical device

## Installation

### 1. Python Dependencies

```bash
python3 -m venv venv
source venv/bin/activate
pip install -r requirements.txt
```

### 2. Appium Setup

```bash
npm install -g appium
appium driver install uiautomator2
```

### 3. Download APK

```bash
./scripts/download_app.sh
```

### 4. Environment Variables

Add to `~/.zshrc` or `~/.bashrc`:

```bash
export JAVA_HOME=/opt/homebrew/opt/openjdk
export ANDROID_HOME=$HOME/Library/Android/sdk
export ANDROID_SDK_ROOT=$HOME/Library/Android/sdk
export PATH=$JAVA_HOME/bin:$ANDROID_HOME/platform-tools:$ANDROID_HOME/emulator:$PATH
```

## Running Tests

### 1. Start Emulator

```bash
emulator -avd <avd_name> &
```

### 2. Start Appium Server

```bash
appium --relaxed-security &
```

### 3. Install APK

```bash
adb install apps/Android-MyDemoAppRN.1.3.0.build-244.apk
```

### 4. Execute Tests

```bash
source venv/bin/activate
robot --outputdir results tests/login_logout_test.robot
```

## Test Cases

### Login Tests

| Test ID | Description | Type |
|---------|-------------|------|
| TC_LOGIN_001 | Login with valid credentials | Positive |
| TC_LOGIN_002 | Login with invalid credentials | Negative |
| TC_LOGIN_003 | Login with empty username | Negative |
| TC_LOGIN_004 | Login with empty password | Negative |

### Logout Tests

| Test ID | Description | Type |
|---------|-------------|------|
| TC_LOGOUT_001 | Logout after successful login | Positive |

## Project Structure

```
automation-mobile-test/
├── apps/                       # APK files
├── scripts/
│   ├── check_setup.sh          # Setup verification script
│   └── download_app.sh         # APK download script
├── tests/
│   └── login_logout_test.robot # Test cases
├── results/                    # Test results (generated)
├── requirements.txt
└── README.md
```

## Test Results

After execution, reports are available at:
- `results/report.html` - Test report
- `results/log.html` - Detailed execution log

## Test Credentials

| Username | Password | Description |
|----------|----------|-------------|
| bob@example.com | 10203040 | Valid user |
| alice@example.com | 10203040 | Locked user |
