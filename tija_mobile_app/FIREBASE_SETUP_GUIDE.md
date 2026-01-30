# Firebase Authentication Setup Guide

## Overview
This guide will help you set up Firebase Authentication with Google Sign-In for your Flutter application.

## What's Been Configured

### 1. **Dependencies Added**
- `firebase_core: ^3.0.0` - Firebase core SDK
- `firebase_auth: ^5.0.0` - Firebase Authentication
- `google_sign_in: ^6.2.0` - Google Sign-In integration

### 2. **Files Created**

#### Authentication Service (`lib/core/services/auth_service.dart`)
- Singleton service for handling all authentication operations
- Methods:
  - `signInWithEmail()` - Email/password sign-in
  - `signUpWithEmail()` - Email/password registration
  - `signInWithGoogle()` - Google OAuth sign-in
  - `signOut()` - Sign out user
  - `getIdToken()` - Get Firebase ID token
  - `updateUserProfile()` - Update user display name and photo

#### Authentication Provider (`lib/core/providers/auth_provider.dart`)
- Riverpod providers for auth state management
- `authStateProvider` - Stream of authentication changes
- `currentUserProvider` - Current authenticated user
- `isAuthenticatedProvider` - Boolean check for authentication status

#### Login Screen (`lib/features/auth/login_screen.dart`)
- Email/password login UI
- Google Sign-In button
- Sign-up navigation
- Error handling and loading states

#### Sign-Up Screen (`lib/features/auth/login_screen.dart`)
- User registration with email/password
- Password confirmation validation
- Profile setup with display name
- Password strength validation

#### SHA Key Screen (`lib/features/auth/sha_key_screen.dart`)
- Display SHA-1 and SHA-256 keys
- Copy to clipboard functionality
- Step-by-step Firebase setup instructions

#### Firebase Options (`lib/firebase_options.dart`)
- Firebase project configuration
- Platform-specific initialization settings

#### SHA Key Helper (`lib/core/utils/sha_key_helper.dart`)
- Get device SHA-1 and SHA-256 keys via platform channel

### 3. **Android Configuration**

#### Updated `android/build.gradle.kts`
- Added Google Services Gradle plugin
- Version: 4.4.2

#### Updated `android/app/build.gradle.kts`
- Applied Google Services plugin
- Configured signing config

#### Updated `MainActivity.kt`
- Added method channel for SHA key extraction
- Methods:
  - `getSha1()` - Get SHA-1 certificate fingerprint
  - `getSha256()` - Get SHA-256 certificate fingerprint

#### Updated `AndroidManifest.xml`
- Added INTERNET permission
- Added ACCESS_NETWORK_STATE permission

## Setup Instructions

### Step 1: Update Package Name (If Using Custom)
The google-services.json already references `com.tija.tijapp`. If you want to change this:

1. Update package name in `android/app/build.gradle.kts`:
   ```kotlin
   applicationId = "com.example.flutter_pro_test"  // Change to your package name
   ```

2. Download new `google-services.json` from Firebase Console

3. Place it in `android/app/`

### Step 2: Get SHA-1 Key for Firebase

#### Method 1: Using the App
1. Run your app: `flutter run`
2. Navigate to the menu in Home screen
3. Tap "Firebase SHA Keys"
4. Copy the SHA-1 key displayed

#### Method 2: Using Command Line
```bash
# For debug keystore:
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android
```

### Step 3: Add SHA-1 to Firebase Console
1. Go to [Firebase Console](https://console.firebase.google.com)
2. Select project: `tija-app-797fe`
3. Go to **Project Settings** (gear icon)
4. Go to **"Your apps"** section
5. Click on your Android app
6. Scroll to **"SHA certificate fingerprints"**
7. Click **"Add fingerprint"**
8. Paste the SHA-1 key from Step 2
9. Click **"Save"**

### Step 4: Enable Authentication Methods

1. In Firebase Console, go to **Authentication**
2. Go to **Sign-in method** tab
3. Enable these providers:
   - **Email/Password** - Click enable
   - **Google** - Click enable and provide OAuth credentials

### Step 5: Google Sign-In Setup

1. Go to [Google Cloud Console](https://console.cloud.google.com)
2. Make sure you're in the `tija-app-797fe` project
3. Go to **APIs & Services** > **Credentials**
4. Create OAuth 2.0 Client ID for Android if not exists:
   - Application type: Android
   - Package name: `com.tija.tijapp` (or your custom package)
   - SHA-1 fingerprint: Paste the SHA-1 from Step 2

### Step 6: Run the App

```bash
# Get dependencies
flutter pub get

# Run the app
flutter run
```

## Features Implemented

### Authentication Features
✅ Email/Password Sign-Up
✅ Email/Password Sign-In
✅ Google OAuth Sign-In
✅ Sign-Out
✅ User Profile Management
✅ Auth State Persistence
✅ Auth State Listener (automatic navigation)

### UI Screens
✅ Login Screen
✅ Sign-Up Screen
✅ Home Screen (after login)
✅ SHA Key Display Screen
✅ User Profile Display

## Usage Example

```dart
// Sign in with email
final authService = ref.read(authServiceProvider);
final result = await authService.signInWithEmail(email, password);

// Sign in with Google
final result = await authService.signInWithGoogle();

// Sign out
await authService.signOut();

// Get current user
final user = ref.watch(currentUserProvider);
```

## Troubleshooting

### Google Sign-In Not Working
- Ensure SHA-1 is added to Firebase Console
- Check that Google Sign-In is enabled in Authentication
- Verify package name matches in google-services.json

### SHA Keys Not Loading
- Ensure INTERNET permission is added to AndroidManifest
- Check that method channel is properly implemented in MainActivity
- Try running: `flutter clean && flutter pub get && flutter run`

### Firebase Initialization Error
- Ensure google-services.json is in `android/app/`
- Run `flutter pub get` to fetch dependencies
- Restart the app after adding/updating google-services.json

## Security Notes

⚠️ **Important:**
- Never commit `google-services.json` with production credentials to public repositories
- Use Firebase Security Rules to protect database access
- Enable reCAPTCHA in Firebase Authentication for production
- Keep Firebase API keys rotated

## Next Steps

After setup, you can:
1. Add Firestore database
2. Add Cloud Storage
3. Implement custom user profiles
4. Add phone number authentication
5. Add additional OAuth providers (Facebook, Apple, etc.)

## API Keys Reference

From `google-services.json`:
- **Project ID**: tija-app-797fe
- **Project Number**: 130602952110
- **API Key**: AIzaSyBZ6pGdXSkRl__Gq2Q-vy18oe9N2tQN88g
- **Storage Bucket**: tija-app-797fe.firebasestorage.app

