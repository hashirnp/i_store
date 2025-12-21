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
  final AppConfig storage;

  SplashBloc(this.config, this.checkuserUsecase, this.storage)
    : super(SplashInitial(imageUrl: config.splashImage)) {
    on<CheckAppStart>((event, emit) async {
      await Future.delayed(const Duration(seconds: 1));

      final seen = await storage.isOnboardingCompleted();

      if (!seen) {
        emit(SplashShowOnboarding(imageUrl: config.splashImage));
      } else {
        add(CheckUser());
      }
    });

    on<CheckUser>((event, emit) async {
      final result = await checkuserUsecase();
      result.fold(
        (f) =>
            emit(SplashError(message: f.message, imageUrl: config.splashImage)),
        (status) => emit(
          status
              ? SplashAuthenticated(imageUrl: config.splashImage)
              : SplashUnauthenticated(imageUrl: config.splashImage),
        ),
      );
    });
  }
}
