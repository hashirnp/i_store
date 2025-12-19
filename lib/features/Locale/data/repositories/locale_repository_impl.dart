import 'package:dartz/dartz.dart';
import 'package:i_store/core/const/strings.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Locale/domain/repositories/locale_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';

@LazySingleton(as: LocaleRepository)
class LocaleRepositoryImpl implements LocaleRepository {
  SharedPreferences preferences;
  LocaleRepositoryImpl(this.preferences);

  @override
  Future<Either<Failure, bool>> changeLocale({
    required String localeCode,
  }) async {
    try {
      return Right(
        await preferences.setString(StringConstants.localeCode, localeCode),
      );
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, String>> getLocaleCode() async {
    try {
      return Right(preferences.getString(StringConstants.localeCode) ?? "en");
    } catch (e) {
      return Left(UnknownFailure(e.toString()));
    }
  }
}
