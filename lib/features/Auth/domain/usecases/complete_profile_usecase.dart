import 'package:dartz/dartz.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Auth/domain/repositories/auth_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class CompleteProfileUsecase {
  final AuthRepository repository;

  CompleteProfileUsecase(this.repository);

  Future<Either<Failure, void>> call({
    required String uid,
    String? profileImage,
  }) {
    return repository.completeProfile(uid: uid, profileImage: profileImage);
  }
}
