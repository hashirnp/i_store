import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Auth/domain/entities/user.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepository {
  Future<Either<Failure, User>> login({
    required String email,
    required String password,
  });

  Future<Either<Failure, User>> register({
    required String email,
    required String password,
    required String name,
    String? profileImage,
  });

  Future<Either<Failure, Unit>> logout();

  Future<Either<Failure, bool>> checkUserLoggedIn();
}
