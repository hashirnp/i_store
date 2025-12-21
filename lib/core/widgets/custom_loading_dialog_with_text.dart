import 'package:flutter/material.dart';
import 'package:i_store/core/theme/app_colors.dart';
import 'package:i_store/core/widgets/loading_widget.dart';
import 'package:i_store/core/widgets/size_widgets.dart';

class CustomLoadingDialogWithText extends StatelessWidget {
  final String title;

  const CustomLoadingDialogWithText({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: Center(
        child: Container(
          constraints: const BoxConstraints(minWidth: 220, minHeight: 120),
          padding: const EdgeInsets.all(20),
          margin: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: AppColors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.15),
                blurRadius: 12,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const LoadingWidget(),
              verticalSpace(16),
              Text(title, textAlign: TextAlign.center),
            ],
          ),
        ),
      ),
    );
  }
}
