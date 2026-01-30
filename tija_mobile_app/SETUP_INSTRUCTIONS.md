# Complete Firebase & Google Sign-In Setup Instructions

## 📋 Quick Summary

You now have:
- ✅ Firebase Authentication integrated
- ✅ Email/Password authentication
- ✅ Google Sign-In ready to be configured
- ✅ SHA-1 key generation
- ✅ User profile management
- ✅ Complete UI screens (Login, Sign-Up, Home)

## 🚀 Getting Started (5 Steps)

### Step 1: Install Dependencies

```bash
cd "c:\Users\Lenovo\Desktop\flutter pro\flutter_pro_test"
flutter pub get
```

### Step 2: Get Your SHA-1 Key

**Option A: Using the App (Recommended)**
1. Run: `flutter run`
2. Complete sign-up or login
3. Tap menu → "Firebase SHA Keys"
4. Copy the displayed SHA-1 key

**Option B: Using Command Line**
```bash
keytool -list -v -keystore %USERPROFILE%\.android\debug.keystore -alias androiddebugkey -storepass android -keypass android
```
Look for: `SHA1: XX:XX:XX:XX...`
Remove colons to get: `XXXXXXXX...`

### Step 3: Add SHA-1 to Firebase

1. **Open Firebase Console:**
   - Go to: https://console.firebase.google.com
   - Select: `tija-app-797fe` project

2. **Add SHA-1 Fingerprint:**
   - Click ⚙️ (Project Settings)
   - Go to "Your apps" section
   - Click your Android app
   - Scroll down to "SHA certificate fingerprints"
   - Click "Add fingerprint"
   - Paste: `XXXXXXXXXXXXXXXX...` (without colons)
   - Click "Save"

3. **Download Updated Config:**
   - Click "Download google-services.json"
   - Replace file at: `android/app/google-services.json`

### Step 4: Enable Authentication Methods

1. **In Firebase Console:**
   - Go to: Authentication > Sign-in method
   
2. **Enable Email/Password:**
   - Click "Email/Password"
   - Toggle "Enable"
   - Click "Save"

3. **Enable Google Sign-In:**
   - Click "Google"
   - Toggle "Enable"
   - Select a project support email
   - Click "Save"

### Step 5: Run the App

```bash
flutter clean
flutter pub get
flutter run
```

**Expected Flow:**
1. App starts → Shows Login Screen
2. Create account or sign in
3. Redirects to Home Page
4. Can see user info and access SHA Key screen

---

## 🔐 Firebase Project Details

**From your google-services.json:**
- **Project ID:** `tija-app-797fe`
- **Project Number:** `130602952110`
- **Package Name:** `com.tija.tijapp`
- **Storage Bucket:** `tija-app-797fe.firebasestorage.app`

**Google OAuth Client ID:**
```
130602952110-es00ksnetdurqai32o1h0clv3dghv8d2.apps.googleusercontent.com
```

---

## 📁 New Files Created

### Core Authentication
- `lib/core/services/auth_service.dart` - Authentication service
- `lib/core/providers/auth_provider.dart` - Riverpod state management
- `lib/core/utils/sha_key_helper.dart` - SHA key extraction

### UI Screens
- `lib/features/auth/login_screen.dart` - Login & Sign-up UI
- `lib/features/auth/sha_key_screen.dart` - SHA key display
- `lib/features/home/home_page.dart` - Updated home page

### Configuration
- `lib/firebase_options.dart` - Firebase initialization

### Documentation
- `FIREBASE_SETUP_GUIDE.md` - Complete setup guide
- `SHA_KEY_GUIDE.md` - SHA key generation guide

---

## 🔧 Updated Files

### Android Configuration
- `android/build.gradle.kts` - Added Google Services plugin
- `android/app/build.gradle.kts` - Added Firebase & Google Services
- `android/app/src/main/AndroidManifest.xml` - Added permissions
- `android/app/src/main/kotlin/MainActivity.kt` - SHA key method channel
- `pubspec.yaml` - Added Firebase dependencies

---

## 📚 Available Features

### Login Screen
- **Email/Password** - Traditional email login
- **Google Sign-In** - OAuth with Google
- **Error Handling** - User-friendly error messages
- **Loading States** - Visual feedback during auth

### Sign-Up Screen
- **Email Registration** - Create account with email
- **Password Validation** - Minimum 6 characters
- **Password Confirmation** - Ensure passwords match
- **Profile Setup** - Set display name

### Home Page
- **User Profile Display** - Shows user info
- **Sign-Out** - Logout functionality
- **SHA Key Viewer** - Access SHA keys from menu

### SHA Key Screen
- **Display SHA-1** - Certificate fingerprint
- **Display SHA-256** - Google Play signing key
- **Copy to Clipboard** - Easy copying
- **Firebase Setup Guide** - Step-by-step instructions

---

## 🧪 Testing Google Sign-In

### Prerequisites
- SHA-1 added to Firebase Console
- Google Sign-In enabled in Firebase
- google-services.json updated
- Internet connection available

### Test Steps
1. Run app: `flutter run`
2. On login screen, click "Sign in with Google"
3. Select Google account
4. Should see home page with user info
5. Info should show Google as provider

### Troubleshooting
- **Sign-in fails?** → Check SHA-1 in Firebase
- **Wrong package name?** → Update google-services.json
- **Still failing?** → Try: `flutter clean && flutter run`

---

## 🔑 Authentication Methods

### Method 1: Email/Password
```dart
final authService = ref.read(authServiceProvider);
await authService.signUpWithEmail('email@example.com', 'password123');
await authService.signInWithEmail('email@example.com', 'password123');
```

### Method 2: Google OAuth
```dart
final authService = ref.read(authServiceProvider);
await authService.signInWithGoogle();
```

### Method 3: State Management
```dart
// Watch auth state
final user = ref.watch(currentUserProvider);
final isAuth = ref.watch(isAuthenticatedProvider);

// Get auth stream
final authStream = ref.watch(authStateProvider);
```

---

## 📱 User Data Available After Login

```dart
final user = FirebaseAuth.instance.currentUser;

user?.displayName        // User's name
user?.email              // User's email
user?.photoURL           // Profile picture (Google)
user?.emailVerified      // Email verification status
user?.uid                // Unique Firebase ID
user?.providerData       // List of sign-in providers
user?.metadata           // Creation and last sign-in time
```

---

## ⚠️ Important Notes

### Security
- Never commit `google-services.json` with production keys
- Keep debug keystore location secret
- Rotate API keys regularly
- Use Firebase Security Rules for database

### Development vs Production
- Currently using debug keystore
- For release: Create release keystore & add its SHA-1
- Use Firebase console for any environment

### Common Issues

**Issue:** Google Sign-In button doesn't work
- **Solution:** Add SHA-1 to Firebase, then restart app

**Issue:** Authentication fails with "Configuration"
- **Solution:** Update google-services.json and rebuild

**Issue:** SHA keys not showing
- **Solution:** Run `flutter clean && flutter pub get && flutter run`

---

## 📞 Next Steps

After setup works:

1. **Add Firestore** - For user data storage
   ```yaml
   cloud_firestore: ^4.14.0
   ```

2. **Add Phone Auth** - SMS verification
   ```yaml
   # Already supported by Firebase Auth
   ```

3. **Add Profile Pictures** - Firebase Storage
   ```yaml
   firebase_storage: ^11.4.0
   ```

4. **Add Push Notifications** - FCM
   ```yaml
   firebase_messaging: ^14.7.0
   ```

---

## 📖 Documentation Files

1. **FIREBASE_SETUP_GUIDE.md** - Complete configuration details
2. **SHA_KEY_GUIDE.md** - SHA key generation methods
3. **This file** - Quick reference guide

---

## ✅ Verification Checklist

Before considering setup complete:

- [ ] Dependencies installed (`flutter pub get`)
- [ ] SHA-1 key obtained
- [ ] SHA-1 added to Firebase Console
- [ ] Google Sign-In enabled in Firebase
- [ ] google-services.json updated and placed correctly
- [ ] Email/Password auth enabled in Firebase
- [ ] App builds without errors (`flutter run`)
- [ ] Login screen displays correctly
- [ ] Can create account with email/password
- [ ] Can sign in with Google (after SHA-1 added)
- [ ] Redirects to home page after auth
- [ ] Can view user info on home page
- [ ] Can access SHA key screen from menu
- [ ] Can sign out and return to login

---

## 🆘 Support Resources

- [Firebase Documentation](https://firebase.flutter.dev/)
- [Firebase Console](https://console.firebase.google.com)
- [Google Cloud Console](https://console.cloud.google.com)
- [Flutter Firebase Guide](https://firebase.google.com/docs/flutter/setup)
- [Google Sign-In for Flutter](https://pub.dev/packages/google_sign_in)

---

## 📝 Notes

- Your project uses **Riverpod** for state management
- **Material Design 3** is used for UI
- **null-safety** is enforced throughout
- **Kotlin** is used for Android (not Java)

---

**Last Updated:** January 2025
**Firebase Project:** tija-app-797fe
**Flutter Version:** 3.10+

