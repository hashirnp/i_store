import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Auth/domain/entities/user.dart';
import 'package:dartz/dartz.dart';

abstract class SplashRepository {
  Future<Either<Failure, User>> login({
    required String email,
    required String password,
  });

  Future<Either<Failure, User>> register({
    required String email,
    required String password,
    required String name,
  });

  Future<Either<Failure, Unit>> logout();
}
