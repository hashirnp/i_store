import 'package:dartz/dartz.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Product/domain/entities/prodcut.dart';

abstract class WishlistRepository {
  Future<Either<Failure, void>> addToWishList({required Product product});

  Future<Either<Failure, void>> removeFromWishList({required String productId});

  Future<Either<Failure, List<Product>>> getWishLists();
}
