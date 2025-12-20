import 'package:dartz/dartz.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Auth/domain/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

@LazySingleton()
class ForgotPasswordUsecase {
  final AuthRepository _repository;

  ForgotPasswordUsecase(this._repository);

  Future<Either<Failure, void>> call({required String email}) {
    return _repository.forgotPassword(email: email);
  }
}
