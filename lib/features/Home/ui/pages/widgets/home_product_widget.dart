import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/features/Product/bloc/product_bloc.dart';
import 'package:i_store/features/Product/ui/widgets/empty_product_widget.dart';
import 'package:i_store/features/Product/ui/widgets/product_card.dart';
import 'package:i_store/features/Product/ui/widgets/product_error_widget.dart';
import 'package:i_store/features/Product/ui/widgets/product_skeleton.dart';

class HomeProductWidget extends StatelessWidget {
  final bool isFromSearch;
  const HomeProductWidget({super.key, required this.isFromSearch});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductBloc, ProductState>(
      builder: (context, state) {
        if (state is ProductLoading) {
          return const ProductSkeleton();
        }

        if (state is ProductError) {
          return ProductErrorWidget(
            message: state.message,
            onRetry: () {
              context.read<ProductBloc>().add(LoadProducts());
            },
          );
        }

        if (state is ProductLoaded) {
          if (isFromSearch && state.products.isEmpty) {
            return const EmptyProductWidget();
          }
          if (!isFromSearch && state.allProducts.isEmpty) {
            return const EmptyProductWidget();
          }
          return GridView.builder(
            padding: const EdgeInsets.all(16),
            shrinkWrap: true,
            scrollDirection: Axis.vertical,
            physics: const BouncingScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.699,
            ),
            itemCount: isFromSearch
                ? state.products.length
                : state.allProducts.length,
            itemBuilder: (context, index) {
              return ProductCard(
                item: isFromSearch
                    ? state.products[index]
                    : state.allProducts[index],
                index: index,
              );
            },
          );
        }

        return const SizedBox.shrink();
      },
    );
  }
}
