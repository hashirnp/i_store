part of 'product_bloc.dart';

sealed class ProductEvent extends Equatable {
  const ProductEvent();

  @override
  List<Object> get props => [];
}

final class LoadProducts extends ProductEvent {}

final class RefreshProducts extends ProductEvent {}

final class SearchProducts extends ProductEvent {
  final String query;

  const SearchProducts({required this.query});

  @override
  List<Object> get props => [query];
}

final class ResetSearch extends ProductEvent {}

class GetSimilarProducts extends ProductEvent {
  final String category;
  final int currentProductId;

  const GetSimilarProducts({
    required this.category,
    required this.currentProductId,
  });

  @override
  List<Object> get props => [category, currentProductId];
}
