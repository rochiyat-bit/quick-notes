# 🔧 Google Cloud Console Setup Guide

This comprehensive guide will walk you through setting up Google Drive API integration for the Quick Note app.

## Table of Contents

1. [Prerequisites](#prerequisites)
2. [Step 1: Create Google Cloud Project](#step-1-create-google-cloud-project)
3. [Step 2: Enable Google Drive API](#step-2-enable-google-drive-api)
4. [Step 3: Configure OAuth Consent Screen](#step-3-configure-oauth-consent-screen)
5. [Step 4: Create OAuth 2.0 Credentials](#step-4-create-oauth-20-credentials)
6. [Step 5: Download Configuration Files](#step-5-download-configuration-files)
7. [Step 6: Configure Android](#step-6-configure-android)
8. [Step 7: Configure iOS](#step-7-configure-ios)
9. [Step 8: Add Test Users](#step-8-add-test-users)
10. [Troubleshooting](#troubleshooting)

---

## Prerequisites

Before starting, ensure you have:
- ✅ A Google account
- ✅ Flutter project created
- ✅ Basic understanding of OAuth 2.0
- ✅ Android Studio / Xcode (for platform-specific setup)

---

## Step 1: Create Google Cloud Project

### 1.1 Access Google Cloud Console

1. Go to [Google Cloud Console](https://console.cloud.google.com/)
2. Sign in with your Google account
3. Accept terms of service if prompted

### 1.2 Create New Project

1. Click the **project dropdown** at the top of the page
2. Click **"New Project"** button
3. Enter project details:
   - **Project name**: `quick-note-app` (or your preferred name)
   - **Organization**: Leave as default (No organization)
   - **Location**: Leave as default
4. Click **"Create"**
5. Wait for project creation (usually takes 10-30 seconds)
6. Once created, select the project from the dropdown

![Create Project](https://via.placeholder.com/800x400?text=Google+Cloud+Console+-+Create+Project)

---

## Step 2: Enable Google Drive API

### 2.1 Navigate to API Library

1. From the **left sidebar**, click **"APIs & Services"** → **"Library"**
2. Or search for "API Library" in the search bar

### 2.2 Enable Google Drive API

1. In the search box, type **"Google Drive API"**
2. Click on **"Google Drive API"** from the results
3. Click the **"Enable"** button
4. Wait for the API to be enabled (5-10 seconds)
5. You should see "API enabled" message

![Enable API](https://via.placeholder.com/800x400?text=Enable+Google+Drive+API)

### 2.3 Verify API is Enabled

1. Go to **"APIs & Services"** → **"Dashboard"**
2. You should see "Google Drive API" in the list of enabled APIs
3. Click on it to see usage statistics (will be 0 initially)

---

## Step 3: Configure OAuth Consent Screen

The OAuth consent screen is what users see when they sign in to your app.

### 3.1 Access OAuth Consent Screen

1. From the left sidebar, click **"APIs & Services"** → **"OAuth consent screen"**

### 3.2 Choose User Type

1. Select **"External"** (for testing with any Google account)
   - Choose "Internal" only if you have a Google Workspace account
2. Click **"Create"**

### 3.3 Fill in App Information

**Step 1: App Information**

1. **App name**: `Quick Note`
2. **User support email**: Select your email from dropdown
3. **App logo**: (Optional) Upload a 512x512 PNG logo
4. **Application home page**: (Optional) Your website URL
5. **Application privacy policy**: (Optional) Privacy policy URL
6. **Application terms of service**: (Optional) Terms URL

**Step 2: Developer Contact Information**

1. **Developer contact email**: Enter your email address
2. Click **"Save and Continue"**

![OAuth Consent](https://via.placeholder.com/800x400?text=OAuth+Consent+Screen+Configuration)

### 3.4 Add Scopes

1. Click **"Add or Remove Scopes"**
2. Search and select the following scopes:
   - `/auth/drive.appdata` - View and manage Google Drive app data
   - `/auth/drive.file` - View and manage files created by this app
3. Click **"Update"**
4. Click **"Save and Continue"**

### 3.5 Add Test Users (for External app)

1. Click **"Add Users"**
2. Enter email addresses of test users (including your own)
3. Click **"Add"**
4. Click **"Save and Continue"**

### 3.6 Review and Submit

1. Review all information
2. Click **"Back to Dashboard"**
3. Your consent screen is now configured!

---

## Step 4: Create OAuth 2.0 Credentials

### 4.1 Navigate to Credentials

1. From the left sidebar, click **"APIs & Services"** → **"Credentials"**

### 4.2 Create OAuth Client ID

1. Click **"+ Create Credentials"** button at the top
2. Select **"OAuth client ID"**

### 4.3 Configure for Android

1. **Application type**: Select **"Android"**
2. **Name**: `Quick Note Android`
3. **Package name**: `com.quicknote.app` (match your Android package name)
4. **SHA-1 certificate fingerprint**:

#### Get SHA-1 Fingerprint (Debug)

Open terminal and run:
```bash
# For macOS/Linux
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android

# For Windows
keytool -list -v -keystore "%USERPROFILE%\.android\debug.keystore" -alias androiddebugkey -storepass android -keypass android
```

Copy the **SHA-1** value and paste it in Google Console.

#### Get SHA-1 Fingerprint (Release)

```bash
keytool -list -v -keystore /path/to/your/release/keystore.jks
```

5. Click **"Create"**
6. Save the **Client ID** (you'll need this later)

### 4.4 Configure for iOS

1. Click **"+ Create Credentials"** → **"OAuth client ID"**
2. **Application type**: Select **"iOS"**
3. **Name**: `Quick Note iOS`
4. **Bundle ID**: `com.quicknote.app` (match your iOS bundle identifier)

Find your bundle ID in `ios/Runner.xcodeproj/project.pbxproj` or Xcode.

5. Click **"Create"**
6. Save the **Client ID** and **iOS URL scheme**

### 4.5 Create Web Client ID (Optional but Recommended)

Some Google Sign-In packages require a Web client ID.

1. Click **"+ Create Credentials"** → **"OAuth client ID"**
2. **Application type**: Select **"Web application"**
3. **Name**: `Quick Note Web Client`
4. **Authorized JavaScript origins**: (Leave empty for now)
5. **Authorized redirect URIs**: (Leave empty for now)
6. Click **"Create"**
7. **Important**: Save the **Client ID** and **Client Secret**

![OAuth Credentials](https://via.placeholder.com/800x400?text=OAuth+2.0+Client+IDs)

---

## Step 5: Download Configuration Files

### 5.1 Download google-services.json (Android)

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Click **"Add project"**
3. Select your Google Cloud project from the dropdown
4. Click **"Continue"**
5. Disable Google Analytics (optional)
6. Click **"Add Firebase"**

Once project is created:

1. Click on **Android icon** to add Android app
2. **Android package name**: `com.quicknote.app` (match your package)
3. **App nickname**: `Quick Note`
4. **Debug signing certificate SHA-1**: Paste your SHA-1 fingerprint
5. Click **"Register app"**
6. **Download google-services.json**
7. Click **"Continue"** and **"Finish"**

### 5.2 Download GoogleService-Info.plist (iOS)

1. In Firebase Console, click on **iOS icon**
2. **iOS bundle ID**: `com.quicknote.app` (match your bundle ID)
3. **App nickname**: `Quick Note`
4. **App Store ID**: (Leave empty)
5. Click **"Register app"**
6. **Download GoogleService-Info.plist**
7. Click **"Continue"** and **"Finish"**

---

## Step 6: Configure Android

### 6.1 Add google-services.json

1. Copy `google-services.json` to `android/app/` directory
   ```
   quick-notes/
   └── android/
       └── app/
           └── google-services.json  ← Place here
   ```

### 6.2 Update android/build.gradle

Add the Google services plugin:

```gradle
buildscript {
    repositories {
        google()
        mavenCentral()
    }
    dependencies {
        classpath 'com.android.tools.build:gradle:7.3.0'
        classpath 'com.google.gms:google-services:4.3.15'  // Add this line
    }
}
```

### 6.3 Update android/app/build.gradle

Add at the top of the file:
```gradle
apply plugin: 'com.android.application'
apply plugin: 'com.google.gms.google-services'  // Add this line
```

Add dependencies:
```gradle
dependencies {
    implementation 'com.google.android.gms:play-services-auth:20.7.0'
}
```

Update `minSdkVersion` to at least 21:
```gradle
defaultConfig {
    minSdkVersion 21  // Update this
}
```

### 6.4 Update AndroidManifest.xml

Add internet permission in `android/app/src/main/AndroidManifest.xml`:

```xml
<manifest xmlns:android="http://schemas.android.com/apk/res/android">
    <uses-permission android:name="android.permission.INTERNET"/>
    <uses-permission android:name="android.permission.RECORD_AUDIO"/>

    <application>
        <!-- Your existing code -->
    </application>
</manifest>
```

---

## Step 7: Configure iOS

### 7.1 Add GoogleService-Info.plist

1. Open Xcode
2. Right-click on `Runner` folder
3. Select **"Add Files to Runner..."**
4. Navigate to and select `GoogleService-Info.plist`
5. Ensure **"Copy items if needed"** is checked
6. Click **"Add"**

Or manually copy to:
```
quick-notes/
└── ios/
    └── Runner/
        └── GoogleService-Info.plist  ← Place here
```

### 7.2 Update Info.plist

Add URL scheme in `ios/Runner/Info.plist`:

```xml
<key>CFBundleURLTypes</key>
<array>
    <dict>
        <key>CFBundleTypeRole</key>
        <string>Editor</string>
        <key>CFBundleURLSchemes</key>
        <array>
            <!-- Replace with your REVERSED_CLIENT_ID from GoogleService-Info.plist -->
            <string>com.googleusercontent.apps.YOUR_CLIENT_ID</string>
        </array>
    </dict>
</array>

<key>NSMicrophoneUsageDescription</key>
<string>This app needs microphone access for voice notes</string>

<key>NSSpeechRecognitionUsageDescription</key>
<string>This app needs speech recognition for voice notes</string>
```

### 7.3 Update Minimum iOS Version

In `ios/Podfile`, set minimum iOS version to 12.0:

```ruby
platform :ios, '12.0'
```

### 7.4 Install Pods

```bash
cd ios
pod install
cd ..
```

---

## Step 8: Add Test Users

### 8.1 Add Test Users to OAuth Consent Screen

1. Go to **"APIs & Services"** → **"OAuth consent screen"**
2. Scroll down to **"Test users"**
3. Click **"+ Add Users"**
4. Enter email addresses (one per line):
   ```
   your.email@gmail.com
   tester1@gmail.com
   tester2@gmail.com
   ```
5. Click **"Save"**

**Note**: While your app is in testing mode, only these users can sign in.

### 8.2 Publishing Your App (Production)

To allow any Google user to sign in:

1. Go to **"OAuth consent screen"**
2. Click **"Publish App"**
3. Confirm publication
4. Your app will be reviewed by Google (can take 1-2 weeks)

---

## Troubleshooting

### Issue: "API not enabled" Error

**Solution**:
1. Go to **APIs & Services** → **Library**
2. Search for "Google Drive API"
3. Click **Enable**
4. Wait a few minutes for propagation

### Issue: "Invalid client ID" Error

**Solution**:
1. Verify package name/bundle ID matches exactly
2. Check SHA-1 fingerprint is correct
3. Regenerate google-services.json / GoogleService-Info.plist
4. Clean and rebuild project

### Issue: "Sign in failed" on Android

**Solution**:
1. Verify `google-services.json` is in `android/app/`
2. Check package name in:
   - `android/app/build.gradle`
   - Google Cloud Console
   - Firebase Console
3. All three must match exactly
4. Run `flutter clean && flutter pub get`

### Issue: "Sign in failed" on iOS

**Solution**:
1. Verify `GoogleService-Info.plist` is added to Xcode
2. Check bundle identifier matches
3. Verify URL scheme in Info.plist
4. Run `cd ios && pod install`

### Issue: "Access Not Configured" Error

**Solution**:
1. Google Drive API not enabled
2. Enable it in API Library
3. Wait 5-10 minutes for propagation

### Issue: "Insufficient Permissions" Error

**Solution**:
1. Check OAuth scopes in consent screen
2. Add required scopes:
   - `https://www.googleapis.com/auth/drive.appdata`
   - `https://www.googleapis.com/auth/drive.file`
3. Re-authenticate the app

### Issue: "Test user not added" Error

**Solution**:
1. Add your email to test users list
2. Or publish your app for production
3. Wait a few minutes after adding

---

## Verification Checklist

Before testing, verify:

- [ ] Google Cloud project created
- [ ] Google Drive API enabled
- [ ] OAuth consent screen configured
- [ ] OAuth 2.0 credentials created (Android + iOS)
- [ ] `google-services.json` downloaded and placed in `android/app/`
- [ ] `GoogleService-Info.plist` downloaded and added to Xcode
- [ ] Android package name matches everywhere
- [ ] iOS bundle ID matches everywhere
- [ ] SHA-1 fingerprint added
- [ ] Test users added (if in testing mode)
- [ ] `flutter clean && flutter pub get` executed
- [ ] Pods installed for iOS

---

## Quick Reference

### Important URLs

- **Google Cloud Console**: https://console.cloud.google.com/
- **Firebase Console**: https://console.firebase.google.com/
- **API Library**: https://console.cloud.google.com/apis/library
- **Credentials**: https://console.cloud.google.com/apis/credentials

### Required Scopes

```
https://www.googleapis.com/auth/drive.appdata
https://www.googleapis.com/auth/drive.file
```

### File Locations

```
android/app/google-services.json
ios/Runner/GoogleService-Info.plist
```

---

## Next Steps

After completing this setup:

1. Run the app: `flutter run`
2. Test Google Sign In
3. Test note creation
4. Test sync to Google Drive
5. Verify notes appear in Google Drive

---

## Support

If you encounter issues not covered here:

1. Check [Flutter Google Sign In docs](https://pub.dev/packages/google_sign_in)
2. Check [Google Drive API docs](https://developers.google.com/drive/api/guides/about-sdk)
3. Search [Stack Overflow](https://stackoverflow.com/questions/tagged/google-drive-api)
4. Create an issue on GitHub

---

**Last Updated**: November 2024
**Guide Version**: 1.0.0
