# Quick Reference Card - Firebase Setup

## 🚀 5-Minute Quick Start

### 1. Get SHA-1 Key
```bash
# Option A: Run app, sign up, tap menu → "Firebase SHA Keys"
# Option B: Use command line:
keytool -list -v -keystore %USERPROFILE%\.android\debug.keystore ^
  -alias androiddebugkey -storepass android -keypass android
# Look for: SHA1: AA:BB:CC:... → Remove colons
```

### 2. Add to Firebase
- Go: https://console.firebase.google.com
- Project: tija-app-797fe
- Settings (⚙️) → Your apps → Android app
- Add fingerprint → Paste SHA-1
- Download google-services.json → Replace at `android/app/`

### 3. Enable Auth
- Authentication → Sign-in method
- Enable: Email/Password ✅
- Enable: Google ✅

### 4. Run App
```bash
flutter clean
flutter pub get
flutter run
```

---

## 📋 File Locations

| File | Location |
|------|----------|
| Auth Service | `lib/core/services/auth_service.dart` |
| Riverpod Providers | `lib/core/providers/auth_provider.dart` |
| Login Screen | `lib/features/auth/login_screen.dart` |
| SHA Key Screen | `lib/features/auth/sha_key_screen.dart` |
| Home Page | `lib/features/home/home_page.dart` |
| Firebase Config | `lib/firebase_options.dart` |
| Android Config | `android/app/google-services.json` |
| Manifest | `android/app/src/main/AndroidManifest.xml` |

---

## 🔑 Firebase Project Details

```
Project ID:        tija-app-797fe
Project Number:    130602952110
Package Name:      com.tija.tijapp
Storage Bucket:    tija-app-797fe.firebasestorage.app
Google OAuth ID:   130602952110-es00ksnetdurqai32o1h0clv3dghv8d2.apps.googleusercontent.com
API Key:           AIzaSyBZ6pGdXSkRl__Gq2Q-vy18oe9N2tQN88g
```

---

## 🛠️ Common Commands

```bash
# Install dependencies
flutter pub get

# Clean and rebuild
flutter clean && flutter pub get && flutter run

# Get SHA-1 from debug keystore
keytool -list -v -keystore ~/.android/debug.keystore ^
  -alias androiddebugkey -storepass android -keypass android

# Run app in debug mode
flutter run

# Run app in release mode
flutter run --release
```

---

## 📱 Main Methods

### AuthService
```dart
// Email/Password
await authService.signUpWithEmail(email, password);
await authService.signInWithEmail(email, password);

// Google OAuth
await authService.signInWithGoogle();

// General
await authService.signOut();
await authService.getIdToken();
await authService.updateUserProfile(displayName: name);
```

### Riverpod Providers
```dart
// Watch auth state
final user = ref.watch(currentUserProvider);
final isAuth = ref.watch(isAuthenticatedProvider);
final authStream = ref.watch(authStateProvider);

// Get service
final authService = ref.read(authServiceProvider);
```

---

## 🎯 UI Screens

| Screen | Route | Purpose |
|--------|-------|---------|
| LoginScreen | / | Email/Password + Google login |
| SignUpScreen | /signup | Register new account |
| HomePage | /home | Protected user dashboard |
| ShaKeyScreen | /sha-keys | Display certificate fingerprints |

---

## ✅ Features Implemented

- [x] Email/Password Sign-Up
- [x] Email/Password Sign-In
- [x] Google OAuth Sign-In
- [x] Sign-Out
- [x] User Profile Management
- [x] SHA-1/SHA-256 Key Display
- [x] Auth State Persistence
- [x] Error Handling
- [x] Loading States
- [x] Auto-Login

---

## ⚠️ Troubleshooting

| Problem | Solution |
|---------|----------|
| Google Sign-In fails | Add SHA-1 to Firebase, download new google-services.json |
| App won't build | Run `flutter clean && flutter pub get` |
| SHA keys don't show | Ensure INTERNET permission in AndroidManifest.xml |
| Wrong package name | Update `applicationId` in android/app/build.gradle.kts |
| Firebase not initializing | Check google-services.json exists at android/app/ |

---

## 📚 Documentation

- **SETUP_INSTRUCTIONS.md** - Start here! Complete guide
- **FIREBASE_SETUP_GUIDE.md** - Detailed configuration
- **SHA_KEY_GUIDE.md** - SHA key generation
- **ARCHITECTURE.md** - System design
- **IMPLEMENTATION_SUMMARY.md** - Overview
- **CHECKLIST.md** - Verification steps

---

## 🔐 Security Checklist

- [x] Passwords never stored locally
- [x] Firebase handles encryption
- [x] HTTPS enforced
- [x] OAuth 2.0 for Google
- [x] Session tokens managed
- [ ] (Todo) reCAPTCHA for production
- [ ] (Todo) Firebase Security Rules
- [ ] (Todo) Rate limiting for login

---

## 📱 Device Testing

```bash
# List connected devices
flutter devices

# Run on specific device
flutter run -d <device_id>

# Run on emulator
flutter run -d emulator-5554

# Hot reload
r (in terminal while running)

# Hot restart
R (in terminal while running)
```

---

## 🎓 Key Concepts

**Firebase Auth** - Backend authentication  
**Google OAuth 2.0** - Third-party sign-in  
**SHA-1/SHA-256** - Certificate fingerprints  
**Riverpod** - State management  
**Platform Channels** - Flutter ↔ Native code  
**Method Channels** - Native method invocation  

---

## 📞 Firebase Console Links

- **Dashboard**: https://console.firebase.google.com
- **Project**: https://console.firebase.google.com/project/tija-app-797fe
- **Authentication**: https://console.firebase.google.com/project/tija-app-797fe/authentication
- **Google Cloud**: https://console.cloud.google.com

---

## ⏱️ Estimated Time

- Setup (first time): 15-30 minutes
- Testing: 5-10 minutes
- Troubleshooting: 5-15 minutes
- **Total: ~30-55 minutes**

---

## ✨ What's Next?

After setup is complete:
1. Add Firestore database
2. Add Cloud Storage
3. Add custom user profiles
4. Add phone authentication
5. Add push notifications

---

**Version:** 1.0  
**Last Updated:** January 2025  
**Firebase Project:** tija-app-797fe  
**Framework:** Flutter 3.10+  

