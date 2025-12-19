import 'package:dartz/dartz.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Product/domain/entities/prodcut.dart';

abstract class ProductRepository {
  Future<Either<Failure, List<Product>>> loadProducts();
}
