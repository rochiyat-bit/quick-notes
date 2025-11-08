# 🔨 Quick Note - Build & Run Guide

Complete guide to building and running the Quick Note application from source.

## Table of Contents

1. [Prerequisites](#prerequisites)
2. [Initial Setup](#initial-setup)
3. [Generate Required Files](#generate-required-files)
4. [Google Cloud Setup](#google-cloud-setup)
5. [Running the App](#running-the-app)
6. [Building for Release](#building-for-release)
7. [Troubleshooting](#troubleshooting)

---

## Prerequisites

### Required Software

1. **Flutter SDK** (3.0.0 or higher)
   ```bash
   # Verify installation
   flutter --version
   ```
   Download from: https://flutter.dev/docs/get-started/install

2. **Dart SDK** (3.0.0 or higher)
   - Included with Flutter SDK

3. **Git**
   ```bash
   git --version
   ```

4. **Android Studio** (for Android development)
   - Download from: https://developer.android.com/studio
   - Install Android SDK
   - Install Android Emulator

5. **Xcode** (for iOS development, macOS only)
   - Download from Mac App Store
   - Install Command Line Tools

6. **VS Code** or **Android Studio** (recommended IDEs)
   - Flutter plugin
   - Dart plugin

### Verify Flutter Installation

```bash
flutter doctor -v
```

Fix any issues reported by Flutter Doctor before proceeding.

---

## Initial Setup

### 1. Clone the Repository

```bash
git clone https://github.com/rochiyat-bit/quick-notes.git
cd quick-notes
```

### 2. Install Dependencies

```bash
flutter pub get
```

This will download all required packages listed in `pubspec.yaml`.

### 3. Verify Project Structure

Ensure your project structure looks like this:

```
quick-notes/
├── android/
├── ios/
├── lib/
│   ├── core/
│   ├── features/
│   └── main.dart
├── test/
├── pubspec.yaml
├── README.md
└── ...
```

---

## Generate Required Files

The app uses code generation for Hive adapters and other boilerplate code.

### Run Build Runner

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

This will generate:
- `*.g.dart` files for Hive type adapters
- `*.freezed.dart` files (if using Freezed)
- `*.gr.dart` files (if using AutoRoute)

### Verify Generated Files

Check that these files were created:
- `lib/features/notes/data/models/note_model.g.dart`
- `lib/features/notes/data/models/category_model.g.dart`
- `lib/features/auth/data/models/user_model.g.dart`

---

## Google Cloud Setup

### Option 1: Quick Test (Without Google Integration)

You can run the app without Google Drive sync for initial testing:

1. The app will work in offline-only mode
2. All features except Google Sign In and sync will work
3. Skip to [Running the App](#running-the-app)

### Option 2: Full Setup (With Google Integration)

Follow the comprehensive guide in [GOOGLE_SETUP.md](GOOGLE_SETUP.md).

**Quick steps:**

1. **Create Google Cloud Project**
   - Go to https://console.cloud.google.com/
   - Create new project

2. **Enable Google Drive API**
   - Navigate to API Library
   - Search "Google Drive API"
   - Click Enable

3. **Configure OAuth Consent Screen**
   - Set app name, email, etc.
   - Add scopes for Drive API

4. **Create OAuth Credentials**
   - Android OAuth Client ID
   - iOS OAuth Client ID
   - Web Client ID (optional)

5. **Download Configuration Files**
   - `google-services.json` for Android
   - `GoogleService-Info.plist` for iOS

6. **Place Configuration Files**
   ```
   android/app/google-services.json
   ios/Runner/GoogleService-Info.plist
   ```

See [GOOGLE_SETUP.md](GOOGLE_SETUP.md) for detailed instructions.

---

## Running the App

### 1. Connect Device or Start Emulator

**Android:**
```bash
# List devices
flutter devices

# Start emulator
flutter emulators
flutter emulators --launch <emulator-id>
```

**iOS (macOS only):**
```bash
# List devices
flutter devices

# Start simulator
open -a Simulator
```

### 2. Run the App

**Run in debug mode:**
```bash
flutter run
```

**Run on specific device:**
```bash
flutter run -d <device-id>
```

**Run with hot reload:**
- Press `r` to hot reload
- Press `R` to hot restart
- Press `q` to quit

**Run in profile mode:**
```bash
flutter run --profile
```

**Run in release mode:**
```bash
flutter run --release
```

### 3. Verify App is Running

You should see:
- App launches successfully
- Bottom navigation with 4 tabs
- "No notes yet" empty state
- Floating action button

---

## Building for Release

### Android APK

**Build APK:**
```bash
flutter build apk --release
```

Output: `build/app/outputs/flutter-apk/app-release.apk`

**Build split APKs (recommended for Play Store):**
```bash
flutter build apk --split-per-abi --release
```

Outputs:
- `app-armeabi-v7a-release.apk` (32-bit ARM)
- `app-arm64-v8a-release.apk` (64-bit ARM)
- `app-x86_64-release.apk` (x86_64)

### Android App Bundle (AAB)

**Build AAB (required for Play Store):**
```bash
flutter build appbundle --release
```

Output: `build/app/outputs/bundle/release/app-release.aab`

### iOS

**Build iOS app:**
```bash
flutter build ios --release
```

**Build for App Store:**
```bash
flutter build ipa
```

Output: `build/ios/ipa/quick_note.ipa`

**Note:** iOS builds require:
- macOS
- Xcode
- Apple Developer Account
- Provisioning profiles and certificates

---

## Troubleshooting

### Common Issues

#### 1. "Waiting for another flutter command to release the startup lock"

**Solution:**
```bash
# Kill all Flutter processes
killall -9 dart

# Or delete lock file
rm ~/flutter/bin/cache/lockfile
```

#### 2. "CocoaPods not installed" (iOS)

**Solution:**
```bash
sudo gem install cocoapods
cd ios
pod install
cd ..
```

#### 3. "Build failed with an exception" (Android)

**Solution:**
```bash
# Clean build
flutter clean

# Get dependencies
flutter pub get

# Rebuild
flutter run
```

#### 4. "Gradle build failed"

**Solution:**
```bash
cd android
./gradlew clean
cd ..
flutter clean
flutter pub get
flutter run
```

#### 5. "MissingPluginException"

**Solution:**
```bash
flutter clean
flutter pub get
flutter run
# Full restart the app (don't use hot reload)
```

#### 6. Generated files not found

**Solution:**
```bash
flutter pub run build_runner clean
flutter pub run build_runner build --delete-conflicting-outputs
```

#### 7. "Could not find google-services.json"

**Solution:**
- Ensure file is in `android/app/google-services.json`
- Check file is not in `.gitignore`
- Verify JSON is valid

#### 8. "No Firebase App" error

**Solution:**
- Verify `google-services.json` is correct
- Clean and rebuild:
  ```bash
  flutter clean
  cd android && ./gradlew clean && cd ..
  flutter pub get
  flutter run
  ```

#### 9. iOS build fails with "Pods" error

**Solution:**
```bash
cd ios
rm -rf Pods Podfile.lock
pod deintegrate
pod install
cd ..
flutter clean
flutter run
```

#### 10. "Version conflict" error

**Solution:**
```bash
flutter pub upgrade
flutter pub get
flutter pub run build_runner build --delete-conflicting-outputs
```

---

## Development Tips

### Hot Reload

Use hot reload for quick iterations:
- Press `r` in terminal
- Or use IDE's hot reload button

### Logging

Enable verbose logging:
```bash
flutter run -v
```

### Performance Profiling

Run in profile mode:
```bash
flutter run --profile
```

Then use DevTools:
```bash
flutter pub global activate devtools
flutter pub global run devtools
```

### Code Quality

**Format code:**
```bash
dart format .
```

**Analyze code:**
```bash
flutter analyze
```

**Fix lint issues:**
```bash
dart fix --apply
```

### Testing

**Run all tests:**
```bash
flutter test
```

**Run specific test:**
```bash
flutter test test/core/utils/string_utils_test.dart
```

**Run tests with coverage:**
```bash
flutter test --coverage
genhtml coverage/lcov.info -o coverage/html
open coverage/html/index.html
```

---

## Build Optimization

### Reduce APK Size

1. **Enable code shrinking:**
   In `android/app/build.gradle`:
   ```gradle
   buildTypes {
       release {
           minifyEnabled true
           shrinkResources true
           proguardFiles getDefaultProguardFile('proguard-android-optimize.txt'), 'proguard-rules.pro'
       }
   }
   ```

2. **Use split APKs:**
   ```bash
   flutter build apk --split-per-abi
   ```

3. **Remove unused resources:**
   ```bash
   flutter build apk --target-platform android-arm64
   ```

### Improve Build Speed

1. **Enable multidex:**
   In `android/app/build.gradle`:
   ```gradle
   defaultConfig {
       multiDexEnabled true
   }
   ```

2. **Increase Gradle memory:**
   In `android/gradle.properties`:
   ```properties
   org.gradle.jvmargs=-Xmx4096m
   ```

3. **Use build cache:**
   ```bash
   flutter build apk --build-shared-library
   ```

---

## Environment-Specific Builds

### Development

```bash
flutter run --debug
```

### Staging

```bash
flutter run --profile
```

### Production

```bash
flutter run --release
```

---

## CI/CD Setup

### GitHub Actions

Create `.github/workflows/flutter.yml`:

```yaml
name: Flutter CI

on: [push, pull_request]

jobs:
  build:
    runs-on: ubuntu-latest

    steps:
      - uses: actions/checkout@v3
      - uses: subosito/flutter-action@v2
        with:
          flutter-version: '3.16.0'

      - run: flutter pub get
      - run: flutter pub run build_runner build --delete-conflicting-outputs
      - run: flutter analyze
      - run: flutter test
      - run: flutter build apk --release
```

---

## Next Steps

After successful build:

1. ✅ Test all features
2. ✅ Set up Google Cloud Console
3. ✅ Test Google Sign In
4. ✅ Test note sync
5. ✅ Run tests
6. ✅ Check for errors
7. ✅ Build release version
8. ✅ Submit to App Store / Play Store

---

## Support

If you encounter issues not covered here:

1. Check [README.md](README.md)
2. Check [GOOGLE_SETUP.md](GOOGLE_SETUP.md)
3. Check [ARCHITECTURE.md](ARCHITECTURE.md)
4. Search existing issues on GitHub
5. Create a new issue with:
   - Flutter version
   - OS version
   - Error messages
   - Steps to reproduce

---

**Happy Building! 🚀**

Last Updated: November 2024
