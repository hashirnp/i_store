import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:equatable/equatable.dart';
import 'package:i_store/features/Home/bloc/home_state.dart';
import 'package:injectable/injectable.dart';

part 'home_event.dart';

@injectable
class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(const HomeViewState(selectedIndex: 0)) {
    on<NavigateToPage>((event, emit) {
      emit(HomeViewState(selectedIndex: event.index));
      log("Home index changed to ${event.index}");
    });

   
  }
}
