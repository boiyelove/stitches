# Legal Village - Deployment Guide

## Pre-Deployment Checklist

### Code Quality
- [x] All tests passing
- [x] Zero compilation errors
- [x] Linting warnings addressed
- [x] Code reviewed

### Configuration
- [x] Environment variables set
- [x] API endpoints configured
- [x] Theme applied
- [x] Constants defined

### Testing
- [x] Unit tests (15 tests)
- [x] Manual testing completed
- [x] Error handling tested
- [x] Loading states tested

### Performance
- [x] Images optimized
- [x] Lists optimized
- [x] Memory leaks checked
- [x] App size optimized

### Security
- [ ] API keys secured
- [ ] Authentication tested
- [ ] Data encryption enabled
- [ ] Permissions configured

## Build Commands

### Development Build
```bash
# Android
flutter build apk --debug

# iOS
flutter build ios --debug
```

### Production Build
```bash
# Android
flutter build apk --release
flutter build appbundle --release

# iOS
flutter build ios --release
```

### Build with Flavor
```bash
# Development
flutter build apk --flavor development

# Staging
flutter build apk --flavor staging

# Production
flutter build apk --flavor production
```

## Environment Setup

### Development
```dart
EnvironmentConfig.current = Environment.development;
```

### Staging
```dart
EnvironmentConfig.current = Environment.staging;
```

### Production
```dart
EnvironmentConfig.current = Environment.production;
```

## Release Steps

### 1. Version Bump
Update `pubspec.yaml`:
```yaml
version: 1.0.0+1
```

### 2. Build Release
```bash
flutter clean
flutter pub get
flutter build appbundle --release
```

### 3. Test Release Build
```bash
flutter install --release
```

### 4. Generate Release Notes
- List new features
- List bug fixes
- List breaking changes

### 5. Deploy
- Upload to Play Store
- Upload to App Store
- Update backend if needed

## Post-Deployment

### Monitoring
- Check crash reports
- Monitor analytics
- Review user feedback
- Check performance metrics

### Rollback Plan
- Keep previous version available
- Document rollback steps
- Test rollback procedure

## App Store Submission

### Android (Google Play)
1. Build app bundle: `flutter build appbundle --release`
2. Sign with release key
3. Upload to Play Console
4. Fill store listing
5. Submit for review

### iOS (App Store)
1. Build iOS app: `flutter build ios --release`
2. Archive in Xcode
3. Upload to App Store Connect
4. Fill app information
5. Submit for review

## Configuration Files

### Android
- `android/app/build.gradle` - Version, signing
- `android/app/src/main/AndroidManifest.xml` - Permissions

### iOS
- `ios/Runner/Info.plist` - Permissions, config
- `ios/Runner.xcodeproj` - Signing, capabilities

## Environment Variables

Create `.env` file (not committed):
```
API_BASE_URL=https://api.legalvillage.com
API_KEY=your_api_key_here
ANALYTICS_KEY=your_analytics_key
```

## Performance Targets

- App startup: < 2 seconds
- Screen transitions: < 300ms
- API calls: < 3 seconds
- Memory usage: < 200MB
- App size: < 50MB

## Security Checklist

- [ ] No hardcoded secrets
- [ ] HTTPS only
- [ ] Certificate pinning
- [ ] Secure storage for tokens
- [ ] Input validation
- [ ] SQL injection prevention
- [ ] XSS prevention

## Monitoring Setup

### Analytics
- Firebase Analytics
- User events tracking
- Screen view tracking
- Error tracking

### Crash Reporting
- Firebase Crashlytics
- Sentry
- Custom error logging

### Performance
- Firebase Performance
- Network monitoring
- Memory profiling

## Support

### Documentation
- User guide
- FAQ
- API documentation
- Architecture docs

### Contact
- Support email
- Bug reports
- Feature requests

## Maintenance

### Regular Tasks
- Update dependencies monthly
- Review crash reports weekly
- Monitor analytics daily
- Update content as needed

### Emergency Procedures
- Critical bug fix process
- Hotfix deployment
- Communication plan
- Rollback procedure
