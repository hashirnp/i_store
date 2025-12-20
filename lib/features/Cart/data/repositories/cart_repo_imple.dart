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
class CartRepoImple extends CartRepository {
  final FirebaseAuth auth;
  final FirebaseFirestore firestore;

  CartRepoImple({required this.auth, required this.firestore});

  @override
  Future<Either<Failure, void>> addToCart({
    required Product product,
    required int quantity,
  }) async {
    try {
      final cartItemRef = firestore
          .collection(StringConstants.cart)
          .doc(auth.currentUser?.uid)
          .collection('items')
          .doc(product.id.toString());

      final cartItemDoc = await cartItemRef.get();

      if (cartItemDoc.exists) {
        final currentQuantity = cartItemDoc.data()?['quantity'] ?? 0;
        await cartItemRef.update({'quantity': currentQuantity + quantity});
      } else {
        await cartItemRef.set({
          ...product.toMap(),
          'quantity': quantity,
          'userId': auth.currentUser?.uid,
        });
      }

      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(FirebaseFailure.map(e)));
    }
  }

  @override
  Future<Either<Failure, void>> clearCart() async {
    try {
      final cartRef = firestore
          .collection(StringConstants.cart)
          .doc(auth.currentUser?.uid);
      await cartRef.delete();
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(FirebaseFailure.map(e)));
    }
  }

  @override
  Future<Either<Failure, List<CartItem>>> getCartItems() async {
    try {
      final cartItemsRef = firestore
          .collection(StringConstants.cart)
          .doc(auth.currentUser?.uid)
          .collection('items');

      final querySnapshot = await cartItemsRef.get();

      final cartItems = querySnapshot.docs.map((doc) {
        final data = doc.data();
        return CartItem(
          product: Product.fromMap(data),
          quantity: data['quantity'],
        );
      }).toList();

      return Right(cartItems);
    } catch (e, s) {
      log(s.toString());
      return Left(ServerFailure(FirebaseFailure.map(e)));
    }
  }

  @override
  Future<Either<Failure, void>> removeFromCart({
    required String productId,
  }) async {
    try {
      final cartItemRef = firestore
          .collection(StringConstants.cart)
          .doc(auth.currentUser?.uid)
          .collection('items')
          .doc(productId);

      await cartItemRef.delete();

      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(FirebaseFailure.map(e)));
    }
  }

  @override
  Future<Either<Failure, void>> updateCartItemQuantity({
    required String productId,
    required int quantity,
  }) async {
    try {
      final cartItemRef = firestore
          .collection(StringConstants.cart)
          .doc(auth.currentUser?.uid)
          .collection('items')
          .doc(productId);

      await cartItemRef.update({'quantity': quantity});

      return const Right(null);
    } catch (e) {
      log(e.toString());
      return Left(ServerFailure(FirebaseFailure.map(e)));
    }
  }
}
