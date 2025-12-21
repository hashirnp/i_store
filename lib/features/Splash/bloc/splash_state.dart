import 'package:equatable/equatable.dart';

abstract class SplashState extends Equatable {
  final String? imageUrl;
  const SplashState({this.imageUrl});

  @override
  List<Object?> get props => [imageUrl];
}

class SplashInitial extends SplashState {
  const SplashInitial({super.imageUrl});
}

class SplashShowOnboarding extends SplashState {
  const SplashShowOnboarding({super.imageUrl});
}

class SplashAuthenticated extends SplashState {
  const SplashAuthenticated({super.imageUrl});
}

class SplashUnauthenticated extends SplashState {
  const SplashUnauthenticated({super.imageUrl});
}

class SplashError extends SplashState {
  final String message;
  const SplashError({required this.message, super.imageUrl});

  @override
  List<Object?> get props => [message, imageUrl];
}
