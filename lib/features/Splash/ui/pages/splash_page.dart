import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/di/service_locator.dart';
import 'package:i_store/core/navigation/navigation_service.dart';
import 'package:i_store/core/theme/app_colors.dart';
import 'package:i_store/core/widgets/custom_toast.dart';
import 'package:i_store/features/Auth/ui/pages/login_page.dart';
import 'package:i_store/features/Home/ui/pages/home_page.dart';
import 'package:i_store/features/Splash/bloc/splash_bloc.dart';
import 'package:i_store/features/Splash/bloc/splash_state.dart';
import 'package:i_store/features/Splash/ui/widgets/splash_logo_widget.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashBloc, SplashState>(
      listenWhen: (previous, current) =>
          current is SplashAuthenticated ||
          current is SplashUnauthenticated ||
          current is SplashError,
      listener: (context, state) {
        log(state.toString());
        if (state is SplashAuthenticated) {
          getIt<NavigationService>().pushAndRemoveUntil(const HomePage());
        } else if (state is SplashUnauthenticated) {
          getIt<NavigationService>().pushAndRemoveUntil(const LoginPage());
        } else if (state is SplashError) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            showTopSnackBar(
              Overlay.of(context),
              AppToast(message: state.message, type: ToastType.error),
              snackBarPosition: SnackBarPosition.top,
              padding: const EdgeInsets.all(30),
            );
          });
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.white,
        body: SafeArea(child: Center(child: SplashLogo())),
      ),
    );
  }
}
