import 'package:dartz/dartz.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Order/Domain/entities/order.dart';
import 'package:i_store/features/Order/Domain/repositories/order_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class UpdateOrderUsecase {
  final OrderRepository repository;
  const UpdateOrderUsecase(this.repository);

  Future<Either<Failure, void>> call({
    required String orderId,
    required OrderStatus status,
  }) {
    return repository.updateOrderStatus(orderId: orderId, status: status);
  }
}
