import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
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
    return BlocListener<AuthBloc, AuthState>(
      listenWhen: (previous, current) =>
          previous.submission != current.submission,
      listener: (context, state) {
        if (state.submission.status == AuthStatus.success) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            showTopSnackBar(
              Overlay.of(context),
              ErrorToast(maxLines: 3, message: S.of(context)!.passwordLinkSend),
              snackBarPosition: SnackBarPosition.top,
              padding: const EdgeInsets.all(30),
            );
          });
        }
      },
      child: Scaffold(
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final maxHeight = constraints.maxHeight;

              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: .center,
                    mainAxisAlignment: .center,
                    children: [
                      // verticalSpace(maxHeight * 0.05),
                      verticalSpace(maxHeight * 0.05),

                      Row(
                        mainAxisAlignment: .spaceBetween,
                        children: [
                          IconButton(
                            onPressed: () => getIt<NavigationService>().pop(),
                            icon: Icon(Icons.chevron_left, size: 32),
                          ),
                          // Spacer(),
                          Text(
                            S.of(context)!.forgetPassword,

                            style: Theme.of(context).textTheme.titleMedium
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                          Spacer(),
                        ],
                      ),

                      verticalSpace(maxHeight * 0.3),

                      // const AuthForm(),
                      AppTextField(
                        controller: _emailController,
                        hint: S.of(context)!.email,
                        onChanged: (v) =>
                            context.read<AuthBloc>().add(EmailChanged(v)),
                        validator: (v) => v!.isValidEmail()
                            ? null
                            : S.of(context)!.invalidEmail,
                      ),
                      verticalSpace(24),
                      BlocBuilder<AuthBloc, AuthState>(
                        builder: (context, state) {
                          return ElevatedButton(
                            onPressed: state.form.email.isValidEmail()
                                ? () {
                                    if (_formKey.currentState!.validate()) {
                                      context.read<AuthBloc>().add(
                                        ResetPasswordSubmitted(),
                                      );
                                    }
                                  }
                                : null,
                            child: state.submission.status == AuthStatus.loading
                                ? const CircularProgressIndicator(
                                    strokeWidth: 0.5,
                                    color: AppColors.white,
                                  )
                                : Text(S.of(context)!.resetPassword),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
