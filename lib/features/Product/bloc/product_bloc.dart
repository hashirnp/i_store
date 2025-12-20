import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/features/Product/domain/entities/prodcut.dart';
import 'package:i_store/features/Product/domain/usecases/load_products_usecase.dart';
import 'package:injectable/injectable.dart';

part 'product_event.dart';
part 'product_state.dart';

@injectable
class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final LoadProductsUsecase loadProductsUsecase;

  ProductBloc(this.loadProductsUsecase) : super(ProductInitial()) {
    on<LoadProducts>(_onLoadProducts);
    on<SearchProducts>(_onSearchProducts);
    on<RefreshProducts>(_onRefreshProducts);
    on<ResetSearch>(_onResetSearch);
    on<GetSimilarProducts>(_onGetSimilarProducs);
  }

  Future<void> _onLoadProducts(
    LoadProducts event,
    Emitter<ProductState> emit,
  ) async {
    emit(ProductLoading());

    final result = await loadProductsUsecase();

    result.fold(
      (failure) => emit(ProductError(message: failure.message)),
      (products) => (products.isEmpty)
          ? emit(const EmptyProduct())
          : emit(ProductLoaded(products: products, allProducts: products)),
    );
  }

  void _onSearchProducts(SearchProducts event, Emitter<ProductState> emit) {
    final currentState = state;

    if (currentState is! ProductLoaded) return;

    final query = event.query.trim().toLowerCase();

    // Restore full list
    if (query.isEmpty) {
      emit(
        ProductLoaded(
          products: currentState.allProducts,
          allProducts: currentState.allProducts,
        ),
      );
      return;
    }

    final filteredProducts = currentState.allProducts.where((product) {
      final title = product.title?.toLowerCase() ?? '';
      final description = product.description?.toLowerCase() ?? '';
      return title.contains(query) || description.contains(query);
    }).toList();

    emit(
      ProductLoaded(
        products: filteredProducts,
        allProducts: currentState.allProducts,
      ),
    );
  }

  Future<void> _onRefreshProducts(
    RefreshProducts event,
    Emitter<ProductState> emit,
  ) async {
    emit(ProductLoading());

    final result = await loadProductsUsecase();

    result.fold(
      (failure) => emit(ProductError(message: failure.message)),
      (products) =>
          emit(ProductLoaded(products: products, allProducts: products)),
    );
  }

  void _onResetSearch(ResetSearch event, Emitter<ProductState> emit) {
    final currentState = state;

    if (currentState is! ProductLoaded) return;
    emit(currentState.copyWith(products: currentState.allProducts));
  }

  Future<void> _onGetSimilarProducs(
    GetSimilarProducts event,
    Emitter<ProductState> emit,
  ) async {
    final currentState = state;

    if (currentState is! ProductLoaded) return;

    final filteredProducts = currentState.allProducts
        .where(
          (e) =>
              e.category?.toLowerCase() == event.category.toLowerCase() &&
              e.id != event.currentProductId,
        )
        .take(6)
        .toList();

    emit(currentState.copyWith(similarProducts: filteredProducts));
  }
}
