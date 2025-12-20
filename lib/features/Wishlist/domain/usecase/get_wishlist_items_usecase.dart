import 'package:dartz/dartz.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Product/domain/entities/prodcut.dart';
import 'package:i_store/features/Wishlist/domain/repositories/wishlist_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetWishListItemsUseCase {
  final WishlistRepository _repository;

  GetWishListItemsUseCase(this._repository);

  Future<Either<Failure, List<Product>>> call() {
    return _repository.getWishLists();
  }
}
