import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/utils/extensions.dart';
import 'package:i_store/core/widgets/password_rules.dart';
import 'package:i_store/features/Auth/bloc/auth_bloc.dart';
import 'package:i_store/features/Auth/bloc/auth_event.dart';
import 'package:i_store/features/Auth/bloc/auth_state.dart';
import 'package:i_store/features/Auth/ui/widgets/app_text_field.dart';
import 'package:i_store/l10n/l10n.dart';

class CreateAccountForm extends StatefulWidget {
  const CreateAccountForm({super.key});

  @override
  State<CreateAccountForm> createState() => _CreateAccountFormState();
}

class _CreateAccountFormState extends State<CreateAccountForm> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(AuthFormInitialized());
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Column(
        children: [
          AppTextField(
            controller: _nameController,
            hint: S.of(context)!.name,
            onChanged: (v) => context.read<AuthBloc>().add(NameChanged(v)),
          ),

          const SizedBox(height: 16),

          AppTextField(
            controller: _emailController,
            hint: S.of(context)!.email,
            onChanged: (v) => context.read<AuthBloc>().add(EmailChanged(v)),
            validator: (v) =>
                v!.isValidEmail() ? null : S.of(context)!.invalidEmail,
          ),

          const SizedBox(height: 16),

          AppTextField(
            controller: _passwordController,
            hint: S.of(context)!.password,
            obscureText: true,
            onChanged: (v) => context.read<AuthBloc>().add(PasswordChanged(v)),
          ),

          const SizedBox(height: 12),
          const PasswordRules(),
          const SizedBox(height: 24),

          BlocConsumer<AuthBloc, AuthState>(
            builder: (context, state) {
              return ElevatedButton(
                onPressed:
                    state.form.isRegisterValid &&
                        state.submission.status != AuthStatus.loading
                    ? () {
                        if (_formKey.currentState!.validate()) {
                          context.read<AuthBloc>().add(RegisterSubmitted());
                        }
                      }
                    : null,
                child: state.submission.status == AuthStatus.loading
                    ? const CircularProgressIndicator(strokeWidth: 0.5)
                    : Text(S.of(context)!.createAccount),
              );
            },
            listener: (BuildContext context, AuthState state) {
              if (state.submission.status == AuthStatus.failure) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      state.submission.error ??
                          S.of(context)!.registrationFailed,
                    ),
                  ),
                );
              }
            },
          ),
        ],
      ),
    );
  }
}
