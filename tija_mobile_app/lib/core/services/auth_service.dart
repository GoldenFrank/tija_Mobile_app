import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'dart:io' show Platform;

class AuthService {
  static final AuthService _instance = AuthService._internal();
  
  late final FirebaseAuth? _auth;
  late final GoogleSignIn? _googleSignIn;

  AuthService._internal() {
    // Don't initialize Firebase Auth on Windows (not fully supported)
    if (!Platform.isWindows) {
      _auth = FirebaseAuth.instance;
      _googleSignIn = GoogleSignIn();
    } else {
      _auth = null;
      _googleSignIn = null;
    }
  }

  factory AuthService() {
    return _instance;
  }

  // Get current user
  User? get currentUser => _auth?.currentUser;

  // Stream of auth state changes
  Stream<User?> get authStateChanges {
    if (_auth != null) {
      return _auth!.authStateChanges();
    }
    // Return empty stream for Windows
    return Stream.value(null);
  }

  // Sign in with Google
  Future<UserCredential?> signInWithGoogle() async {
    if (_auth == null || _googleSignIn == null) {
      print('Firebase not available on Windows');
      return null;
    }
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn!.signIn();

      if (googleUser == null) {
        return null; // User cancelled sign-in
      }

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth!.signInWithCredential(credential);
      return userCredential;
    } catch (e) {
      print('Error signing in with Google: $e');
      return null;
    }
  }

  // Sign up with email and password
  Future<UserCredential?> signUpWithEmail(String email, String password) async {
    if (_auth == null) {
      print('Firebase not available on Windows');
      return null;
    }
    try {
      final userCredential = await _auth!.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential;
    } on FirebaseAuthException catch (e) {
      print('Firebase error: ${e.code} - ${e.message}');
      return null;
    } catch (e) {
      print('Error signing up: $e');
      return null;
    }
  }

  // Sign in with email and password
  Future<UserCredential?> signInWithEmail(String email, String password) async {
    if (_auth == null) {
      print('Firebase not available on Windows');
      return null;
    }
    try {
      final userCredential = await _auth!.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return userCredential;
    } on FirebaseAuthException catch (e) {
      print('Firebase error: ${e.code} - ${e.message}');
      return null;
    } catch (e) {
      print('Error signing in: $e');
      return null;
    }
  }

  // Sign out
  Future<void> signOut() async {
    try {
      if (_googleSignIn != null) {
        await _googleSignIn!.signOut();
      }
      if (_auth != null) {
        await _auth!.signOut();
      }
    } catch (e) {
      print('Error signing out: $e');
    }
  }

  // Get ID token
  Future<String?> getIdToken() async {
    if (_auth == null) {
      return null;
    }
    try {
      return await _auth!.currentUser?.getIdToken();
    } catch (e) {
      print('Error getting ID token: $e');
      return null;
    }
  }

  // Update user profile
  Future<void> updateUserProfile({String? displayName, String? photoURL}) async {
    try {
      await _auth?.currentUser?.updateProfile(
        displayName: displayName,
        photoURL: photoURL,
      );
    } catch (e) {
      print('Error updating profile: $e');
    }
  }
}
