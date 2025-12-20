import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';

class FirebaseFailure {
  static String map(dynamic exception) {
    if (exception is FirebaseAuthException) {
      return _mapAuthError(exception);
    }

    if (exception is FirebaseException) {
      return _mapFirebaseCoreError(exception);
    }

    if (exception is Exception) {
      return 'Please check your internet connection and try again.';
    }

    return 'Unexpected error occurred. Please try again later.';
  }

  static String _mapAuthError(FirebaseAuthException e) {
    switch (e.code) {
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

      case 'email-already-in-use':
        return 'This email address is already in use.';

      case 'weak-password':
        return 'Password is too weak. Please choose a stronger password.';

      case 'missing-email':
        return 'Please enter your email address.';

      case 'too-many-requests':
        return 'Too many attempts. Please try again later.';

      case 'network-request-failed':
        return 'Network error. Please check your internet connection.';

      case 'account-exists-with-different-credential':
        return 'An account already exists with the same email using a different sign-in method.';

      case 'credential-already-in-use':
        return 'This credential is already associated with another account.';

      case 'operation-not-allowed':
        return 'This sign-in method is not enabled. Please contact support.';

      default:
        return e.message ?? 'Authentication failed. Please try again.';
    }
  }

  static String _mapFirebaseCoreError(FirebaseException e) {
    log(e.code);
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
