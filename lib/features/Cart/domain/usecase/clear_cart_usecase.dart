
import 'package:dartz/dartz.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Cart/domain/repositories/cart_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class ClearCartUsecase {
  final CartRepository _repository;

  ClearCartUsecase(this._repository);

  Future<Either<Failure, void>> call() {
    return _repository.clearCart();
  }
}