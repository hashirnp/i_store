import 'package:dartz/dartz.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Cart/domain/entities/cart.dart';
import 'package:i_store/features/Cart/domain/repositories/cart_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetCartItemsUsecase {
  final CartRepository _repository;
  GetCartItemsUsecase(this._repository);
  Future<Either<Failure, List<CartItem>>> call() {
    return _repository.getCartItems();
  }
}
