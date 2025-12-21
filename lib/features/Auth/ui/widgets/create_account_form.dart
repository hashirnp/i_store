import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/utils/extensions.dart';
import 'package:i_store/core/widgets/password_rules.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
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

  final _nameFocus = FocusNode();
  final _emailFocus = FocusNode();
  final _passwordFocus = FocusNode();

  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    context.read<AuthBloc>().add(AuthFormInitialized());
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _nameFocus.dispose();
    _emailFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Form(
      key: _formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(S.of(context)!.name, style: theme.textTheme.labelMedium),
          verticalSpace(6),
          AppTextField(
            controller: _nameController,
            focusNode: _nameFocus,
            keyboardType: TextInputType.name,
            textInputAction: TextInputAction.next,
            hint: S.of(context)!.name,
            onChanged: (v) => context.read<AuthBloc>().add(NameChanged(v)),
            onSubmitted: (_) =>
                FocusScope.of(context).requestFocus(_emailFocus),
          ),

          verticalSpace(20),

          Text(S.of(context)!.email, style: theme.textTheme.labelMedium),
          verticalSpace(6),
          AppTextField(
            controller: _emailController,
            focusNode: _emailFocus,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            hint: S.of(context)!.email,
            onChanged: (v) => context.read<AuthBloc>().add(EmailChanged(v)),
            validator: (v) =>
                v!.isValidEmail() ? null : S.of(context)!.invalidEmail,
            onSubmitted: (_) =>
                FocusScope.of(context).requestFocus(_passwordFocus),
          ),

          verticalSpace(20),

          Text(S.of(context)!.password, style: theme.textTheme.labelMedium),
          verticalSpace(6),
          AppTextField(
            controller: _passwordController,
            focusNode: _passwordFocus,
            keyboardType: TextInputType.visiblePassword,
            textInputAction: TextInputAction.done,
            hint: S.of(context)!.password,
            obscureText: _obscurePassword,
            onChanged: (v) => context.read<AuthBloc>().add(PasswordChanged(v)),
            suffixIcon: IconButton(
              onPressed: () {
                setState(() {
                  _obscurePassword = !_obscurePassword;
                });
              },
              icon: Icon(
                _obscurePassword
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
              ),
            ),
          ),

          verticalSpace(12),
          const PasswordRules(),

          verticalSpace(28),

          BlocBuilder<AuthBloc, AuthState>(
            builder: (context, state) {
              final isLoading = state.submission.status == AuthStatus.loading;

              return SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: state.form.isRegisterValid && !isLoading
                      ? () {
                          if (_formKey.currentState!.validate()) {
                            context.read<AuthBloc>().add(RegisterSubmitted());
                          }
                        }
                      : null,
                  child: isLoading
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Text(
                          S.of(context)!.createAccount,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
