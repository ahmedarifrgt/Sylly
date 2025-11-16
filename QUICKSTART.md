# Quick Start Guide - Sylly

## 🎯 5-Minute Setup

### Step 1: Install Flutter
```bash
# Download from https://flutter.dev/docs/get-started/install
# Then verify installation:
flutter --version
```

### Step 2: Clone and Install Dependencies
```bash
cd d:\CODE\online_syllabus
flutter pub get
```

### Step 3: Run the App
```bash
# Run on Chrome (web)
flutter run -d chrome

# Or on Windows desktop
flutter run -d windows

# Or on Android (if emulator is running)
flutter run
```

### Step 4: Test the Features
- Click **+** button → Add a Syllabus
- Click **Books** tile → Add a Book
- Click **Students** tile → Add a Student
- Check dashboard for live counts

## 🔐 Optional: Enable Firebase

### Prerequisites
- Firebase account (free at [firebase.google.com](https://firebase.google.com))

### Setup Steps
```bash
# 1. Install FlutterFire CLI
dart pub global activate flutterfire_cli

# 2. Configure Firebase (interactive)
flutterfire configure

# 3. Select your Firebase project
# 4. Choose platforms (web, windows, android, ios)
# 5. Firestore will be auto-enabled

# 6. Rebuild the app
flutter clean
flutter pub get
flutter run -d chrome
```

After setup, your data persists in Firestore automatically! ✨

## 🚀 Deploy to Web

```bash
# Build release
flutter build web --release

# Files are in build/web/
# Deploy to:
# - Firebase Hosting: firebase deploy
# - Vercel: vercel --prod
# - GitHub Pages: copy build/web/* to gh-pages branch
```

## 📊 Project Status

| Feature | Status | Notes |
|---------|--------|-------|
| Dashboard | ✅ Complete | Live stats, beautiful UI |
| Books Management | ✅ Complete | List, add, persistent storage |
| Student Management | ✅ Skeleton | List screen ready, add form needed |
| Syllabus Management | ✅ Complete | List, add, detail view |
| Online Classes | ✅ Skeleton | List screen ready, add form needed |
| Attendance | ✅ Skeleton | Model ready, UI needed |
| Firebase Firestore | ✅ Integrated | Optional, works without it |
| Material 3 Design | ✅ Complete | Gradient cards, modern theme |
| Offline Mode | ✅ Complete | In-memory fallback works |

## 🎨 Customization

### Change App Name
Edit `pubspec.yaml`:
```yaml
name: my_cool_app
description: My Educational App
```

### Change App Icon
Replace files in:
- Android: `android/app/src/main/res/mipmap-*/ic_launcher.png`
- iOS: `ios/Runner/Assets.xcassets/AppIcon.appiconset/`
- Windows: `windows/runner/resources/app_icon.ico`

### Change Colors
Edit `lib/utils/constants.dart`:
```dart
const Color kPrimaryColor = Color(0xFF0A73FF);  // Change me!
```

## ❓ Common Issues & Fixes

**Q: Chrome won't start**
```bash
flutter clean && flutter pub get && flutter run -d chrome
```

**Q: "No devices connected"**
```bash
flutter devices  # Check available devices
flutter run -d chrome  # Force Chrome
```

**Q: Firestore not syncing**
1. Verify `flutterfire configure` was run
2. Check Firebase Console → Firestore is enabled
3. Check security rules allow read/write

**Q: Hot reload not working**
```bash
# Restart with -v for verbose output
flutter run -v
```

## 📚 Next Steps

1. **Add Authentication**: Use `firebase_auth` for user login
2. **Improve Student/Class Forms**: Add required fields and validation
3. **Add Attendance Tracking**: Link students to classes
4. **Export to PDF**: Integrate `pdf` package for syllabus export
5. **Push Notifications**: Use `firebase_messaging` for class reminders
6. **Unit Tests**: Add tests in `test/` folder

## 🔗 Useful Links

- [Flutter Docs](https://flutter.dev/docs)
- [Firebase Console](https://console.firebase.google.com)
- [Material 3](https://m3.material.io)
- [Dart Packages](https://pub.dev)
- [FlutterFire Guide](https://firebase.flutter.dev)

## ✉️ Need Help?

1. Check the main `README.md` for detailed docs
2. Search [Stack Overflow](https://stackoverflow.com/questions/tagged/flutter)
3. Visit [Flutter Community Discord](https://discord.com/invite/flutterdev)

---

**You're all set! Happy coding! 🎉**
