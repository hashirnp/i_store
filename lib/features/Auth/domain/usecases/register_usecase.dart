import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Auth/domain/entities/user.dart';
import 'package:i_store/features/Auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class RegisterUsecase {
  final AuthRepository _repository;
  RegisterUsecase(this._repository);

  Future<Either<Failure, User>> call({
    required String email,
    required String password,
    required String name,
    required String? profileImage,
  }) {
    return _repository.register(
      email: email,
      password: password,
      name: name,
      profileImage: profileImage,
    );
  }
}
