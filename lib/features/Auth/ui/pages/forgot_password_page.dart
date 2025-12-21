import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/services.dart';
import 'package:i_store/core/di/service_locator.dart';
import 'package:i_store/core/navigation/navigation_service.dart';
import 'package:i_store/core/theme/app_colors.dart';
import 'package:i_store/core/utils/extensions.dart';
import 'package:i_store/core/widgets/custom_toast.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
import 'package:i_store/features/Auth/bloc/auth_bloc.dart';
import 'package:i_store/features/Auth/bloc/auth_event.dart';
import 'package:i_store/features/Auth/bloc/auth_state.dart';
import 'package:i_store/features/Auth/ui/widgets/app_text_field.dart';
import 'package:i_store/l10n/l10n.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

class ForgotPasswordPage extends StatefulWidget {
  const ForgotPasswordPage({super.key});

  @override
  State<ForgotPasswordPage> createState() => _ForgotPasswordPageState();
}

class _ForgotPasswordPageState extends State<ForgotPasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(AuthFormInitialized());
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocListener<AuthBloc, AuthState>(
      listenWhen: (p, c) => p.submission != c.submission,
      listener: (context, state) {
        if (state.submission.status == AuthStatus.success) {
          showTopSnackBar(
            Overlay.of(context),
            AppToast(
              message: S.of(context)!.passwordLinkSend,
              type: ToastType.success,
            ),
            snackBarPosition: SnackBarPosition.top,
            padding: const EdgeInsets.all(24),
          );
        }

        if (state.submission.status == AuthStatus.failure &&
            state.submission.error != null) {
          showTopSnackBar(
            Overlay.of(context),
            AppToast(message: state.submission.error!, type: ToastType.error),
            snackBarPosition: SnackBarPosition.top,
            padding: const EdgeInsets.all(24),
          );
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Stack(
            children: [
              SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 28),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      verticalSpace(120),

                      Container(
                        width: 96,
                        height: 96,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.pink.withValues(alpha: .12),
                        ),
                        child: const Icon(
                          Icons.lock_outline_rounded,
                          size: 40,
                          color: Colors.pink,
                        ),
                      ),

                      verticalSpace(24),

                      Text(
                        S.of(context)!.forgetPassword,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),

                      verticalSpace(12),

                      Text(
                        S.of(context)!.forgotPasswordSubtitle,
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: Colors.grey.shade600,
                          height: 1.5,
                        ),
                      ),

                      verticalSpace(32),

                      AppTextField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,

                        validator: (v) => v!.isValidEmail()
                            ? null
                            : S.of(context)!.invalidEmail,
                        onChanged: (v) {
                          context.read<AuthBloc>().add(EmailChanged(v));
                        },
                        hint: S.of(context)!.email,
                      ),

                      const SizedBox(height: 24),

                      BlocBuilder<AuthBloc, AuthState>(
                        builder: (context, state) {
                          final isLoading =
                              state.submission.status == AuthStatus.loading;

                          return SizedBox(
                            width: double.infinity,
                            height: 52,
                            child: ElevatedButton(
                              onPressed:
                                  state.form.email.isValidEmail() && !isLoading
                                  ? () {
                                      HapticFeedback.lightImpact();
                                      if (_formKey.currentState!.validate()) {
                                        context.read<AuthBloc>().add(
                                          ResetPasswordSubmitted(),
                                        );
                                      }
                                    }
                                  : null,
                              style: ElevatedButton.styleFrom(
                                elevation: 0,
                                backgroundColor: Colors.black,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(26),
                                ),
                              ),
                              child: isLoading
                                  ? const SizedBox(
                                      height: 18,
                                      width: 18,
                                      child: CircularProgressIndicator(
                                        strokeWidth: 2,
                                        color: AppColors.white,
                                      ),
                                    )
                                  : Text(
                                      S.of(context)!.resetPassword,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.white,
                                      ),
                                    ),
                            ),
                          );
                        },
                      ),

                      verticalSpace(48),
                    ],
                  ),
                ),
              ),

              Positioned(
                top: 12,
                left: 12,
                child: Material(
                  color: Colors.grey.shade200,
                  shape: const CircleBorder(),
                  child: IconButton(
                    icon: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      size: 18,
                    ),
                    onPressed: () {
                      log("message");
                      getIt<NavigationService>().pop();
                    },
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
