part of 'locale_bloc.dart';

sealed class LocaleEvent extends Equatable {
  const LocaleEvent();

  @override
  List<Object> get props => [];
}

final class LoadLocale extends LocaleEvent {
  const LoadLocale();
}

final class ChangeLocale extends LocaleEvent {
  final String localeCode;

  const ChangeLocale({required this.localeCode});

  @override
  List<Object> get props => [localeCode];
}
