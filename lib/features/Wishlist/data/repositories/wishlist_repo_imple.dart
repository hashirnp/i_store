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
      final userId = auth.currentUser?.uid;
      if (userId == null) {
        return Left(ServerFailure("User not authenticated"));
      }

      final ref = firestore
          .collection('users')
          .doc(userId)
          .collection(StringConstants.wishList)
          .doc(product.id.toString());

      await ref.set(product.toMap());

      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(FirebaseFailure.map(e)));
    }
  }

  @override
  Future<Either<Failure, List<Product>>> getWishLists() async {
    try {
      final userId = auth.currentUser?.uid;
      if (userId == null) {
        return Left(ServerFailure("User not authenticated"));
      }

      final querySnapshot = await firestore
          .collection('users')
          .doc(userId)
          .collection(StringConstants.wishList)
          .get();

      final items = querySnapshot.docs
          .map((doc) => Product.fromMap(doc.data()))
          .toList();

      return Right(items);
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

      await firestore
          .collection('users')
          .doc(userId)
          .collection(StringConstants.wishList)
          .doc(productId)
          .delete();

      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(FirebaseFailure.map(e)));
    }
  }
}
