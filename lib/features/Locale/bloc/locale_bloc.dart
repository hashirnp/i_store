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
    : super(const LocaleState()) {
    on<LoadLocale>(_onLoadLocale);
    on<ChangeLocale>(_onChangeLocale);
  }

  Future<void> _onLoadLocale(
    LoadLocale event,
    Emitter<LocaleState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, failure: null));

    final result = await getLocaleUsecase();

    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
      (localeCode) =>
          emit(state.copyWith(localeCode: localeCode, isLoading: false)),
    );
  }

  Future<void> _onChangeLocale(
    ChangeLocale event,
    Emitter<LocaleState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, failure: null));

    final result = await changeLocaleUsecase(localeCode: event.localeCode);

    result.fold(
      (failure) => emit(state.copyWith(isLoading: false, failure: failure)),
      (_) =>
          emit(state.copyWith(localeCode: event.localeCode, isLoading: false)),
    );
  }
}
