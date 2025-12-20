import 'package:equatable/equatable.dart';
import 'package:i_store/features/Cart/domain/entities/cart.dart';

enum CartStatus { initial, loading, success, failure }

class CartState extends Equatable {
  final List<CartItem> items;
  final CartStatus status;
  final String? error;

  const CartState({
    this.items = const [],
    this.status = CartStatus.initial,
    this.error,
  });

  /// Quantity for a product
  int getQuantity(int productId) {
    final item = items.where((e) => e.product.id == productId).firstOrNull;
    return item?.quantity ?? 0;
  }

  /// Total price
  double get totalPrice {
    return items.fold(
      0.0,
      (total, item) => total + (item.product.price ?? 0) * item.quantity,
    );
  }

  CartState copyWith({
    List<CartItem>? items,
    CartStatus? status,
    String? error,
  }) {
    return CartState(
      items: items ?? this.items,
      status: status ?? this.status,
      error: error,
    );
  }

  @override
  List<Object?> get props => [items, status, error];
}
