import 'package:flutter/material.dart';
import 'package:i_store/core/theme/app_theme.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
import 'package:i_store/l10n/l10n.dart';

class EmptyCart extends StatelessWidget {
  const EmptyCart({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.shopping_cart_outlined,
              size: 64,
              color: AppTheme.textSecondary,
            ),
            verticalSpace(16),
            Text(
              S.of(context)!.cartEmptyTitle,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            verticalSpace(8),
            Text(
              S.of(context)!.wishlistEmptySubtitle,
              textAlign: TextAlign.center,
              style: TextStyle(color: AppTheme.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}