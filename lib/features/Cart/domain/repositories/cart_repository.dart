import 'package:dartz/dartz.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Cart/domain/entities/cart.dart';
import 'package:i_store/features/Product/domain/entities/prodcut.dart';

abstract class CartRepository {
  Future<Either<Failure, void>> addToCart({
    required Product product,
    required int quantity,
  });

  Future<Either<Failure, void>> removeFromCart({required String productId});

  Future<Either<Failure, List<CartItem>>> getCartItems();

  Future<Either<Failure, void>> clearCart();

  Future<Either<Failure, void>> updateCartItemQuantity({
    required String productId,
    required int quantity,
  });
}
