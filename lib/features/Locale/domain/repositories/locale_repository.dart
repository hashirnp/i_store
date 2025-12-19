import 'package:dartz/dartz.dart';
import 'package:i_store/core/error/failure.dart';

abstract class LocaleRepository {
  Future<Either<Failure, bool>> changeLocale({required String localeCode});
  Future<Either<Failure, String>> getLocaleCode();
}
