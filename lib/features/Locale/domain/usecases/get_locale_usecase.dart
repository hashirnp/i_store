import 'package:dartz/dartz.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Locale/domain/repositories/locale_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class GetLocaleUsecase {
  final LocaleRepository repository;
  GetLocaleUsecase(this.repository);

  Future<Either<Failure, String>> call() {
    return repository.getLocaleCode();
  }
}
