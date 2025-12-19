import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:equatable/equatable.dart';
import 'package:i_store/core/error/failure.dart';
import 'package:i_store/features/Locale/domain/usecases/change_locale_usecase.dart';
import 'package:i_store/features/Locale/domain/usecases/get_locale_usecase.dart';
import 'package:injectable/injectable.dart';

part 'locale_event.dart';
part 'locale_state.dart';

@injectable
class LocaleBloc extends Bloc<LocaleEvent, LocaleState> {
  final GetLocaleUsecase getLocaleUsecase;
  final ChangeLocaleUsecase changeLocaleUsecase;
  LocaleBloc(this.getLocaleUsecase, this.changeLocaleUsecase)
    : super(LocaleInitial(localeCode: "en")) {
    on<LoadLocale>((event, emit) async {
      final result = await getLocaleUsecase();
      result.fold(
        (failure) => emit(LocaleFailure(failure)),
        (localeCode) => emit(LocaleLoaded(localeCode: localeCode)),
      );
    });

    on<ChangeLocale>((event, emit) async {
      final result = await changeLocaleUsecase(localeCode: event.localeCode);
      result.fold((failure) => emit(LocaleFailure(failure)), (isChanged) {
        if (isChanged) {
          emit(LocaleChanged(localeCode: event.localeCode));
        }
      });
    });
  }
}
