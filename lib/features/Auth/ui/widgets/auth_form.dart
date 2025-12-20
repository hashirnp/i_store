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
import 'package:i_store/features/Auth/ui/pages/create_account_page.dart';
import 'package:i_store/features/Auth/ui/pages/forgot_password_page.dart';
import 'package:i_store/l10n/l10n.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

class AuthForm extends StatefulWidget {
  const AuthForm({super.key});

  @override
  State<AuthForm> createState() => _AuthFormState();
}

class _AuthFormState extends State<AuthForm> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    context.read<AuthBloc>().add(AuthFormInitialized());
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthBloc, AuthState>(
      listenWhen: (p, c) => p.submission.status != c.submission.status,
      listener: (context, state) {
        if (state.submission.status == AuthStatus.failure) {
          showTopSnackBar(
            Overlay.of(context),
            ErrorToast(maxLines: 3, message: state.submission.error!),
            snackBarPosition: SnackBarPosition.top,
            padding: const EdgeInsets.all(30),
          );
        }
      },
      builder: (context, state) {
        return Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _emailController,
                decoration: InputDecoration(
                  hintText: S.of(context)!.email,
                  fillColor: AppColors.grey.withValues(alpha: 0.1),
                ),
                onChanged: (value) {
                  context.read<AuthBloc>().add(EmailChanged(value));
                },
                validator: (val) {
                  if (!val!.isValidEmail()) {
                    return S.of(context)!.enterValidEmail;
                  }
                  return null;
                },
              ),

              verticalSpace(16),

              TextFormField(
                controller: _passwordController,
                obscureText: true,
                onChanged: (value) {
                  context.read<AuthBloc>().add(PasswordChanged(value));
                },
                decoration: InputDecoration(
                  hintText: S.of(context)!.password,
                  fillColor: AppColors.grey.withValues(alpha: 0.1),
                ),
                validator: (val) {
                  if (!val!.isValidPassword) {
                    return S.of(context)!.enterValidPassword;
                  }
                  return null;
                },
              ),

              verticalSpace(12),
              // const PasswordRules(),
              // verticalSpace(12),
              ElevatedButton(
                onPressed:
                    state.form.isLoginValid &&
                        state.submission.status != AuthStatus.loading
                    ? () {
                        if (_formKey.currentState!.validate()) {
                          context.read<AuthBloc>().add(LoginSubmitted());
                        }
                      }
                    : null,
                child: state.submission.status == AuthStatus.loading
                    ? const CircularProgressIndicator(strokeWidth: 0.5)
                    : Text(S.of(context)!.signIn),
              ),

              verticalSpace(16),

              OutlinedButton(
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.resolveWith<Color?>((
                    Set<WidgetState> states,
                  ) {
                    return AppColors.grey.withValues(
                      alpha: 0.1,
                    ); // Default color
                  }),
                ),
                onPressed: () {
                  getIt<NavigationService>().push(const ForgotPasswordPage());
                },
                child: Text(S.of(context)!.forgetPassword),
              ),

              verticalSpace(12),

              OutlinedButton(
                onPressed: () {
                  getIt<NavigationService>().push(CreateAccountPage());
                  _emailController.clear();
                  _passwordController.clear();
                },
                child: Text(S.of(context)!.createAccount),
              ),
            ],
          ),
        );
      },
    );
  }
}
