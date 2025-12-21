import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/di/service_locator.dart';
import 'package:i_store/core/navigation/navigation_service.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
import 'package:i_store/features/Product/bloc/product_bloc.dart';
import 'package:i_store/features/Product/domain/entities/prodcut.dart';
import 'package:i_store/features/Product/ui/widgets/add_to_cart.dart';
import 'package:i_store/l10n/l10n.dart';

class ProductDetailPage extends StatefulWidget {
  final Product product;

  const ProductDetailPage({super.key, required this.product});

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  @override
  void initState() {
    super.initState();

    final category = widget.product.category;
    final id = widget.product.id;

    if (category != null && id != null) {
      context.read<ProductBloc>().add(
        GetSimilarProducts(category: category, currentProductId: id),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.product.title ?? ''),
        centerTitle: true,
      ),

      body: ListView(
        scrollDirection: Axis.vertical,
        shrinkWrap: true,
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Image.network(
                widget.product.image ?? '',
                height: 220,
                fit: BoxFit.contain,
              ),
            ),
          ),

          verticalSpace(24),

          Text(
            widget.product.title ?? '',
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),

          verticalSpace(8),

          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Text(
                "₹${widget.product.price?.toStringAsFixed(2) ?? '--'}",
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  color: Colors.green,
                  fontWeight: FontWeight.w600,
                ),
              ),
              if (widget.product.rating != null)
                Column(
                  mainAxisAlignment: .end,
                  crossAxisAlignment: .end,
                  children: [
                    Row(
                      children: List.generate(5, (index) {
                        final filled =
                            index < widget.product.rating!.rate!.round();
                        return Icon(
                          filled
                              ? Icons.star_rounded
                              : Icons.star_border_rounded,
                          color: Colors.amber,
                          size: 18,
                        );
                      }),
                    ),
                    Text(
                      "(${widget.product.rating!.count})",
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
            ],
          ),

          verticalSpace(16),

          Text(
            "Description",
            style: Theme.of(
              context,
            ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600),
          ),

          verticalSpace(8),

          Text(
            widget.product.description ?? '',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              height: 1.5,
              color: Colors.grey.shade800,
            ),
          ),

          verticalSpace(24),

          AddToCartSection(product: widget.product),

          SimilarProducts(),
        ],
      ),
    );
  }
}

class SimilarProducts extends StatelessWidget {
  const SimilarProducts({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductBloc, ProductState>(
      buildWhen: (previous, current) {
        if (previous is ProductLoaded && current is ProductLoaded) {
          return previous.similarProducts != current.similarProducts;
        }
        return false;
      },
      builder: (context, state) {
        if (state is! ProductLoaded || state.similarProducts.isEmpty) {
          return const SizedBox.shrink();
        }

        final similar = state.similarProducts;

        return Container(
          height: 200,
          padding: const EdgeInsets.only(bottom: kBottomNavigationBarHeight),
          margin: const EdgeInsets.only(top: 12),
          child: Column(
            mainAxisAlignment: .start,
            crossAxisAlignment: .start,
            children: [
              Text(
                S.of(context)!.similarProducts,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                ),
              ),
              Expanded(
                child: ListView.separated(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  physics: const BouncingScrollPhysics(),
                  itemCount: similar.length,
                  separatorBuilder: (_, i) => const SizedBox(width: 12),
                  itemBuilder: (ctx, index) {
                    final product = similar[index];

                    return GestureDetector(
                      onTap: () => getIt<NavigationService>().push(
                        ProductDetailPage(product: product),
                      ),
                      child: Container(
                        width: 120,
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          children: [
                            Expanded(
                              child: Image.network(
                                product.image ?? '',
                                fit: BoxFit.contain,
                                errorBuilder: (_, o, s) =>
                                    const Icon(Icons.image),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              product.title ?? '',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(fontSize: 13),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
