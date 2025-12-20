import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Auth/domain/entities/user.dart';
import 'package:dartz/dartz.dart';

abstract class AuthRepository {
  Future<Either<Failure, User>> login({
    required String email,
    required String password,
  });

  Future<Either<Failure, User>> registerBasic({
    required String email,
    required String password,
    required String name,
  });

  Future<Either<Failure, void>> completeProfile({
    required String uid,
    String? profileImage,
  });

  Future<Either<Failure, bool>> logout();

  Future<Either<Failure, bool>> checkUserLoggedIn();

  Future<Either<Failure, void>> forgotPassword({required String email});
}
