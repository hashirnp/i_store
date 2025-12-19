import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Auth/domain/repositories/auth_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:injectable/injectable.dart';

@injectable
class CheckuserUsecase {
  final AuthRepository authRepository;
  CheckuserUsecase(this.authRepository);

  Future<Either<Failure, bool>> call() {
    return authRepository.checkUserLoggedIn();
  }
}
