import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:i_store/core/const/strings.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/core/error/firebase_failure.dart';
import 'package:i_store/features/Order/Domain/entities/order.dart';
import 'package:i_store/features/Order/Domain/repositories/order_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: OrderRepository)
class OrderRepositoryImpl extends OrderRepository {
  final FirebaseAuth auth;
  final FirebaseFirestore firestore;

  OrderRepositoryImpl(this.auth, this.firestore);

  String get _userId => auth.currentUser!.uid;

  CollectionReference get _ordersRef =>
      firestore.collection(StringConstants.orders);

  @override
  Future<Either<Failure, void>> addOrders({required OrderModel order}) async {
    try {
      await _ordersRef.doc(order.orderId).set({
        ...order.toMap(),
        'user_id': _userId,
      });
      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(FirebaseFailure.map(e)));
    }
  }

  @override
  Future<Either<Failure, List<OrderModel>>> getOrders() async {
    try {
      final snapshot = await _ordersRef
          .where('user_id', isEqualTo: _userId)
          .orderBy('order_time', descending: true)
          .get();

      final orders = snapshot.docs
          .map((doc) => OrderModel.fromMap(doc.data() as Map<String, dynamic>))
          .toList();

      return Right(orders);
    } catch (e) {
      log(e.toString());
      return Left(ServerFailure(FirebaseFailure.map(e)));
    }
  }

  @override
  Future<Either<Failure, void>> updateOrderStatus({
    required String orderId,
    required OrderStatus status,
  }) async {
    try {
      await _ordersRef.doc(orderId).update({'order_status': status.name});

      return const Right(null);
    } catch (e) {
      return Left(ServerFailure(FirebaseFailure.map(e)));
    }
  }
}
