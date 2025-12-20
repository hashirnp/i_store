import 'package:dartz/dartz.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Product/domain/entities/prodcut.dart';
import 'package:i_store/features/Wishlist/domain/repositories/wishlist_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class AddToWishListUseCase {
  final WishlistRepository _repository;

  AddToWishListUseCase(this._repository);

  Future<Either<Failure, void>> call({required Product product}) {
    return _repository.addToWishList(product: product);
  }
}
