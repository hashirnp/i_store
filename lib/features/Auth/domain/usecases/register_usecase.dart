import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Auth/domain/entities/user.dart';
import 'package:i_store/features/Auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class RegisterUserUsecase {
  final AuthRepository repository;

  RegisterUserUsecase(this.repository);

  Future<Either<Failure, User>> call({
    required String email,
    required String password,
    required String name,
  }) {
    return repository.registerBasic(
      email: email,
      password: password,
      name: name,
    );
  }
}

