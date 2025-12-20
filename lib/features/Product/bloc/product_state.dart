part of 'product_bloc.dart';

sealed class ProductState extends Equatable {
  const ProductState();

  @override
  List<Object> get props => [];
}

final class ProductInitial extends ProductState {}

final class ProductLoading extends ProductState {}

final class ProductLoaded extends ProductState {
  final List<Product> products;
  final List<Product> allProducts;
  final List<Product> similarProducts;

  const ProductLoaded({
    required this.products,
    required this.allProducts,
    this.similarProducts = const [],
  });

  ProductLoaded copyWith({
    List<Product>? products,
    List<Product>? allProducts,
    List<Product>? similarProducts,
  }) {
    return ProductLoaded(
      products: products ?? this.products,
      allProducts: allProducts ?? this.allProducts,
      similarProducts: similarProducts ?? this.similarProducts,
    );
  }

  @override
  List<Object> get props => [products, allProducts, similarProducts];
}

final class EmptyProduct extends ProductState {
  const EmptyProduct();

  @override
  List<Object> get props => [];
}

final class ProductError extends ProductState {
  final String message;

  const ProductError({this.message = 'An unexpected error occurred'});

  @override
  List<Object> get props => [message];
}
