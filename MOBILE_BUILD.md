# Mobile App Build & Deploy Guide

## 🎯 Quick Mobile Setup

### Android (Windows/Mac/Linux)

```bash
# 1. Check Android SDK
flutter doctor -v

# 2. Start Android emulator or connect device
# Emulator: Open Android Studio → AVD Manager → Start emulator
# Or connect physical device via USB

# 3. Install dependencies
flutter pub get

# 4. Run app on emulator
flutter run -d android

# 5. Build release APK
flutter build apk --release
# Output: build/app/outputs/flutter-apk/app-release.apk
```

### iOS (macOS only)

```bash
# 1. Install iOS dependencies
cd ios && pod install && cd ..

# 2. Start iOS simulator
open -a Simulator

# 3. Run app on simulator
flutter run -d ios

# 4. Build release IPA
flutter build ios --release
# Output: build/ios/iphoneos/Runner.app
```

## 📱 Device Testing

### Android Device

```bash
# Enable USB Debugging on phone:
# Settings → Developer Options → USB Debugging (ON)

# Connect via USB cable
flutter devices  # Should list your phone

# Install & run
flutter run

# Or install APK directly
adb install -r build/app/outputs/flutter-apk/app-debug.apk
```

### iOS Device

```bash
# Connect iPhone via USB
flutter devices  # Should list your device

# Run
flutter run

# Or use Xcode
open ios/Runner.xcworkspace
# Select device and press Run (▶)
```

## 🚀 Build for Store Submission

### Android → Google Play Store

**Step 1: Create Release Keystore**
```bash
keytool -genkey -v -keystore release.keystore \
  -keyalg RSA -keysize 2048 -validity 10000 -alias release
```

**Step 2: Build Release APK**
```bash
flutter build apk --release
```

**Step 3: Create Google Play Account**
- Go to [play.google.com/apps/publish](https://play.google.com/apps/publish)
- Pay $25 registration fee
- Create new app

**Step 4: Upload APK**
- Navigate to "Release" → "Create Release"
- Upload `build/app/outputs/flutter-apk/app-release.apk`
- Fill in store listing details

**Step 5: Submit for Review**
- Add app descriptions, screenshots, privacy policy
- Submit → Wait 24-48 hours for review

### iOS → App Store

**Step 1: Create Developer Account**
- Go to [developer.apple.com](https://developer.apple.com)
- Pay $99/year
- Create App ID: `com.example.onlineSyllabus`

**Step 2: Create Certificates & Provisioning**
- In Developer Portal, create:
  - Development Certificate
  - Distribution Certificate
  - Provisioning Profiles

**Step 3: Build & Archive**
```bash
flutter build ios --release

# Open Xcode to archive
open ios/Runner.xcworkspace
```

**Step 4: Export for App Store**
- In Xcode: Product → Archive
- Export using "App Store Connect"

**Step 5: Upload to App Store**
- Use Transporter app (free from Mac App Store)
- Select the exported IPA
- Click "Deliver"

**Step 6: Submit for Review**
- Go to [appstoreconnect.apple.com](https://appstoreconnect.apple.com)
- Fill app details, privacy policy, screenshots
- Click "Submit for Review" → Wait 24-48 hours

## 🎨 App Store Assets

Both Android and iOS require:
- **App Icon**: 1024x1024 PNG (no rounded corners)
- **Screenshots**: 
  - Android: 1080x1920 (5-8 screenshots)
  - iOS: 1290x2796 (5-8 screenshots)
- **Description**: 80 characters
- **Full Description**: 4000 characters
- **Privacy Policy**: URL to your privacy policy
- **Support Email**: Your contact email

## 🔐 Signing & Certificates

### Android
- **Keystore**: Single file (`release.keystore`) holds all keys
- **Key Password**: Protects the key
- **Store Password**: Protects the keystore
- **Keep safe**: Never commit to git, store securely

### iOS
- **Team ID**: Apple Developer Team
- **Bundle ID**: Matches Info.plist (e.g., `com.example.onlineSyllabus`)
- **Certificates**: Xcode manages automatically
- **Provisioning Profiles**: Downloaded from Developer Portal

## 🧪 Pre-Release Checklist

- [ ] Run on physical device (Android & iOS)
- [ ] Test all features (navigation, forms, data persistence)
- [ ] Check offline mode works
- [ ] Verify Firebase integration (if enabled)
- [ ] Test app lifecycle (close/reopen, background/foreground)
- [ ] Check battery usage & memory leaks
- [ ] Test on slow network (Device → Throttle)
- [ ] Verify permissions requested (camera, storage, etc.)
- [ ] Review privacy policy & terms
- [ ] Update version number in `pubspec.yaml`
- [ ] Run `flutter analyze` for code quality
- [ ] Create app screenshots for store
- [ ] Write compelling app description

## 📊 Version Management

Edit `pubspec.yaml`:
```yaml
version: 1.0.0+1
#        ↑         ↑
#        |         └─ Build number (Android)
#        └─ Version string (visible to users)
```

For releases:
- `1.0.0+1` → First release
- `1.0.1+2` → Bugfix
- `1.1.0+3` → Minor feature
- `2.0.0+4` → Major update

## 🔗 Useful Links

- [Android App Bundle](https://developer.android.com/guide/app-bundle)
- [Google Play Console](https://play.google.com/console)
- [App Store Connect](https://appstoreconnect.apple.com)
- [iOS App Distribution](https://developer.apple.com/ios/distribution/)
- [Flutter Android Build Docs](https://flutter.dev/docs/deployment/android)
- [Flutter iOS Build Docs](https://flutter.dev/docs/deployment/ios)

## ❓ Troubleshooting

**"Failed to build iOS app"**
```bash
cd ios && pod install && cd ..
flutter clean
flutter pub get
```

**"Emulator won't start"**
```bash
# Force cold boot
emulator -avd YourEmulatorName -cold-boot

# List available emulators
emulator -list-avds
```

**"Code signing required"**
- iOS: Ensure certificates are installed
- Android: Check keystore password and path

**"App crashes on launch"**
- Check device logs: `flutter logs`
- Verify Firebase setup
- Check permissions in manifest/plist

---

**Ready to ship! 🚀 Good luck on the stores!**
