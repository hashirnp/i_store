import 'package:equatable/equatable.dart';
import 'package:i_store/features/Product/domain/entities/prodcut.dart';

sealed class WishEvent extends Equatable {
  const WishEvent();

  @override
  List<Object?> get props => [];
}

final class LoadWishList extends WishEvent {}

class AddToWishList extends WishEvent {
  final Product product;
  const AddToWishList({required this.product});
}

class RemoveFromWishList extends WishEvent {
  final String productId;
  const RemoveFromWishList({required this.productId});
}

class ClearWishListLocal extends WishEvent {
  const ClearWishListLocal();
}
