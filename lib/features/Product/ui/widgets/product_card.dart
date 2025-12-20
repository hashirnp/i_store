import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:i_store/core/di/service_locator.dart';
import 'package:i_store/core/navigation/navigation_service.dart';
import 'package:i_store/core/theme/app_colors.dart';
import 'package:i_store/core/widgets/loading_widget.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
import 'package:i_store/features/Product/domain/entities/prodcut.dart';
import 'package:i_store/features/Product/ui/pages/product_detail_page.dart';

class ProductCard extends StatelessWidget {
  final Product item;
  final int index;

  const ProductCard({super.key, required this.item, required this.index});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        getIt<NavigationService>().push(ProductDetailPage(product: item));
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _ProductImage(item: item, index: index),
          verticalSpace(12),
          Text(
            item.title ?? '',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          verticalSpace(3),
          Text(
            "\$${item.price ?? 0}",
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
        ],
      ),
    );
  }
}

class _ProductImage extends StatelessWidget {
  final Product item;
  final int index;

  const _ProductImage({required this.item, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 175,
      decoration: BoxDecoration(
        color: AppColors.dashboardColors[index % 4].withValues(alpha: 0.75),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Stack(
        children: [
          //  Product Image
          Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.all(24),
            child: Image.network(
              item.image ?? '',
              fit: BoxFit.contain,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return LoadingWidget();
              },
            ),
          ),
          Positioned(
            top: 12,
            right: 12,
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: Icon(CupertinoIcons.heart, size: 18, color: Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}
