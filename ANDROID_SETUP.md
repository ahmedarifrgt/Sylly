# Android Build Configuration for Sylly App

## Android Setup Steps

### 1. Verify Android SDK
```bash
flutter doctor -v
```
Ensure "Android toolchain" shows ✓

### 2. Configure App Details

Edit `android/app/build.gradle`:
```gradle
android {
    compileSdkVersion 34

    defaultConfig {
        applicationId "com.example.online_syllabus"  # Change to your package name
        minSdkVersion 21                              # Minimum Android 5.0
        targetSdkVersion 34
        versionCode 1
        versionName "1.0.0"
    }

    signingConfigs {
        release {
            keyAlias 'release'
            keyPassword 'YOUR_KEY_PASSWORD'
            storeFile file('release.keystore')
            storePassword 'YOUR_STORE_PASSWORD'
        }
    }

    buildTypes {
        release {
            signingConfig signingConfigs.release
        }
    }
}
```

### 3. Create Release Keystore

```bash
# Generate keystore (run once and save safely)
keytool -genkey -v -keystore release.keystore -keyalg RSA -keysize 2048 -validity 10000 -alias release

# Move to android/app/ folder
move release.keystore android\app\
```

### 4. Configure Permissions

Edit `android/app/src/main/AndroidManifest.xml`:
```xml
<manifest ...>
    <uses-permission android:name="android.permission.INTERNET" />
    <uses-permission android:name="android.permission.CAMERA" />  <!-- If needed -->
    <uses-permission android:name="android.permission.READ_EXTERNAL_STORAGE" />  <!-- If needed -->
    
    <application ...>
        <!-- App configuration -->
    </application>
</manifest>
```

### 5. Update App Name & Icon

**App Name:**
Edit `android/app/src/main/AndroidManifest.xml`:
```xml
<application
    android:label="Sylly"
    ...>
```

**App Icon:**
Replace `android/app/src/main/res/mipmap-*/ic_launcher.png` with your icon (192x192 for mdpi, 384x384 for xxxhdpi)

### 6. Build APK

```bash
# Debug build (for testing)
flutter build apk --debug

# Release build (for Play Store)
flutter build apk --release
```

Output: `build/app/outputs/flutter-apk/app-release.apk`

### 7. Install & Run

```bash
# Install APK on device/emulator
flutter install

# Or direct run
flutter run -d android
```

## Firebase Setup for Android

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Create/select your project
3. Add Android app:
   - Package name: `com.example.online_syllabus` (from build.gradle)
   - SHA-1 certificate: Get from:
     ```bash
     keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey
     ```
   - Download `google-services.json`
   - Place in `android/app/`

4. Run FlutterFire setup:
```bash
flutterfire configure --platforms android
```

## Google Play Store Submission

1. **Create Google Play Account**: [play.google.com/apps/publish](https://play.google.com/apps/publish)
2. **Create Release**: Fill app info, descriptions, screenshots
3. **Upload APK**: Use release APK built above
4. **Review & Publish**: Wait for review (~24 hours)

## Testing on Real Device

```bash
# Enable USB debugging on phone
# Connect via USB cable
flutter devices  # Should show your device
flutter run      # Install and run
```

---

See `ANDROID_DETAILED.md` for advanced configuration.
