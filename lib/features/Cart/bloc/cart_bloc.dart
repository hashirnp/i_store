import 'dart:async';

import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/features/Cart/bloc/cart_event.dart';
import 'package:i_store/features/Cart/bloc/cart_state.dart';
import 'package:i_store/features/Cart/domain/entities/cart.dart';
import 'package:i_store/features/Cart/domain/usecase/add_to_cart_usecase.dart';
import 'package:i_store/features/Cart/domain/usecase/clear_cart_usecase.dart';
import 'package:i_store/features/Cart/domain/usecase/get_cart_items_usecase.dart';
import 'package:i_store/features/Cart/domain/usecase/remove_from_cart_usecase.dart';
import 'package:i_store/features/Cart/domain/usecase/update_cart_item_quantity.dart';
import 'package:injectable/injectable.dart';

@injectable
class CartBloc extends Bloc<CartEvent, CartState> {
  final GetCartItemsUsecase getCartItemsUsecase;
  final ClearCartUsecase clearCartUsecase;
  final Addtocartusecase addtocartusecase;
  final RemoveFromCartUsecase removeFromCartUsecase;
  final UpdateCartItemQuantityUsecase updateCartItemQuantityUsecase;
  CartBloc(
    this.addtocartusecase,
    this.clearCartUsecase,
    this.getCartItemsUsecase,
    this.removeFromCartUsecase,
    this.updateCartItemQuantityUsecase,
  ) : super(const CartState(items: [])) {
    on<LoadCartItems>(_loadCart);
    on<ClearCart>(_clearCart);
    on<AddToCart>(_onAdd);
    on<RemoveFromCart>(_removeFromCart);

    on<UpdateCartItemQuantity>(_onUpdateQuantity, transformer: droppable());
  }

  Future<void> _loadCart(LoadCartItems event, Emitter<CartState> emit) async {
    emit(state.copyWith(status: CartStatus.loading));
    final items = await getCartItemsUsecase();
    items.fold(
      (failure) {
        emit(
          state.copyWith(status: CartStatus.failure, error: failure.message),
        );
      },
      (cartItems) {
        emit(state.copyWith(items: cartItems, status: CartStatus.success));
      },
    );
  }

  Future<void> _onAdd(AddToCart event, Emitter<CartState> emit) async {
    final result = await addtocartusecase(product: event.product, quantity: 1);
    result.fold(
      (failure) {
        emit(
          state.copyWith(status: CartStatus.failure, error: failure.message),
        );
      },
      (_) {
        final existingItemIndex = state.items.indexWhere(
          (item) => item.product.id == event.product.id,
        );

        List<CartItem> updatedItems = List.from(state.items);

        if (existingItemIndex != -1) {
          final existingItem = state.items[existingItemIndex];
          final updatedItem = existingItem.copyWith(
            quantity: existingItem.quantity + 1,
          );
          updatedItems[existingItemIndex] = updatedItem;
        } else {
          updatedItems.add(CartItem(product: event.product, quantity: 1));
        }

        emit(
          state.copyWith(
            items: updatedItems,
            status: CartStatus.success,
            message: "Item Added",
          ),
        );
      },
    );
  }

  Future<void> _clearCart(ClearCart event, Emitter<CartState> emit) async {
    emit(state.copyWith(status: CartStatus.loading));
    final result = await clearCartUsecase();
    result.fold(
      (failure) {
        emit(
          state.copyWith(status: CartStatus.failure, error: failure.message),
        );
      },
      (_) {
        emit(
          state.copyWith(
            items: [],
            status: CartStatus.success,
            message: "Cart Cleared",
          ),
        );
      },
    );
  }

  Future<void> _removeFromCart(
    RemoveFromCart event,
    Emitter<CartState> emit,
  ) async {
    final result = await removeFromCartUsecase(productId: event.productId);
    result.fold(
      (failure) {
        emit(
          state.copyWith(status: CartStatus.failure, error: failure.message),
        );
      },
      (_) {
        final updatedItems = state.items
            .where((item) => item.product.id.toString() != event.productId)
            .toList();
        emit(
          state.copyWith(
            items: updatedItems,
            status: CartStatus.success,
            message: "Item removed",
          ),
        );
      },
    );
  }

  Future<void> _onUpdateQuantity(
    UpdateCartItemQuantity event,
    Emitter<CartState> emit,
  ) async {
    final result = await updateCartItemQuantityUsecase(
      productId: event.id,
      quantity: event.quantity,
    );
    result.fold(
      (failure) {
        emit(
          state.copyWith(status: CartStatus.failure, error: failure.message),
        );
      },
      (_) {
        final updatedItems = state.items.map((item) {
          if (item.product.id.toString() == event.id) {
            return item.copyWith(quantity: event.quantity);
          }
          return item;
        }).toList();
        emit(
          state.copyWith(
            items: updatedItems,
            status: CartStatus.success,
            message: "Count updated",
          ),
        );
      },
    );
  }
}
