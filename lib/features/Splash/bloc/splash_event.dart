part of 'splash_bloc.dart';

sealed class SplashEvent extends Equatable {
  const SplashEvent();

  @override
  List<Object> get props => [];
}

class CheckUser extends SplashEvent {}

class CheckAppStart extends SplashEvent {}
