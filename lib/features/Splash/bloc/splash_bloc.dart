import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/config/app_config.dart';
import 'package:i_store/features/Auth/domain/usecases/checkuser_usecase.dart';
import 'package:i_store/features/Splash/bloc/splash_state.dart';
import 'package:equatable/equatable.dart';
import 'package:injectable/injectable.dart';

part 'splash_event.dart';

@injectable
class SplashBloc extends Bloc<SplashEvent, SplashState> {
  final AppConfig config;
  final CheckuserUsecase checkuserUsecase;

  SplashBloc(this.config, this.checkuserUsecase)
    : super(SplashInitial(imageUrl: config.splashImage)) {
    on<CheckUser>((event, emit) async {
      await Future.delayed(const Duration(seconds: 2));
      final result = await checkuserUsecase();
      result.fold(
        (failure) {
          emit(
            SplashError(message: failure.message, imageUrl: config.splashImage),
          );
        },
        (status) {
          if (status) {
            emit(SplashAuthenticated(imageUrl: config.splashImage));
          } else {
            emit(SplashUnauthenticated(imageUrl: config.splashImage));
          }
        },
      );
    });
  }
}
