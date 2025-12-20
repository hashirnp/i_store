import 'package:equatable/equatable.dart';
import 'package:i_store/features/Product/domain/entities/prodcut.dart';

enum WishStatus { initial, loading, success, failure }

class WishListState extends Equatable {
  final List<Product> items;
  final WishStatus status;
  final String? error;

  const WishListState({
    this.items = const [],
    this.status = WishStatus.initial,
    this.error,
  });

  WishListState copyWith({
    List<Product>? items,
    WishStatus? status,
    String? error,
  }) {
    return WishListState(
      items: items ?? this.items,
      status: status ?? this.status,
      error: error,
    );
  }

  @override
  List<Object?> get props => [items, status, error];
}
