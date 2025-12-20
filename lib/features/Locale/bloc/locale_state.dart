part of 'locale_bloc.dart';


class LocaleState extends Equatable {
  final String localeCode;
  final bool isLoading;
  final Failure? failure;

  const LocaleState({
    this.localeCode = 'en',
    this.isLoading = false,
    this.failure,
  });

  LocaleState copyWith({
    String? localeCode,
    bool? isLoading,
    Failure? failure,
  }) {
    return LocaleState(
      localeCode: localeCode ?? this.localeCode,
      isLoading: isLoading ?? this.isLoading,
      failure: failure,
    );
  }

  @override
  List<Object?> get props => [localeCode, isLoading, failure];
}
