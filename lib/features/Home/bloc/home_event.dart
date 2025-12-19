part of 'home_bloc.dart';

sealed class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object> get props => [];
}

final class NavigateToPage extends HomeEvent {
  final int index;
  const NavigateToPage({required this.index});

  @override
  List<Object> get props => [index];
}