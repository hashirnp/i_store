import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart' hide User;
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/services.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/core/error/firebase_failure.dart';
import 'package:i_store/features/Auth/domain/entities/user.dart';
import 'package:i_store/features/Auth/domain/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuth _firebaseAuth;
  final FirebaseStorage _firebaseStorage;
  final FirebaseFirestore _firestore;

  AuthRepositoryImpl(
    this._firebaseAuth,
    this._firebaseStorage,
    this._firestore,
  );

  @override
  Future<Either<Failure, User>> login({
    required String email,
    required String password,
  }) async {
    try {
      final result = await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final firebaseUser = result.user!;
      return Right(_mapUser(firebaseUser));
    } catch (e) {
      return Left(ServerFailure(FirebaseFailure.map(e)));
    }
  }

  @override
  Future<Either<Failure, User>> registerBasic({
    required String email,
    required String password,
    required String name,
  }) async {
    try {
      final result = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final user = result.user!;
      await user.updateDisplayName(name);

      await _firestore.collection('users').doc(user.uid).set({
        'uid': user.uid,
        'email': email,
        'name': name,
        'photoUrl': null,
        'createdAt': FieldValue.serverTimestamp(),
      });

      return Right(_mapUser(user));
    } catch (e) {
      return Left(ServerFailure(FirebaseFailure.map(e)));
    }
  }

  @override
  Future<Either<Failure, void>> completeProfile({
    required String uid,
    String? profileImage,
  }) async {
    try {
      final photoUrl = await _handleProfileImage(
        uid: uid,
        profileImage: profileImage,
      );

      await _firestore.collection('users').doc(uid).update({
        'photoUrl': photoUrl,
      });

      await _firebaseAuth.currentUser?.updatePhotoURL(photoUrl);

      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(FirebaseFailure.map(e)));
    }
  }

  // @override
  // Future<Either<Failure, User>> register({
  //   required String email,
  //   required String password,
  //   required String name,
  //   String? profileImage,
  // }) async {
  //   try {
  //     log("starting user creation");
  //     final result = await _firebaseAuth.createUserWithEmailAndPassword(
  //       email: email,
  //       password: password,
  //     );
  //     log("user created");
  //     final firebaseUser = result.user!;
  //     await firebaseUser.updateDisplayName(name);

  //     final photoUrl = await _handleProfileImage(
  //       uid: firebaseUser.uid,
  //       profileImage: profileImage,
  //     );
  //     log("profile image handled");

  //     await _saveUser(
  //       uid: firebaseUser.uid,
  //       email: email,
  //       name: name,
  //       photoUrl: photoUrl,
  //     );
  //     log("user saved to firestore");

  //     await firebaseUser.updatePhotoURL(photoUrl);
  //     log("photo URL updated");

  //     return Right(_mapUser(firebaseUser));
  //   } catch (e) {
  //     return Left(ServerFailure(FirebaseFailure.map(e)));
  //   }
  // }

  @override
  Future<Either<Failure, bool>> logout() async {
    try {
      await _firebaseAuth.signOut();
      return const Right(true);
    } catch (e) {
      return Left(ServerFailure(FirebaseFailure.map(e)));
    }
  }

  @override
  Future<Either<Failure, bool>> checkUserLoggedIn() async {
    try {
      return Right(_firebaseAuth.currentUser != null);
    } catch (e) {
      return Left(ServerFailure(FirebaseFailure.map(e)));
    }
  }

  User _mapUser(dynamic user) {
    return User(
      id: user.uid,
      email: user.email ?? '',
      name: user.displayName ?? '',
    );
  }

  Future<String> _handleProfileImage({
    required String uid,
    String? profileImage,
  }) async {
    if (profileImage != null && profileImage.isNotEmpty) {
      return _uploadProfileImage(uid, profileImage);
    } else {
      return _uploadDefaultProfileImage(uid);
    }
  }

  Future<String> _uploadProfileImage(String uid, String imagePath) async {
    final ref = _firebaseStorage.ref('users/$uid/profile.jpg');
    await ref.putFile(File(imagePath));
    return await ref.getDownloadURL();
  }

  Future<String> _uploadDefaultProfileImage(String uid) async {
    try {
      final data = await rootBundle.load('assets/images/default_profile.jpg');

      final ref = _firebaseStorage.ref('users/$uid/profile.jpg');
      await ref.putData(data.buffer.asUint8List());

      return await ref.getDownloadURL();
    } on Exception catch (e) {
      log(e.toString());
      return '';
    }
  }

  // Future<void> _saveUser({
  //   required String uid,
  //   required String email,
  //   required String name,
  //   required String photoUrl,
  // }) {
  //   return _firestore.collection('users').doc(uid).set({
  //     'uid': uid,
  //     'email': email,
  //     'name': name,
  //     'photoUrl': photoUrl,
  //     'createdAt': FieldValue.serverTimestamp(),
  //   });
  // }

  @override
  Future<Either<Failure, void>> forgotPassword({required String email}) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(FirebaseFailure.map(e)));
    }
  }
}
