import 'package:flutter/material.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
import 'package:i_store/features/Product/domain/entities/prodcut.dart';
import 'package:i_store/features/Product/ui/widgets/add_to_cart.dart';

class ProductDetailPage extends StatelessWidget {
  final Product product;

  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(product.title ?? ''), centerTitle: true),

      // 🔹 Scrollable content (NO overflow)
      body: ListView(
        scrollDirection: Axis.vertical,
        shrinkWrap: true,
        padding: const EdgeInsets.all(16),
        children: [
          // Product Image
          Center(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Image.network(
                product.image ?? '',
                height: 220,
                fit: BoxFit.contain,
              ),
            ),
          ),

          verticalSpace(24),

          // Title
          Text(
            product.title ?? '',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),

          verticalSpace(8),

          // Price
          Text(
            "\$${product.price?.toStringAsFixed(2) ?? '--'}",
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: Colors.green,
              fontWeight: FontWeight.w600,
            ),
          ),

          verticalSpace(16),

          // Description header
          Text(
            "Description",
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          ),

          verticalSpace(8),

          // Description text
          Text(
            product.description ?? '',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              height: 1.5,
              color: Colors.grey.shade800,
            ),
          ),

          // AddToCartSection(product: product),
          verticalSpace(24),
          // Spacer(),
          AddToCartSection(product: product),
        ],
      ),
      // bottomNavigationBar: SafeArea(
      //   child: Container(
      //     height: 80,
      //     padding: const EdgeInsets.symmetric(horizontal: 16),
      //     decoration: BoxDecoration(
      //       color: Colors.white,
      //       boxShadow: [
      //         BoxShadow(
      //           color: Colors.black.withOpacity(0.05),
      //           blurRadius: 10,
      //           offset: const Offset(0, -2),
      //         ),
      //       ],
      //     ),
      //     child: AddToCartSection(product: product),
      //   ),
      // ),

      // 🔹 Fixed bottom action (BEST UX)
    );
  }
}
