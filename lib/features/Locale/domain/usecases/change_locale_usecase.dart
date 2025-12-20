import 'package:dartz/dartz.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Locale/domain/repositories/locale_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class ChangeLocaleUsecase {
  final LocaleRepository _repository;
  ChangeLocaleUsecase(this._repository);

  Future<Either<Failure, bool>> call({required String localeCode}) {
    return _repository.changeLocale(localeCode: localeCode);
  }
}
