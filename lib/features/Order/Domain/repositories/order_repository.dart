import 'package:dartz/dartz.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Order/Domain/entities/order.dart';

abstract class OrderRepository {
  Future<Either<Failure, List<OrderModel>>> getOrders();
  Future<Either<Failure, void>> addOrders({required OrderModel order});
  Future<Either<Failure, void>> updateOrderStatus({
    required String orderId,
    required OrderStatus status,
  });
}
