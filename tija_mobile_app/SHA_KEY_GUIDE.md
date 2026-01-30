# SHA Key Generation Guide

## What is SHA Key?
A SHA (Secure Hash Algorithm) key is a certificate fingerprint used to verify your app's identity to Google's services. Firebase and Google Sign-In require you to register your app's SHA-1 and SHA-256 keys.

## Two Types of Keys

### 1. SHA-1 (Older, still required for OAuth)
- Used primarily for Google Sign-In authentication
- 40-character hexadecimal string
- Format: `XX:XX:XX:XX...` (with colons)

### 2. SHA-256 (New standard)
- Used for Google Play Store app signing
- 64-character hexadecimal string
- Recommended for new projects

## How to Get Your SHA Keys

### Method 1: Using Flutter App (Easiest) ⭐

The easiest way is to run the app and use the built-in SHA Key Screen:

1. **Run the app:**
   ```bash
   flutter run
   ```

2. **After logging in or signing up, go to the app menu (top right)**

3. **Select "Firebase SHA Keys"**

4. **Your SHA-1 and SHA-256 keys will be displayed**

5. **Tap "Copy SHA-1" to copy to clipboard**

### Method 2: Command Line (Manual)

If you need to generate keys manually:

#### For Debug Keystore (Development):
```bash
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android
```

**Output will include:**
```
Certificate fingerprints:
	 SHA1: XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX
	 SHA256: XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX:XX
```

#### For Release Keystore (Production):
```bash
keytool -list -v -keystore path/to/your/keystore.jks -alias your_alias -storepass your_password -keypass your_keypass
```

### Method 3: Using Android Studio

1. Open Android Studio
2. Go to **Tools** → **Keystore Manager**
3. Select your keystore file
4. Enter the password
5. Select the key alias
6. View the certificate details (SHA-1 and SHA-256)

## Converting SHA-1 Format

Your keytool output will look like:
```
SHA1: AA:BB:CC:DD:EE:FF:00:11:22:33:44:55:66:77:88:99:AA:BB:CC:DD
```

For Firebase, you need to:
1. **Remove all colons**: `AABBCCDDEE...`
2. **Convert to uppercase** (usually already is)

**Result:** `AABBCCDDEEFF00112233445566778899AABBCCDD`

## Firebase Console - Where to Add SHA Keys

### Step-by-Step:

1. **Open [Firebase Console](https://console.firebase.google.com)**

2. **Select your project:** `tija-app-797fe`

3. **Click the gear icon** (Project Settings)

4. **Go to "Your apps"** section

5. **Find your Android app** and click on it

6. **Scroll down to "SHA certificate fingerprints"**

7. **Click "Add fingerprint"**
   - Paste the SHA-1 (or SHA-256)
   - Format: `AABBCCDDEEFF00112233445566778899AABBCCDD` (no colons)

8. **Click "Save"**

9. **Download the updated `google-services.json`**
   - Click "Download google-services.json"
   - Replace the one in `android/app/`

## Testing SHA Keys

After adding your SHA-1 to Firebase:

1. **Rebuild the app:**
   ```bash
   flutter clean
   flutter pub get
   flutter run
   ```

2. **Try Google Sign-In**
   - Should work without errors
   - If it fails, check:
     - SHA-1 is correctly added to Firebase
     - google-services.json is updated
     - Internet permission is enabled

## Common Issues

### "Google Sign-In Failed" Error
- **Cause**: SHA-1 not added to Firebase
- **Solution**: 
  1. Get your SHA-1 key
  2. Add it to Firebase Console
  3. Download new google-services.json
  4. Run `flutter clean && flutter run`

### "Configuration mismatch" Error
- **Cause**: Package name mismatch
- **Solution**: Ensure package name in Firebase matches `applicationId` in `build.gradle.kts`

### Wrong SHA Key Displayed
- **Cause**: Using different keystore than the one registered
- **Solution**: Use the debug keystore at `~/.android/debug.keystore`

## Security Best Practices

⚠️ **For Production Release:**

1. **Create a release keystore:**
   ```bash
   keytool -genkey -v -keystore release.keystore -keyalg RSA -keysize 2048 -validity 10000 -alias release
   ```

2. **Get SHA-1 from release keystore** (see Method 2 above)

3. **Add release SHA-1 to Firebase**

4. **Never commit keystores to version control**

5. **Keep keystores safe** - losing them means you can't update your app on Play Store

## Useful Commands

```bash
# List all keystore entries
keytool -list -keystore ~/.android/debug.keystore -storepass android

# Get verbose fingerprint info
keytool -list -v -keystore ~/.android/debug.keystore -alias androiddebugkey -storepass android -keypass android

# Import certificate
keytool -import -alias mycert -file certificate.cer -keystore mykeystore.jks
```

## References

- [Firebase Documentation](https://firebase.google.com/docs/android/setup)
- [Google Play App Signing](https://support.google.com/googleplay/android-developer/answer/9842756)
- [Android Keystore Documentation](https://developer.android.com/training/articles/keystore)

