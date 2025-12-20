import 'package:flutter/material.dart';
import 'package:i_store/core/theme/app_colors.dart';
import 'package:i_store/core/widgets/size_widgets.dart';

import 'package:top_snackbar_flutter/custom_snack_bar.dart';

class ErrorToast extends StatelessWidget {
  final String? message;
  final int? maxLines;
  const ErrorToast({super.key, required this.message, this.maxLines});

  @override
  Widget build(BuildContext context) {
    if (message == null || message == "" || message!.isEmpty) {
      return verticalSpace(0);
    }
    return CustomSnackBar.error(
      boxShadow: [],
      backgroundColor:
          AppColors.primary, //const Color.fromARGB(255, 229, 113, 116),
      message: message ?? "",
      maxLines: maxLines ?? 2,
    );
  }
}

class SuccessToast extends StatelessWidget {
  final String? message;
  final int? maxLines;
  const SuccessToast({super.key, required this.message, this.maxLines});

  @override
  Widget build(BuildContext context) {
    return CustomSnackBar.info(
      backgroundColor: AppColors.primary,
      icon: const SizedBox(),
      message: message ?? "",
      maxLines: maxLines ?? 2,
    );
  }
}
