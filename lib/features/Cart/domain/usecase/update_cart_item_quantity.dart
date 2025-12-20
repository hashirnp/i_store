import 'package:dartz/dartz.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Cart/domain/repositories/cart_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class UpdateCartItemQuantityUsecase {
  final CartRepository _cartRepository;

  UpdateCartItemQuantityUsecase(this._cartRepository);

  Future<Either<Failure, void>> call({
    required String productId,
    required int quantity,
  }) {
    return _cartRepository.updateCartItemQuantity(
      productId: productId,
      quantity: quantity,
    );
  }
}
