import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/features/Wishlist/bloc/wish_event.dart';
import 'package:i_store/features/Wishlist/bloc/wish_state.dart';
import 'package:i_store/features/Wishlist/domain/usecase/add_to_wishlist_usecase.dart';
import 'package:i_store/features/Wishlist/domain/usecase/get_wishlist_items_usecase.dart';
import 'package:i_store/features/Wishlist/domain/usecase/remove_from_wishlist_usecase.dart';
import 'package:injectable/injectable.dart';

@injectable
class WishListBloc extends Bloc<WishEvent, WishListState> {
  final GetWishListItemsUseCase getWishListItemsUseCase;
  final AddToWishListUseCase addToWishListUseCase;
  final RemoveFromWishListUsecase removeFromWishListUsecase;

  WishListBloc(
    this.getWishListItemsUseCase,
    this.addToWishListUseCase,
    this.removeFromWishListUsecase,
  ) : super(WishListState(items: [])) {
    on<LoadWishList>(_getWishList);

    on<AddToWishList>(_onAdd);
    on<RemoveFromWishList>(_removeFromWishList);
    on<ClearWishListLocal>(_onClearWishList);
  }

  Future<void> _getWishList(
    LoadWishList event,
    Emitter<WishListState> emit,
  ) async {
    emit(state.copyWith(status: WishStatus.loading));
    final result = await getWishListItemsUseCase();
    result.fold(
      (failure) {
        emit(WishListState(status: WishStatus.failure, error: failure.message));
      },
      (items) {
        emit(WishListState(status: WishStatus.success, items: items));
      },
    );
  }

  Future<void> _onAdd(AddToWishList event, Emitter<WishListState> emit) async {
    emit(state.copyWith(status: WishStatus.loading));

    final result = await addToWishListUseCase(product: event.product);

    result.fold(
      (failure) {
        emit(
          state.copyWith(status: WishStatus.failure, error: failure.message),
        );
      },
      (_) {
        final updatedItems = List.of(state.items)..add(event.product);

        emit(
          state.copyWith(
            items: updatedItems,
            status: WishStatus.success,
            error: null,
          ),
        );
      },
    );
  }

  Future<void> _removeFromWishList(
    RemoveFromWishList event,
    Emitter<WishListState> emit,
  ) async {
    emit(state.copyWith(status: WishStatus.loading));

    final result = await removeFromWishListUsecase(productId: event.productId);

    result.fold(
      (failure) {
        emit(
          state.copyWith(status: WishStatus.failure, error: failure.message),
        );
      },
      (_) {
        final updatedItems = state.items
            .where((item) => item.id.toString() != event.productId)
            .toList();

        emit(
          state.copyWith(
            items: updatedItems,
            status: WishStatus.success,
            error: null,
          ),
        );
      },
    );
  }

  FutureOr<void> _onClearWishList(
    ClearWishListLocal event,
    Emitter<WishListState> emit,
  ) {
    emit(WishListState(items: [], status: WishStatus.initial));
  }
}
