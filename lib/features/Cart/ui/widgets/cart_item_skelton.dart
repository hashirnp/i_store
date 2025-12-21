import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:i_store/core/theme/app_theme.dart';
import 'package:i_store/core/widgets/size_widgets.dart';

class CartItemTileSkeleton extends StatelessWidget {
  const CartItemTileSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: Colors.grey.shade300,
      highlightColor: Colors.grey.shade100,
      child: Container(
        margin: const EdgeInsets.all(8),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppTheme.surfaceColor,
          borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _box(width: 72, height: 50, radius: 14),

            horizontalSpace(14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _box(height: 14, width: double.infinity),
                  verticalSpace(6),
                  _box(height: 14, width: 140),
                  verticalSpace(10),
                  _box(height: 14, width: 80),
                ],
              ),
            ),

            Column(
              children: [
                _box(width: 34, height: 34, radius: 10),
                verticalSpace(6),
                _box(width: 20, height: 14),
                verticalSpace(6),
                _box(width: 34, height: 34, radius: 10),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _box({double? width, double? height, double radius = 8}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
      ),
    );
  }
}
