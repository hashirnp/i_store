import 'package:dartz/dartz.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Order/Domain/entities/order.dart';
import 'package:i_store/features/Order/Domain/repositories/order_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetOrdersUsecase {
  final OrderRepository repository;
  const GetOrdersUsecase(this.repository);

  Future<Either<Failure, List<OrderModel>>> call() {
    return repository.getOrders();
  }
}
