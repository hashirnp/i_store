import 'package:dartz/dartz.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Cart/domain/repositories/cart_repository.dart';
import 'package:i_store/features/Product/domain/entities/prodcut.dart';
import 'package:injectable/injectable.dart';

@injectable
class Addtocartusecase {
  final CartRepository _repository;

  Addtocartusecase(this._repository);

  Future<Either<Failure, void>> call({
    required Product product,
    required int quantity,
  }) {
    return _repository.addToCart(product: product, quantity: quantity);
  }
}
