import 'package:dartz/dartz.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Order/Domain/entities/order.dart';
import 'package:i_store/features/Order/Domain/repositories/order_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class AddOrderUsecase {
  final OrderRepository repository;
  const AddOrderUsecase(this.repository);

  Future<Either<Failure, void>> call({required OrderModel model}) {
    return repository.addOrders(order: model);
  }
}
