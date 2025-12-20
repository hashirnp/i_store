import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:i_store/core/const/strings.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/core/error/firebase_failure.dart';
import 'package:i_store/features/Cart/domain/entities/cart.dart';
import 'package:i_store/features/Cart/domain/repositories/cart_repository.dart';
import 'package:i_store/features/Product/domain/entities/prodcut.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: CartRepository)
@LazySingleton(as: CartRepository)
class CartRepoImple extends CartRepository {
  final FirebaseAuth auth;
  final FirebaseFirestore firestore;

  CartRepoImple({required this.auth, required this.firestore});

  String get _userId => auth.currentUser!.uid;

  CollectionReference get _cartRef =>
      firestore.collection(StringConstants.cart);

  @override
  Future<Either<Failure, void>> addToCart({
    required Product product,
    required int quantity,
  }) async {
    try {
      final query = await _cartRef
          .where('userId', isEqualTo: _userId)
          .where('productId', isEqualTo: product.id)
          .limit(1)
          .get();

      if (query.docs.isNotEmpty) {
        final doc = query.docs.first;
        final currentQty = doc['quantity'] ?? 0;

        await doc.reference.update({'quantity': currentQty + quantity});
      } else {
        await _cartRef.add({
          'userId': _userId,
          'productId': product.id,
          'quantity': quantity,
          'product': product.toMap(),
          'createdAt': FieldValue.serverTimestamp(),
        });
      }

      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(FirebaseFailure.map(e)));
    }
  }

  @override
  Future<Either<Failure, List<CartItem>>> getCartItems() async {
    try {
      final snapshot = await _cartRef
          .where('userId', isEqualTo: _userId)
          .orderBy('createdAt', descending: true)
          .get();

      final items = snapshot.docs.map((doc) {
        final data = doc.data() as Map<String, dynamic>;

        return CartItem(
          product: Product.fromMap(Map<String, dynamic>.from(data['product'])),
          quantity: data['quantity'] as int,
        );
      }).toList();

      return Right(items);
    } catch (e) {
      log(e.toString());
      return Left(ServerFailure(FirebaseFailure.map(e)));
    }
  }

  @override
  Future<Either<Failure, void>> updateCartItemQuantity({
    required String productId,
    required int quantity,
  }) async {
    try {
      final query = await _cartRef
          .where('userId', isEqualTo: _userId)
          .where('productId', isEqualTo: productId)
          .limit(1)
          .get();

      if (query.docs.isNotEmpty) {
        await query.docs.first.reference.update({'quantity': quantity});
      }

      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(FirebaseFailure.map(e)));
    }
  }

  @override
  Future<Either<Failure, void>> removeFromCart({
    required String productId,
  }) async {
    try {
      final query = await _cartRef
          .where('userId', isEqualTo: _userId)
          .where('productId', isEqualTo: productId)
          .limit(1)
          .get();

      if (query.docs.isNotEmpty) {
        await query.docs.first.reference.delete();
      }

      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(FirebaseFailure.map(e)));
    }
  }

  @override
  Future<Either<Failure, void>> clearCart() async {
    try {
      final snapshot = await _cartRef.where('userId', isEqualTo: _userId).get();

      final batch = firestore.batch();

      for (final doc in snapshot.docs) {
        batch.delete(doc.reference);
      }

      await batch.commit();

      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(FirebaseFailure.map(e)));
    }
  }
}
