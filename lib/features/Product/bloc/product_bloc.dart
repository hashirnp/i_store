import 'package:bloc/bloc.dart';
import 'package:bloc_concurrency/bloc_concurrency.dart';
import 'package:equatable/equatable.dart';
import 'package:i_store/features/Product/domain/entities/prodcut.dart';
import 'package:i_store/features/Product/domain/usecases/login_usecase.dart';
import 'package:injectable/injectable.dart';

part 'product_event.dart';
part 'product_state.dart';

@injectable
class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final LoadProductsUsecase loadProductsUsecase;

  ProductBloc(this.loadProductsUsecase) : super(ProductInitial()) {
    on<LoadProducts>(_onLoadProducts);
    on<SearchProducts>(_onSearchProducts);
  }

  Future<void> _onLoadProducts(
    LoadProducts event,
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

  void _onSearchProducts(SearchProducts event, Emitter<ProductState> emit) {
    final currentState = state;

    if (currentState is! ProductLoaded) return;

    final query = event.query.trim().toLowerCase();

    // 🔄 Restore full list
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
}
