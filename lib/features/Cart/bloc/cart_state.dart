import 'package:equatable/equatable.dart';
import 'package:i_store/features/Cart/domain/entities/cart.dart';
import 'package:i_store/features/Product/domain/entities/prodcut.dart';

class CartState extends Equatable {
  final List<CartItem> items;

  const CartState({required this.items});

  int getQuantity(int productId) {
    return items
        .firstWhere(
          (item) => item.product.id == productId,
          orElse: () => const CartItem(product: Product(), quantity: 0),
        )
        .quantity;
  }

  double totalPrice() {
    return items.fold(
      0.0,
      (total, item) => total + (item.product.price ?? 0) * item.quantity,
    );
  }

  CartState copyWith({List<CartItem>? items}) {
    return CartState(items: items ?? this.items);
  }

  @override
  List<Object?> get props => [items];
}
