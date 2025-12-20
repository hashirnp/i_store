import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
import 'package:i_store/features/Auth/bloc/auth_bloc.dart';
import 'package:i_store/features/Auth/bloc/auth_state.dart';
import 'package:i_store/l10n/l10n.dart';

class PasswordRules extends StatelessWidget {
  const PasswordRules({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      buildWhen: (p, c) => p.form.password.value != c.form.password.value,
      builder: (context, state) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _RuleItem(
              label: S.of(context)!.passwordMinLength,
              isValid: state.form.password.hasMinLength,
            ),
            _RuleItem(
              label: S.of(context)!.passwordUppercase,
              isValid: state.form.password.hasUpperCase,
            ),
            _RuleItem(
              label: S.of(context)!.passwordLowercase,
              isValid: state.form.password.hasLowerCase,
            ),
            _RuleItem(
              label: S.of(context)!.passwordNumber,
              isValid: state.form.password.hasDigit,
            ),
          ],
        );
      },
    );
  }
}

class _RuleItem extends StatelessWidget {
  final String label;
  final bool isValid;

  const _RuleItem({required this.label, required this.isValid});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          isValid ? Icons.check_circle : Icons.circle_outlined,
          color: isValid ? Colors.green : Colors.grey,
          size: 16,
        ),
        horizontalSpace(8),
        Text(
          label,
          style: TextStyle(
            color: isValid ? Colors.green : Colors.grey,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
