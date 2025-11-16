# iOS Build Configuration for Sylly App

## iOS Setup Steps (macOS Required)

### 1. Verify iOS SDK
```bash
flutter doctor -v
```
Ensure "Xcode" and "iOS toolchain" show ✓

### 2. Install CocoaPods Dependencies

```bash
cd ios
pod repo update
pod install
cd ..
```

### 3. Configure App Details

Edit `ios/Runner/Info.plist`:
```xml
<dict>
  <key>CFBundleName</key>
  <string>Sylly</string>
    
    <key>CFBundleIdentifier</key>
    <string>com.example.onlineSyllabus</string>
    
    <key>CFBundleVersion</key>
    <string>1</string>
    
    <key>CFBundleShortVersionString</key>
    <string>1.0</string>
    
    <!-- Permissions -->
    <key>NSCameraUsageDescription</key>
    <string>Camera access for photo uploads</string>
    
    <key>NSPhotoLibraryUsageDescription</key>
    <string>Photo library access for image selection</string>
    
    <key>NSLocationWhenInUseUsageDescription</key>
    <string>Location access for class location tracking</string>
</dict>
```

### 4. Update App Icon & Splash

**App Icon:**
- Open `ios/Runner.xcworkspace` in Xcode
- Select `Runner` → `Assets.xcassets` → `AppIcon`
- Replace with your icon (1024x1024 PNG)

**Splash Screen:**
- Select `LaunchScreen.storyboard`
- Customize colors and logo

### 5. Firebase Setup for iOS

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Add iOS app:
   - Bundle ID: `com.example.onlineSyllabus` (from Info.plist)
   - Download `GoogleService-Info.plist`
   - Drag into Xcode under `Runner`
   - Ensure it's added to build target

3. Run FlutterFire setup:
```bash
flutterfire configure --platforms ios
```

### 6. Build for iOS Simulator

```bash
# List simulators
xcrun simctl list devices

# Build & run on default simulator
flutter run -d ios

# Or specific device
flutter run -d "iPhone 15 Pro"
```

### 7. Build Release IPA

```bash
# Clean build
flutter clean
flutter pub get

# Build IPA
flutter build ios --release

# Output: build/ios/iphoneos/Runner.app
```

### 8. Archive & Export for App Store

```bash
# Open Xcode
open ios/Runner.xcworkspace

# Or use command line
cd ios
xcodebuild -workspace Runner.xcworkspace \
  -scheme Runner \
  -configuration Release \
  -derivedDataPath build \
  -archivePath build/Runner.xcarchive \
  archive

cd ..
```

Then export from Xcode or use Transporter app.

## App Store Submission

1. **Create Apple Developer Account**: [developer.apple.com](https://developer.apple.com)
2. **Create App ID**: Unique identifier like `com.example.onlineSyllabus`
3. **Create App Certificate**: Sign your app
4. **Create App Store Connect Record**: Add app details, privacy policy, screenshots
5. **Build & Archive**: Use Xcode or command line above
6. **Upload**: Use Transporter or Xcode
7. **Submit for Review**: Wait ~24-48 hours

## Testing on Real Device

```bash
# Connect iPhone via USB
flutter devices  # Should show your device
flutter run      # Install and run
```

### Required Certificates

1. **Development Certificate** (for testing)
2. **Distribution Certificate** (for App Store)
3. **Provisioning Profile** (links certificate to app bundle)

Create in [Apple Developer Portal](https://developer.apple.com/account/resources/certificates)

## Code Signing

Xcode usually handles this automatically, but if issues arise:

1. Open `ios/Runner.xcworkspace`
2. Select `Runner` project
3. Go to `Signing & Capabilities`
4. Select your team
5. Ensure bundle ID matches

## Troubleshooting

**Pod install fails:**
```bash
cd ios
rm Podfile.lock
pod repo update
pod install
cd ..
```

**Simulator won't build:**
```bash
flutter clean
flutter pub get
flutter run -d ios
```

**App crashes on launch:**
- Check Console.app for logs
- Ensure GoogleService-Info.plist is added
- Verify Firebase setup is complete

---

See `IOS_DETAILED.md` for advanced configuration.
