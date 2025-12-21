import 'package:flutter/material.dart';
import 'package:i_store/core/widgets/size_widgets.dart';

enum ToastType { success, error, info }

class AppToast extends StatelessWidget {
  final String message;
  final ToastType type;
  final int maxLines;

  const AppToast({
    super.key,
    required this.message,
    required this.type,
    this.maxLines = 2,
  });

  @override
  Widget build(BuildContext context) {
    if (message.trim().isEmpty) {
      return const SizedBox.shrink();
    }

    final _ToastStyle style = _ToastStyle.from(type);

    return Material(
      color: Colors.transparent,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: style.backgroundColor,
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.12),
              blurRadius: 18,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(style.icon, color: style.iconColor, size: 22),

            horizontalSpace(12),

            Expanded(
              child: Text(
                message,
                maxLines: maxLines,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  height: 1.4,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ToastStyle {
  final Color backgroundColor;
  final Color iconColor;
  final IconData icon;

  const _ToastStyle({
    required this.backgroundColor,
    required this.iconColor,
    required this.icon,
  });

  factory _ToastStyle.from(ToastType type) {
    switch (type) {
      case ToastType.success:
        return const _ToastStyle(
          backgroundColor: Color(0xFF16A34A), // green-600
          iconColor: Colors.white,
          icon: Icons.check_circle_outline,
        );

      case ToastType.error:
        return const _ToastStyle(
          backgroundColor: Color(0xFFDC2626), // red-600
          iconColor: Colors.white,
          icon: Icons.error_outline,
        );

      case ToastType.info:
        return const _ToastStyle(
          backgroundColor: Color(0xFF2563EB), // blue-600
          iconColor: Colors.white,
          icon: Icons.info_outline,
        );
    }
  }
}
