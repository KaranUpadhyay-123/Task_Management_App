import 'package:firebase_auth/firebase_auth.dart';

class AuthRepository {
  final FirebaseAuth _firebaseAuth;

  AuthRepository({FirebaseAuth? firebaseAuth})
      : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance;

  /// 🔐 Login user with email & password
  Future<User?> login({
    required String email,
    required String password,
  }) async {
    try {
      final UserCredential userCredential =
          await _firebaseAuth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      throw _mapFirebaseAuthException(e);
    } catch (e) {
      throw Exception('Something went wrong. Please try again.');
    }
  }

  /// 📝 Register user with email & password
  Future<User?> register({
    required String email,
    required String password,
  }) async {
    try {
      final UserCredential userCredential =
          await _firebaseAuth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password.trim(),
      );

      return userCredential.user;
    } on FirebaseAuthException catch (e) {
      throw _mapFirebaseAuthException(e);
    } catch (e) {
      throw Exception('Something went wrong. Please try again.');
    }
  }

  /// 🚪 Logout user
  Future<void> logout() async {
    await _firebaseAuth.signOut();
  }

  /// 👤 Get currently logged-in user
  User? getCurrentUser() {
    return _firebaseAuth.currentUser;
  }

  /// 🔁 Auth state changes stream
  Stream<User?> authStateChanges() {
    return _firebaseAuth.authStateChanges();
  }

  /// 🔴 Map Firebase errors to user-friendly messages
  Exception _mapFirebaseAuthException(FirebaseAuthException e) {
    switch (e.code) {
      case 'user-not-found':
        return Exception('No user found with this email.');
      case 'wrong-password':
        return Exception('Incorrect password. Please try again.');
      case 'email-already-in-use':
        return Exception('This email is already registered.');
      case 'invalid-email':
        return Exception('Please enter a valid email address.');
      case 'weak-password':
        return Exception('Password should be at least 6 characters.');
      case 'user-disabled':
        return Exception('This user account has been disabled.');
      default:
        return Exception('Authentication failed. Please try again.');
    }
  }
}
