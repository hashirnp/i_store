import 'package:equatable/equatable.dart';

sealed class SplashState extends Equatable {
  final String? imageUrl;

  const SplashState({this.imageUrl});

  @override
  List<Object?> get props => [imageUrl];
}

final class SplashInitial extends SplashState {
  const SplashInitial({super.imageUrl});
}

final class SplashAuthenticated extends SplashState {
  const SplashAuthenticated({super.imageUrl});
}

final class SplashUnauthenticated extends SplashState {
  const SplashUnauthenticated({super.imageUrl});
}

final class SplashError extends SplashState {
  final String message;

  const SplashError({required this.message, super.imageUrl});

  @override
  List<Object?> get props => [message, imageUrl];
}
