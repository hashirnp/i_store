import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/features/Cart/bloc/cart_event.dart';
import 'package:i_store/features/Cart/bloc/cart_state.dart';
import 'package:i_store/features/Cart/domain/entities/cart.dart';
import 'package:injectable/injectable.dart';

@injectable
class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(const CartState(items: [])) {
    on<AddToCart>(_onAdd);
    on<IncreaseQuantity>(_onIncrease);
    on<DecreaseQuantity>(_onDecrease);
  }

  void _onAdd(AddToCart event, Emitter<CartState> emit) {
    final updated = [
      ...state.items,
      CartItem(product: event.product, quantity: 1),
    ];
    emit(state.copyWith(items: updated));
  }

  void _onIncrease(IncreaseQuantity event, Emitter<CartState> emit) {
    emit(
      state.copyWith(
        items: state.items.map((item) {
          if (item.product.id == event.product.id) {
            return item.copyWith(quantity: item.quantity + 1);
          }
          return item;
        }).toList(),
      ),
    );
  }

  void _onDecrease(DecreaseQuantity event, Emitter<CartState> emit) {
    emit(
      state.copyWith(
        items: state.items
            .map((item) {
              if (item.product.id == event.product.id) {
                return item.copyWith(quantity: item.quantity - 1);
              }
              return item;
            })
            .where((item) => item.quantity > 0)
            .toList(),
      ),
    );
  }
}
