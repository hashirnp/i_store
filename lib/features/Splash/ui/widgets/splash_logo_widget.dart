import 'package:i_store/core/theme/app_colors.dart';
import 'package:i_store/features/Splash/bloc/splash_bloc.dart';
import 'package:i_store/features/Splash/bloc/splash_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SplashLogo extends StatelessWidget {
  const SplashLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SplashBloc, SplashState>(
      buildWhen: (prev, curr) => prev.imageUrl != curr.imageUrl,
      builder: (context, state) {
        return Container(
          height: 150,
          width: 150,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.black.withValues(alpha: 0.15),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Image.asset(state.imageUrl!, fit: BoxFit.contain),
        );
      },
    );
  }
}
