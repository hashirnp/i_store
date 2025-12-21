import 'package:equatable/equatable.dart';
import 'package:i_store/features/Product/domain/entities/prodcut.dart';

sealed class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object?> get props => [];
}

class AddToCart extends CartEvent {
  final Product product;
  const AddToCart(this.product);
}

class UpdateCartItemQuantity extends CartEvent {
  final String id;
  final int quantity;
  const UpdateCartItemQuantity({required this.id, required this.quantity});
}

class ClearCart extends CartEvent {}


class LoadCartItems extends CartEvent {}

class RemoveFromCart extends CartEvent {
  final String productId;
  const RemoveFromCart({required this.productId});
}
