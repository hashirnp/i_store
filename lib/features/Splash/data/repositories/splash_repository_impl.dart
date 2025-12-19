import 'package:dartz/dartz.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/core/network/dio_client.dart';
import 'package:i_store/features/Auth/domain/entities/user.dart';
import 'package:i_store/features/Splash/domain/repositories/splash_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton(as: SplashRepository)
class SplashRepositoryImpl implements SplashRepository {
  final DioClient _dioClient;

  SplashRepositoryImpl(this._dioClient);

  @override
  Future<Either<Failure, User>> login({
    required String email,
    required String password,
  }) async {
    return Left(UnknownFailure());
  }

  @override
  Future<Either<Failure, User>> register({
    required String email,
    required String password,
    required String name,
  }) async {
    return Left(UnknownFailure());
  }

  @override
  Future<Either<Failure, Unit>> logout() async {
    return Left(UnknownFailure());
  }
}
