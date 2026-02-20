# Deployment Guide

## Overview
This guide covers deploying the Repairs maintenance management application to production environments.

## Prerequisites

### Development Environment
- Flutter SDK 3.9.0+
- Dart SDK 3.9.0+
- Android Studio / Xcode
- Git

### Production Requirements
- Backend API server
- Database server (PostgreSQL/MySQL)
- SSL certificate for HTTPS
- Cloud storage (optional)

## Pre-Deployment Checklist

### 1. Code Quality
- [ ] All tests passing (`flutter test`)
- [ ] No analyzer errors (`flutter analyze`)
- [ ] Code reviewed and approved
- [ ] Version number updated in `pubspec.yaml`

### 2. Configuration
- [ ] API base URL configured for production
- [ ] Database connection strings updated
- [ ] API keys and secrets secured
- [ ] Push notification credentials configured

### 3. Assets
- [ ] App icons generated for all platforms
- [ ] Splash screens configured
- [ ] Images optimized
- [ ] Fonts included

## Android Deployment

### 1. Generate Signing Key

```bash
keytool -genkey -v -keystore ~/repairs-key.jks -keyalg RSA -keysize 2048 -validity 10000 -alias repairs
```

### 2. Configure Signing

Create `android/key.properties`:
```properties
storePassword=<password>
keyPassword=<password>
keyAlias=repairs
storeFile=<path-to-key>/repairs-key.jks
```

Update `android/app/build.gradle.kts`:
```kotlin
android {
    signingConfigs {
        create("release") {
            storeFile = file(keystoreProperties["storeFile"] as String)
            storePassword = keystoreProperties["storePassword"] as String
            keyAlias = keystoreProperties["keyAlias"] as String
            keyPassword = keystoreProperties["keyPassword"] as String
        }
    }
    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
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

1. Create app in Google Play Console
2. Upload app bundle
3. Complete store listing
4. Set pricing and distribution
5. Submit for review

## iOS Deployment

### 1. Configure Xcode Project

Open `ios/Runner.xcworkspace` in Xcode:
- Set Bundle Identifier
- Configure signing team
- Set deployment target (iOS 12.0+)

### 2. Update Info.plist

Add required permissions:
```xml
<key>NSCameraUsageDescription</key>
<string>Camera access for scanning QR codes</string>
<key>NSPhotoLibraryUsageDescription</key>
<string>Photo library access for attachments</string>
```

### 3. Build Release IPA

```bash
flutter build ios --release
```

### 4. Archive and Upload

1. Open Xcode
2. Product → Archive
3. Distribute App → App Store Connect
4. Upload to App Store

### 5. Submit to App Store

1. Create app in App Store Connect
2. Complete app information
3. Add screenshots and description
4. Submit for review

## Backend Deployment

### 1. Database Setup

```sql
CREATE DATABASE repairs_production;
CREATE USER repairs_user WITH PASSWORD 'secure_password';
GRANT ALL PRIVILEGES ON DATABASE repairs_production TO repairs_user;
```

### 2. Environment Variables

```bash
export DATABASE_URL="postgresql://repairs_user:password@localhost/repairs_production"
export JWT_SECRET="your-secret-key"
export API_PORT=3000
export NODE_ENV=production
```

### 3. Deploy API Server

Using Docker:
```dockerfile
FROM node:18-alpine
WORKDIR /app
COPY package*.json ./
RUN npm ci --only=production
COPY . .
EXPOSE 3000
CMD ["node", "server.js"]
```

Build and run:
```bash
docker build -t repairs-api .
docker run -d -p 3000:3000 --env-file .env repairs-api
```

### 4. Configure Reverse Proxy (Nginx)

```nginx
server {
    listen 80;
    server_name api.example.com;
    
    location / {
        proxy_pass http://localhost:3000;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
    }
}
```

### 5. SSL Certificate (Let's Encrypt)

```bash
sudo certbot --nginx -d api.example.com
```

## Monitoring and Maintenance

### 1. Application Monitoring
- Set up error tracking (Sentry, Firebase Crashlytics)
- Monitor API response times
- Track user analytics

### 2. Database Backups
```bash
# Daily backup
pg_dump repairs_production > backup_$(date +%Y%m%d).sql

# Automated backup script
0 2 * * * /usr/local/bin/backup_database.sh
```

### 3. Log Management
- Centralized logging (ELK stack, CloudWatch)
- Log rotation
- Error alerting

### 4. Performance Monitoring
- API endpoint performance
- Database query optimization
- Mobile app performance metrics

## Rollback Procedure

### 1. Mobile App
- Keep previous version available in stores
- Communicate rollback to users
- Fix issues and redeploy

### 2. Backend API
```bash
# Revert to previous version
docker stop repairs-api
docker run -d -p 3000:3000 repairs-api:previous-version

# Restore database if needed
psql repairs_production < backup_previous.sql
```

## Security Checklist

- [ ] HTTPS enabled for all endpoints
- [ ] API keys stored securely
- [ ] Database credentials encrypted
- [ ] Input validation on all endpoints
- [ ] Rate limiting configured
- [ ] CORS properly configured
- [ ] SQL injection prevention
- [ ] XSS protection enabled

## Post-Deployment

### 1. Smoke Testing
- Test login/logout
- Create and view assets
- Create repair entries
- Test offline mode
- Verify notifications

### 2. Monitor Metrics
- App crashes
- API errors
- User engagement
- Performance metrics

### 3. User Communication
- Release notes
- Feature announcements
- Support documentation

## Troubleshooting

### Build Failures
```bash
# Clean build
flutter clean
flutter pub get
flutter build apk --release
```

### Signing Issues
- Verify key.properties path
- Check keystore password
- Ensure key alias matches

### API Connection Issues
- Verify base URL
- Check SSL certificate
- Test API endpoints manually

## Support

For deployment issues:
1. Check logs: `flutter logs`
2. Review build output
3. Consult Flutter documentation
4. Contact development team

## Version Control

### Tagging Releases
```bash
git tag -a v1.0.0 -m "Release version 1.0.0"
git push origin v1.0.0
```

### Branching Strategy
- `main` - Production releases
- `develop` - Development branch
- `feature/*` - Feature branches
- `hotfix/*` - Emergency fixes

## Continuous Integration

### GitHub Actions Example
```yaml
name: Build and Deploy
on:
  push:
    branches: [main]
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

## Conclusion

Follow this guide for successful deployment. Always test thoroughly before releasing to production.
