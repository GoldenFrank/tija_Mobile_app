# Authentication Flow Diagram & Architecture

## 📊 App Navigation Flow

```
┌─────────────────────────────────────────────────────────────┐
│                    App Starts                               │
│              (main.dart - Firebase Init)                    │
└────────────────────┬────────────────────────────────────────┘
                     │
                     ▼
         ┌───────────────────────┐
         │  Check Auth State     │
         │  (authStateProvider)  │
         └───────────┬───────────┘
                     │
        ┌────────────┴────────────┐
        │                         │
        ▼                         ▼
    [User Found]             [No User]
        │                         │
        ▼                         ▼
   ┌─────────────┐       ┌──────────────────┐
   │  Home Page  │       │   Login Screen   │
   │  (Protected)│       │  (Public Access) │
   └─────────────┘       └────────┬─────────┘
        │                         │
        │            ┌────────────┴────────────┐
        │            │                         │
        │            ▼                         ▼
        │        [Sign In]                [Sign Up]
        │            │                        │
        │    ┌───────┴──────┐          ┌──────┴─────┐
        │    │              │          │            │
        │    ▼              ▼          ▼            ▼
        │ [Email/Pass]  [Google]   [Email/Pass]  [Google]
        │    │              │          │            │
        │    └───────┬──────┘          └──────┬─────┘
        │            │                        │
        │            └────────┬───────────────┘
        │                     │
        │                     ▼
        │            ┌─────────────────┐
        │            │ Firebase Auth   │
        │            │    (Success)    │
        │            └────────┬────────┘
        │                     │
        └─────────────────────┘
                     │
                     ▼
         ┌───────────────────────┐
         │   Update Auth State   │
         │  (Triggers Provider)  │
         └───────────┬───────────┘
                     │
                     ▼
              ┌──────────────┐
              │  Home Page   │
              │  Loaded      │
              └──────────────┘
```

## 🏗️ Architecture Layers

```
┌──────────────────────────────────────────────────────────┐
│                   UI Layer (Presentation)                │
│  ┌──────────────┐  ┌──────────────┐  ┌─────────────┐   │
│  │ Login Screen │  │ Sign Up      │  │ Home Page   │   │
│  │              │  │ Screen       │  │             │   │
│  │ - Email/Pass │  │              │  │ - User Info │   │
│  │ - Google     │  │ - Email/Pass │  │ - SHA Keys  │   │
│  │ - Error Msg  │  │ - Validation │  │ - Logout    │   │
│  └──────────────┘  └──────────────┘  └─────────────┘   │
└────────────────┬─────────────────────────────────────────┘
                 │
┌────────────────▼─────────────────────────────────────────┐
│          State Management Layer (Riverpod)              │
│  ┌────────────────────────────────────────────────┐     │
│  │ authStateProvider (Stream<User?>)              │     │
│  │ ├─ Watches Firebase auth state                 │     │
│  │ ├─ Updates UI when user logs in/out           │     │
│  │ └─ Handles loading & errors                    │     │
│  │                                                 │     │
│  │ currentUserProvider (User?)                    │     │
│  │ ├─ Provides current user data                  │     │
│  │ ├─ Used in home page                          │     │
│  │ └─ Null when logged out                        │     │
│  │                                                 │     │
│  │ isAuthenticatedProvider (bool)                 │     │
│  │ ├─ Simple auth check                          │     │
│  │ ├─ Used for navigation decisions              │     │
│  │ └─ True if user != null                        │     │
│  └────────────────────────────────────────────────┘     │
└────────────────┬─────────────────────────────────────────┘
                 │
┌────────────────▼─────────────────────────────────────────┐
│              Service Layer (Business Logic)             │
│  ┌────────────────────────────────────────────────┐     │
│  │ AuthService (Singleton)                        │     │
│  │ ├─ signInWithEmail(email, password)           │     │
│  │ ├─ signUpWithEmail(email, password)           │     │
│  │ ├─ signInWithGoogle()                         │     │
│  │ ├─ signOut()                                  │     │
│  │ ├─ getIdToken()                               │     │
│  │ └─ updateUserProfile()                        │     │
│  │                                                 │     │
│  │ ShaKeyHelper                                   │     │
│  │ ├─ getSha1()                                  │     │
│  │ └─ getSha256()                                │     │
│  └────────────────────────────────────────────────┘     │
└────────────────┬─────────────────────────────────────────┘
                 │
┌────────────────▼─────────────────────────────────────────┐
│           Data & External Services Layer                │
│  ┌────────────────────────────────────────────────┐     │
│  │ Firebase Authentication                        │     │
│  │ ├─ Email/Password provider                    │     │
│  │ ├─ Google OAuth provider                      │     │
│  │ ├─ Token management                          │     │
│  │ └─ User data persistence                      │     │
│  │                                                 │     │
│  │ Google Sign-In SDK                            │     │
│  │ └─ OAuth flow handling                        │     │
│  │                                                 │     │
│  │ Android Platform Channel                      │     │
│  │ └─ SHA key extraction via native code         │     │
│  └────────────────────────────────────────────────┘     │
└────────────────────────────────────────────────────────────┘
```

## 🔄 Google Sign-In Flow (Detailed)

```
User clicks "Sign in with Google"
         │
         ▼
   ┌──────────────────┐
   │ GoogleSignIn SDK │
   │  Opens dialog    │
   └────────┬─────────┘
            │
            ▼
   ┌──────────────────┐
   │ Google Account   │
   │ Selection        │
   └────────┬─────────┘
            │
            ▼
   ┌──────────────────┐
   │ User selects     │
   │ Google account   │
   └────────┬─────────┘
            │
            ▼
   ┌──────────────────────────────────┐
   │ Google returns:                  │
   │ - accessToken                    │
   │ - idToken                        │
   │ - userInfo (email, name, photo)  │
   └────────┬─────────────────────────┘
            │
            ▼
   ┌──────────────────────────────────┐
   │ Create Firebase Credential:      │
   │ GoogleAuthProvider.credential(   │
   │   accessToken: token,            │
   │   idToken: idToken               │
   │ )                                │
   └────────┬─────────────────────────┘
            │
            ▼
   ┌──────────────────────────────────┐
   │ Firebase Auth:                   │
   │ signInWithCredential(credential) │
   └────────┬─────────────────────────┘
            │
            ▼
   ┌──────────────────────────────────┐
   │ Firebase returns UserCredential  │
   │ with User object:                │
   │ - uid (unique ID)                │
   │ - email                          │
   │ - displayName                    │
   │ - photoURL                       │
   └────────┬─────────────────────────┘
            │
            ▼
   ┌──────────────────────────────────┐
   │ authStateProvider updates        │
   │ Notifies all listeners           │
   └────────┬─────────────────────────┘
            │
            ▼
   ┌──────────────────────────────────┐
   │ currentUserProvider refreshes    │
   │ Returns non-null User            │
   └────────┬─────────────────────────┘
            │
            ▼
   ┌──────────────────────────────────┐
   │ Navigation occurs:               │
   │ LoginScreen → HomePage           │
   └──────────────────────────────────┘
```

## 📲 Email/Password Sign-Up Flow

```
User fills sign-up form
    │
    ├─ Name: "John Doe"
    ├─ Email: "john@example.com"
    ├─ Password: "password123"
    └─ Confirm: "password123"
         │
         ▼
   ┌──────────────────────────┐
   │ Validation checks        │
   │ ├─ All fields filled     │
   │ ├─ Passwords match       │
   │ └─ Password length ≥ 6   │
   └────────┬─────────────────┘
            │
            ▼
   ┌──────────────────────────┐
   │ AuthService:             │
   │ signUpWithEmail()        │
   └────────┬─────────────────┘
            │
            ▼
   ┌──────────────────────────────┐
   │ Firebase:                    │
   │ createUserWithEmailAndPass() │
   └────────┬─────────────────────┘
            │
     ┌──────┴──────┐
     │             │
     ▼             ▼
  [Success]    [Error]
     │             │
     ▼             ▼
  Update      Show Error
  Profile     Message
     │
     ▼
  updateProfile(
    displayName: "John Doe"
  )
     │
     ▼
  Close SignUp
  Return to Login
     │
     ▼
  User can now
  sign in with
  email/password
```

## 🔑 SHA-1 Key Flow

```
App Running
     │
     ▼
User taps "Firebase SHA Keys"
     │
     ▼
┌──────────────────────────┐
│ ShaKeyScreen loads       │
└────────┬─────────────────┘
         │
         ▼
┌──────────────────────────────────┐
│ ShaKeyHelper.getSha1()           │
│ (calls platform channel)         │
└────────┬─────────────────────────┘
         │
         ▼
┌──────────────────────────────────┐
│ MethodChannel sends request to   │
│ Android native code              │
└────────┬─────────────────────────┘
         │
         ▼
┌──────────────────────────────────┐
│ MainActivity (Kotlin):           │
│ - Get app signatures via         │
│   PackageManager                 │
│ - Create MessageDigest (SHA1)    │
│ - Hash certificate bytes         │
│ - Return hex string              │
└────────┬─────────────────────────┘
         │
         ▼
┌──────────────────────────────────┐
│ Platform channel returns         │
│ SHA-1: "AABBCCDD..."            │
└────────┬─────────────────────────┘
         │
         ▼
┌──────────────────────────────────┐
│ Display on screen                │
│ Show copy button                 │
│ Provide Firebase setup steps     │
└──────────────────────────────────┘
```

## 🗄️ Data Flow Example

### After Google Sign-In:

```
Firebase User Object
│
├─ uid: "AbCd1234..." (unique ID)
├─ email: "user@gmail.com"
├─ displayName: "John Doe"
├─ photoURL: "https://..."
├─ emailVerified: true
└─ providerData:
   └─ provider: "google.com"
       
        │
        ▼
    
Stored in Riverpod:
│
├─ authStateProvider
│  └─ Stream<User?> : broadcasts changes
│
├─ currentUserProvider
│  └─ User? : current user or null
│
└─ isAuthenticatedProvider
   └─ bool : true/false

        │
        ▼

Used in UI:
│
├─ HomePage
│  ├─ Display name
│  ├─ Display email
│  ├─ Display photo (if exists)
│  └─ Show logout button
│
└─ Other screens
   └─ Rebuild automatically when user changes
```

## 🔐 Security Flow

```
User Input
    │
    ▼
Validation
├─ Email format
├─ Password strength
└─ Field completion
    │
    ▼
Secure Transmission
├─ HTTPS only
├─ TLS encryption
└─ Firestore rules
    │
    ▼
Firebase Handles
├─ Hashing passwords
├─ Session tokens
├─ Refresh tokens
└─ Secure storage
    │
    ▼
Local Storage
├─ User ID in SharedPrefs
├─ Auth tokens in secure storage
└─ NO passwords stored locally
    │
    ▼
Verification
├─ Email verification
├─ Account recovery
└─ Device trust
```

## 📊 File Structure

```
lib/
├── main.dart (Firebase init + app routing)
├── firebase_options.dart (Firebase config)
│
├── core/
│   ├── services/
│   │   └── auth_service.dart (auth logic)
│   │
│   ├── providers/
│   │   └── auth_provider.dart (Riverpod providers)
│   │
│   ├── utils/
│   │   └── sha_key_helper.dart (SHA extraction)
│   │
│   └── init/
│       └── initialization_service.dart
│
├── features/
│   ├── auth/
│   │   ├── login_screen.dart (login + signup UI)
│   │   └── sha_key_screen.dart (SHA display)
│   │
│   ├── home/
│   │   └── home_page.dart (main page after login)
│   │
│   └── splash/
│       └── splash_screen.dart (loading state)
```

---

This architecture ensures:
- ✅ Clean separation of concerns
- ✅ Easy testing and maintenance
- ✅ Scalable state management
- ✅ Reusable authentication logic
- ✅ Type-safe operations
