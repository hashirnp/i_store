import 'dart:developer';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/core/network/api_endpoints.dart';
import 'package:i_store/core/network/dio_client.dart';
import 'package:i_store/features/Product/data/models/product_response_model/product_response_model.dart';
import 'package:i_store/features/Product/domain/entities/prodcut.dart';
import 'package:i_store/features/Product/domain/repositories/product_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: ProductRepository)
class ProductRepositoryImpl implements ProductRepository {
  final DioClient _dioClient;

  ProductRepositoryImpl(this._dioClient);

  @override
  Future<Either<Failure, List<Product>>> loadProducts() async {
    try {
      final response = await _dioClient.get<List<dynamic>>(
        ApiEndpoints.products,
      );

      final data = response.data;
      if (data == null) {
        return Left(const UnknownFailure("Empty response"));
      }

      final products = data
          .map((product) => ProductResponseModel.fromJson(product).toProduct())
          .toList();

      return Right(products);
    } on DioException catch (e) {
      return Left(e.error as Failure);
    } catch (e, s) {
      log(s.toString());
      return Left(UnknownFailure(e.toString()));
    }
  }
}
