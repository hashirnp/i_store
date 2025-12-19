part of 'locale_bloc.dart';

sealed class LocaleState extends Equatable {
  final String localeCode;

  const LocaleState({required this.localeCode});

  @override
  List<Object> get props => [localeCode];
}

final class LocaleInitial extends LocaleState {
  const LocaleInitial({required super.localeCode});
}

final class LocaleChanged extends LocaleState {
  const LocaleChanged({required super.localeCode});
}

final class LocaleLoaded extends LocaleState {
  const LocaleLoaded({required super.localeCode});
}

final class LocaleFailure extends LocaleState {
  final Failure failure;

  const LocaleFailure(this.failure) : super(localeCode: "en");

  @override
  List<Object> get props => [failure, localeCode];
}
