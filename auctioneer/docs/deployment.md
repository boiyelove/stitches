# Deployment Guide

## Overview
This guide covers the deployment process for the Auctioneer mobile app on Android and iOS platforms.

## Prerequisites

### Development Environment
- Flutter SDK 3.0+
- Dart SDK 3.0+
- Android Studio (for Android)
- Xcode (for iOS, macOS only)
- Git

### Accounts Required
- Google Play Console account (Android)
- Apple Developer account (iOS)

## Android Deployment

### 1. Configure App Signing

Create a keystore file:
```bash
keytool -genkey -v -keystore ~/auctioneer-key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias auctioneer
```

Create `android/key.properties`:
```properties
storePassword=<your-store-password>
keyPassword=<your-key-password>
keyAlias=auctioneer
storeFile=<path-to-keystore>/auctioneer-key.jks
```

### 2. Update Build Configuration

Edit `android/app/build.gradle`:
```gradle
android {
    defaultConfig {
        applicationId "com.boiyelove.auctioneer"
        minSdkVersion 21
        targetSdkVersion 33
        versionCode 1
        versionName "1.0.0"
    }

    signingConfigs {
        release {
            keyAlias keystoreProperties['keyAlias']
            keyPassword keystoreProperties['keyPassword']
            storeFile keystoreProperties['storeFile'] ? file(keystoreProperties['storeFile']) : null
            storePassword keystoreProperties['storePassword']
        }
    }

    buildTypes {
        release {
            signingConfig signingConfigs.release
            minifyEnabled true
            shrinkResources true
        }
    }
}
```

### 3. Build Release APK

```bash
flutter build apk --release
```

Output: `build/app/outputs/flutter-apk/app-release.apk`

### 4. Build App Bundle (Recommended)

```bash
flutter build appbundle --release
```

Output: `build/app/outputs/bundle/release/app-release.aab`

### 5. Upload to Google Play Console

1. Go to Google Play Console
2. Create new application
3. Fill in app details
4. Upload app bundle
5. Complete store listing
6. Submit for review

## iOS Deployment

### 1. Configure Xcode Project

Open `ios/Runner.xcworkspace` in Xcode:
- Set Bundle Identifier: `com.boiyelove.auctioneer`
- Set Version: `1.0.0`
- Set Build Number: `1`
- Configure signing with your Apple Developer account

### 2. Update Info.plist

Add required permissions in `ios/Runner/Info.plist`:
```xml
<key>NSPhotoLibraryUsageDescription</key>
<string>We need access to your photo library to upload auction images</string>
<key>NSCameraUsageDescription</key>
<string>We need access to your camera to take auction photos</string>
```

### 3. Build Release IPA

```bash
flutter build ios --release
```

### 4. Archive and Upload

1. Open Xcode
2. Product > Archive
3. Distribute App
4. Upload to App Store Connect
5. Complete app information
6. Submit for review

## Version Management

### Update Version

Edit `pubspec.yaml`:
```yaml
version: 1.0.0+1
```

Format: `major.minor.patch+buildNumber`

### Version History
- 1.0.0+1 - Initial release

## Pre-Deployment Checklist

### Code Quality
- [ ] All tests passing (`flutter test`)
- [ ] Zero analyzer errors (`flutter analyze`)
- [ ] Code reviewed
- [ ] No debug code or console logs

### Configuration
- [ ] App name configured
- [ ] App icon set
- [ ] Splash screen configured
- [ ] Bundle ID/Package name set
- [ ] Version number updated

### Testing
- [ ] Tested on multiple devices
- [ ] Tested on different screen sizes
- [ ] Tested all user flows
- [ ] Performance tested
- [ ] Memory leaks checked

### Assets
- [ ] All images optimized
- [ ] App icon (1024x1024)
- [ ] Feature graphic
- [ ] Screenshots (multiple devices)
- [ ] Privacy policy URL

### Store Listing
- [ ] App description written
- [ ] Keywords selected
- [ ] Category chosen
- [ ] Content rating completed
- [ ] Privacy policy added

## Post-Deployment

### Monitor
- Check crash reports
- Monitor user reviews
- Track analytics
- Monitor performance metrics

### Updates
- Fix critical bugs immediately
- Plan feature updates
- Respond to user feedback
- Regular maintenance releases

## Troubleshooting

### Common Issues

**Build fails with signing error**
- Verify keystore path
- Check key.properties file
- Ensure passwords are correct

**App crashes on startup**
- Check native dependencies
- Verify permissions
- Review crash logs

**Upload rejected**
- Review store guidelines
- Check content rating
- Verify metadata

## Environment Variables

For production deployment, configure:
- API base URL
- API keys
- Analytics keys
- Payment gateway keys

## Continuous Integration

### GitHub Actions Example

```yaml
name: Build and Deploy

on:
  push:
    tags:
      - 'v*'

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v2
      - uses: subosito/flutter-action@v2
      - run: flutter pub get
      - run: flutter test
      - run: flutter build apk --release
```

## Security

### Best Practices
- Never commit keystore files
- Use environment variables for secrets
- Enable ProGuard/R8 for Android
- Use HTTPS for all API calls
- Implement certificate pinning
- Validate all user inputs

## Support

For deployment issues:
1. Check Flutter documentation
2. Review platform-specific guides
3. Contact development team

## Resources

- [Flutter Deployment Guide](https://docs.flutter.dev/deployment)
- [Google Play Console](https://play.google.com/console)
- [App Store Connect](https://appstoreconnect.apple.com)
