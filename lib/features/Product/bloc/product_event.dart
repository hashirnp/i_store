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

final class FilterProducts extends ProductEvent {
  final String category;

  const FilterProducts(this.category);

  @override
  List<Object> get props => [category];
}
