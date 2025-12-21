import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/di/service_locator.dart';
import 'package:i_store/core/navigation/navigation_service.dart';
import 'package:i_store/core/theme/app_colors.dart';
import 'package:i_store/core/widgets/custom_toast.dart';
import 'package:i_store/core/widgets/loading_widget.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
import 'package:i_store/features/Cart/bloc/cart_bloc.dart';
import 'package:i_store/features/Cart/bloc/cart_event.dart';
import 'package:i_store/features/Cart/bloc/cart_state.dart';
import 'package:i_store/features/Product/domain/entities/prodcut.dart';
import 'package:i_store/features/Product/ui/pages/product_detail_page.dart';
import 'package:i_store/features/Wishlist/bloc/wish_bloc.dart';
import 'package:i_store/features/Wishlist/bloc/wish_event.dart';
import 'package:i_store/features/Wishlist/bloc/wish_state.dart';
import 'package:i_store/l10n/l10n.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

class ProductCard extends StatelessWidget {
  final Product item;
  final int index;
  final bool showCartButton;

  const ProductCard({
    super.key,
    required this.item,
    required this.index,
    this.showCartButton = false,
  });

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
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Text(
                "₹${item.price ?? 0}",
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              if (showCartButton)
                BlocListener<CartBloc, CartState>(
                  listener: (context, state) {
                    if (state.error != null &&
                        state.status == CartStatus.failure) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        showTopSnackBar(
                          Overlay.of(context),
                          AppToast(
                            message: state.error!,
                            type: ToastType.error,
                          ),
                          snackBarPosition: SnackBarPosition.top,
                          padding: const EdgeInsets.all(30),
                        );
                      });
                    }
                  },
                  child: TextButton(
                    onPressed: () {
                      context.read<CartBloc>().add(AddToCart(item));
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 8,
                        horizontal: 12,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.black,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        S.of(context)!.addToCart,
                        style: TextStyle(color: AppColors.white),
                      ),
                    ),
                  ),
                ),
            ],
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
    return BlocListener<WishListBloc, WishListState>(
      listenWhen: (previous, current) => previous.status != current.status,
      listener: (context, state) {
        if (state.status == WishStatus.failure) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            showTopSnackBar(
              Overlay.of(context),
              AppToast(message: state.error!, type: ToastType.error),
              snackBarPosition: SnackBarPosition.top,
              padding: const EdgeInsets.all(30),
            );
          });
        }
      },
      child: Container(
        height: 175,
        decoration: BoxDecoration(
          color: AppColors.dashboardColors[index % 4].withValues(alpha: 0.75),
          borderRadius: BorderRadius.circular(28),
        ),
        child: Stack(
          children: [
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
            BlocBuilder<WishListBloc, WishListState>(
              buildWhen: (previous, current) =>
                  previous.items.length != current.items.length,
              builder: (context, state) {
                final bool isOnWishList = state.items.any(
                  (e) => e.id == item.id,
                );

                return Positioned(
                  top: 12,
                  right: 12,
                  child: Material(
                    color: Colors.white,
                    shape: const CircleBorder(),
                    elevation: 2,
                    child: InkWell(
                      customBorder: const CircleBorder(),
                      onTap: () {
                        if (isOnWishList) {
                          context.read<WishListBloc>().add(
                            RemoveFromWishList(productId: item.id.toString()),
                          );
                        } else {
                          context.read<WishListBloc>().add(
                            AddToWishList(product: item),
                          );
                        }
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(6),
                        child: Icon(
                          isOnWishList
                              ? CupertinoIcons.heart_fill
                              : CupertinoIcons.heart,
                          size: 20,
                          color: isOnWishList ? AppColors.red : AppColors.black,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
