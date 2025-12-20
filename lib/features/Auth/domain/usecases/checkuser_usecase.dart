import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class CheckuserUsecase {
  final AuthRepository _repository;
  CheckuserUsecase(this._repository);

  Future<Either<Failure, bool>> call() {
    return _repository.checkUserLoggedIn();
  }
}
