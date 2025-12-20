import 'package:dartz/dartz.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Product/domain/entities/prodcut.dart';
import 'package:i_store/features/Product/domain/repositories/product_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class LoadProductsUsecase {
  final ProductRepository _repository;
  LoadProductsUsecase(this._repository);

  Future<Either<Failure, List<Product>>> call() {
    return _repository.loadProducts();
  }
}
