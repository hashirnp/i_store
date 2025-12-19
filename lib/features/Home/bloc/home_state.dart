import 'package:equatable/equatable.dart';

sealed class HomeState extends Equatable {
  final int selectedIndex;

  const HomeState({required this.selectedIndex});

  @override
  List<Object> get props => [selectedIndex];
}

final class HomeViewState extends HomeState {
  const HomeViewState({required super.selectedIndex});
}
