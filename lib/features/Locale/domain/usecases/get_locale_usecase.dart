import 'package:dartz/dartz.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Locale/domain/repositories/locale_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetLocaleUsecase {
  final LocaleRepository _repository;
  GetLocaleUsecase(this._repository);

  Future<Either<Failure, String>> call() {
    return _repository.getLocaleCode();
  }
}
