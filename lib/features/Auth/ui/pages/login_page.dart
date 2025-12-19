import 'package:flutter/material.dart';
import 'package:i_store/core/theme/app_colors.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
import 'package:i_store/features/Auth/ui/widgets/auth_form.dart';
import 'package:i_store/l10n/l10n.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      resizeToAvoidBottomInset: true,
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final maxHeight = constraints.maxHeight;

            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  verticalSpace(maxHeight * 0.05),

                  Text(
                    S.of(context)!.loginIn,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                  verticalSpace(maxHeight * 0.05),

                  Text(
                    S.of(context)!.welcomeBack,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  verticalSpace(maxHeight * 0.1),

                  const AuthForm(),

                  verticalSpace(24),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
