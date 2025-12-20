import 'package:dartz/dartz.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Wishlist/domain/repositories/wishlist_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class RemoveFromWishListUsecase {
  final WishlistRepository _repository;

  RemoveFromWishListUsecase(this._repository);

  Future<Either<Failure, void>> call({required String productId}) {
    return _repository.removeFromWishList(productId: productId);
  }
}
