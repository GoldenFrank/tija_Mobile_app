import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:google_sign_in/google_sign_in.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  // --------------------
  // SIGN UP
  // --------------------
  Future<void> signUp({
    required String name,
    required String email,
    required String password,
  }) async {
    try {
      final UserCredential credential = await _auth
          .createUserWithEmailAndPassword(
            email: email.trim(),
            password: password,
          );

      final user = credential.user;
      if (user == null) {
        throw Exception('User creation failed');
      }

      await _firestore.collection('users').doc(user.uid).set({
        'uid': user.uid,
        'name': name.trim(),
        'email': email.trim(),
        'createdAt': FieldValue.serverTimestamp(),
      });

      await user.updateDisplayName(name.trim());
    } on FirebaseAuthException catch (e) {
      throw Exception(_mapAuthError(e));
    } catch (_) {
      throw Exception('Sign up failed. Please try again.');
    }
  }

  // --------------------
  // LOGIN
  // --------------------
  Future<void> login(String email, String password) async {
    try {
      // Sign in first to get UID
      final UserCredential credential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );

      final user = credential.user;
      if (user != null) {
        // Check if user exists in our Firestore database (Issue 16)
        final doc = await _firestore.collection('users').doc(user.uid).get();
        if (!doc.exists) {
          // If not in database, it's an "unregistered" or "deleted" user in our context
          await _auth.signOut();
          throw Exception(
            'This account is not fully registered. Please sign up first.',
          );
        }
      }
    } on FirebaseAuthException catch (e) {
      throw Exception(_mapAuthError(e));
    } catch (e) {
      if (e.toString().contains('not fully registered')) rethrow;
      throw Exception('Login failed. Please check your credentials.');
    }
  }

  // --------------------
  // GOOGLE SIGN IN
  // --------------------
  Future<UserCredential?> signInWithGoogle() async {
    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();

      if (googleUser == null) return null;

      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;

      final OAuthCredential credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final UserCredential userCredential = await _auth.signInWithCredential(
        credential,
      );

      final user = userCredential.user;
      if (user == null) {
        throw Exception('Google sign-in failed');
      }

      final doc = await _firestore.collection('users').doc(user.uid).get();

      if (!doc.exists) {
        await _firestore.collection('users').doc(user.uid).set({
          'uid': user.uid,
          'name': user.displayName ?? 'User',
          'email': user.email,
          'createdAt': FieldValue.serverTimestamp(),
        });
      }

      return userCredential;
    } catch (_) {
      throw Exception('Google Sign-In failed');
    }
  }

  // --------------------
  // LOGOUT
  // --------------------
  Future<void> logout() async {
    try {
      if (await _googleSignIn.isSignedIn()) {
        await _googleSignIn.signOut();
      }
      await _auth.signOut();
    } catch (_) {
      throw Exception('Logout failed');
    }
  }

  // --------------------
  // CURRENT USER
  // --------------------
  User? getCurrentUser() {
    return _auth.currentUser;
  }

  // --------------------
  // ERROR MAPPER
  // --------------------
  String _mapAuthError(FirebaseAuthException e) {
    switch (e.code) {
      case 'email-already-in-use':
        return 'Email is already taken';
      case 'invalid-email':
        return 'Please enter a valid email address';
      case 'weak-password':
        return 'Password is too weak';
      case 'user-not-found':
        return 'No account found with this email';
      case 'wrong-password':
        return 'Incorrect password. Please try again';
      case 'user-disabled':
        return 'This account has been disabled';
      case 'too-many-requests':
        return 'Too many attempts. Please try again later';
      default:
        return 'Authentication failed: ${e.message ?? "Unknown error"}';
    }
  }
}
