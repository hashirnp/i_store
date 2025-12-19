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

class IncreaseQuantity extends CartEvent {
  final Product product;
  const IncreaseQuantity(this.product);
}

class DecreaseQuantity extends CartEvent {
  final Product product;
  const DecreaseQuantity(this.product);
}
