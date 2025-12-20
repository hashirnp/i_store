import 'package:dartz/dartz.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Cart/domain/repositories/cart_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class RemoveFromCartUsecase {
  final CartRepository _repository;

  RemoveFromCartUsecase(this._repository);

  Future<Either<Failure, void>> call({
    required String productId,
  }) {
    return _repository.removeFromCart(
      productId: productId,
    );
  }
}