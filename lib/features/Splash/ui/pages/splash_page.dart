import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/di/service_locator.dart';
import 'package:i_store/core/navigation/navigation_service.dart';
import 'package:i_store/core/theme/app_colors.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
import 'package:i_store/features/Auth/ui/pages/login_page.dart';
import 'package:i_store/features/Home/ui/pages/home_page.dart';
import 'package:i_store/features/Splash/bloc/splash_bloc.dart';
import 'package:i_store/features/Splash/bloc/splash_state.dart';
import 'package:i_store/features/Splash/ui/pages/onboarding_page.dart';
import 'package:i_store/features/Splash/ui/widgets/splash_logo_widget.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashBloc, SplashState>(
      listener: (context, state) {
        if (state is SplashShowOnboarding) {
          getIt<NavigationService>().pushAndRemoveUntil(const OnboardingPage());
        } else if (state is SplashAuthenticated) {
          getIt<NavigationService>().pushAndRemoveUntil(const HomePage());
        } else if (state is SplashUnauthenticated) {
          getIt<NavigationService>().pushAndRemoveUntil(const LoginPage());
        }
      },

      child: const _SplashView(),
    );
  }
}

class _SplashView extends StatefulWidget {
  const _SplashView();

  @override
  State<_SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<_SplashView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;
  late final Animation<double> _opacity;

  @override
  void initState() {
    super.initState();

    context.read<SplashBloc>().add(CheckAppStart());

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    )..forward();

    _scale = Tween<double>(
      begin: 0.85,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));

    _opacity = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFF9FAFB), Color(0xFFEFF1F5)],
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FadeTransition(
                opacity: _opacity,
                child: ScaleTransition(
                  scale: _scale,
                  child: const SplashLogo(),
                ),
              ),

              verticalSpace(32),

              const SizedBox(
                width: 28,
                height: 28,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
