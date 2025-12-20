import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:i_store/core/const/strings.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/core/error/firebase_failure.dart';
import 'package:i_store/features/Product/domain/entities/prodcut.dart';
import 'package:i_store/features/Wishlist/domain/repositories/wishlist_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: WishlistRepository)
class WishlistRepoImple extends WishlistRepository {
  final FirebaseAuth auth;
  final FirebaseFirestore firestore;

  WishlistRepoImple({required this.auth, required this.firestore});

  @override
  Future<Either<Failure, void>> addToWishList({
    required Product product,
  }) async {
    try {
      final cartItemRef = firestore.collection(StringConstants.wishList).doc();

      await cartItemRef.set({
        ...product.toMap(),
        'userId': auth.currentUser?.uid,
      });

      return const Right(null);
    } catch (e) {
      log(e.toString());
      return Left(ServerFailure(FirebaseFailure.map(e)));
    }
  }

  @override
  Future<Either<Failure, List<Product>>> getWishLists() async {
    try {
      final cartItemsRef = firestore.collection(StringConstants.wishList)
        ..where("userId", isEqualTo: auth.currentUser!.uid);

      final querySnapshot = await cartItemsRef.get();

      final wishListItems = querySnapshot.docs.map((doc) {
        final data = doc.data();
        return Product.fromMap(data);
      }).toList();

      return Right(wishListItems);
    } catch (e) {
      return Left(ServerFailure(FirebaseFailure.map(e)));
    }
  }

  @override
  Future<Either<Failure, void>> removeFromWishList({
    required String productId,
  }) async {
    try {
      final userId = auth.currentUser?.uid;
      if (userId == null) {
        return Left(ServerFailure("User not authenticated"));
      }

      final querySnapshot = await firestore
          .collection(StringConstants.wishList)
          .where("userId", isEqualTo: userId)
          .where("id", isEqualTo: int.parse(productId))
          .get();

      // If nothing found, treat as success (idempotent)
      if (querySnapshot.docs.isEmpty) {
        return const Right(null);
      }

      // Delete all matching documents (safe even if multiple exist)
      final batch = firestore.batch();
      for (final doc in querySnapshot.docs) {
        batch.delete(doc.reference);
      }
      await batch.commit();

      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(FirebaseFailure.map(e)));
    }
  }
}
