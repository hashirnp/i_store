import 'package:firebase_auth/firebase_auth.dart';

class FirebaseFailure {
  static String map(dynamic exception) {
    /// Firebase Auth errors (Flutter)
    if (exception is FirebaseAuthException) {
      return _mapAuthError(exception);
    }

    /// Other Firebase errors (Firestore, Core, Storage, etc.)
    if (exception is FirebaseException) {
      return _mapFirebaseCoreError(exception);
    }

    /// Platform / network / unknown
    if (exception is Exception) {
      return 'Please check your internet connection and try again.';
    }

    return 'Unexpected error occurred. Please try again later.';
  }

  // ---------------------------------------------------------------------------
  // 🔐 Firebase Auth (Flutter) Errors
  // ---------------------------------------------------------------------------
  static String _mapAuthError(FirebaseAuthException e) {
    switch (e.code) {
      /// Common
      case 'invalid-email':
        return 'Please enter a valid email address.';

      case 'user-disabled':
        return 'This account has been disabled. Please contact support.';

      case 'user-not-found':
        return 'No account found with this email address.';

      case 'wrong-password':
        return 'Incorrect password. Please try again.';

      case 'invalid-credential':
        return 'The provided credentials are invalid or expired.';

      /// Registration
      case 'email-already-in-use':
        return 'This email address is already in use.';

      case 'weak-password':
        return 'Password is too weak. Please choose a stronger password.';

      /// Password reset
      case 'missing-email':
        return 'Please enter your email address.';

      /// Rate limiting
      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';

      /// Network
      case 'network-request-failed':
        return 'Network error. Please check your internet connection.';

      /// OAuth / provider related
      case 'account-exists-with-different-credential':
        return 'An account already exists with the same email using a different sign-in method.';

      case 'credential-already-in-use':
        return 'This credential is already associated with another account.';

      case 'operation-not-allowed':
        return 'This sign-in method is not enabled. Please contact support.';

      /// Fallback
      default:
        return e.message ?? 'Authentication failed. Please try again.';
    }
  }

  // ---------------------------------------------------------------------------
  // 🔧 Firebase Core / Firestore / Storage Errors
  // ---------------------------------------------------------------------------
  static String _mapFirebaseCoreError(FirebaseException e) {
    switch (e.code) {
      case 'permission-denied':
        return 'You do not have permission to perform this action.';

      case 'unavailable':
        return 'Service is currently unavailable. Please try again later.';

      case 'cancelled':
        return 'The operation was cancelled. Please try again.';

      case 'unknown':
        return 'An unknown error occurred. Please try again.';

      default:
        return e.message ?? 'Something went wrong. Please try again.';
    }
  }
}
