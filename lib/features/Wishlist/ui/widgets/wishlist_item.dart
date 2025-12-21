import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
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
import 'package:i_store/l10n/l10n.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

class WishlistItem extends StatelessWidget {
  final Product item;

  const WishlistItem({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () {
        getIt<NavigationService>().push(ProductDetailPage(product: item));
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _WishlistThumbnail(item: item),
            verticalSpace(14),
            _WishlistDetails(item: item),
          ],
        ),
      ),
    );
  }
}

class _WishlistThumbnail extends StatelessWidget {
  final Product item;

  const _WishlistThumbnail({required this.item});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 86,
      height: 86,
      decoration: BoxDecoration(
        color: const Color(0xFFF4F5F7),
        borderRadius: BorderRadius.circular(14),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: Image.network(
          item.image ?? '',
          fit: BoxFit.contain,
          loadingBuilder: (_, child, loading) =>
              loading == null ? child : const LoadingWidget(),
        ),
      ),
    );
  }
}

class _WishlistDetails extends StatelessWidget {
  final Product item;

  const _WishlistDetails({required this.item});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.title ?? '',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              height: 1.3,
            ),
          ),

          verticalSpace(6),

          Text(
            "₹${item.price}",
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
          ),

          verticalSpace(12),

          Row(
            mainAxisAlignment: .center,
            crossAxisAlignment: .center,
            children: [
              _AddToCartButton(item: item),
              const Spacer(),
              _RemoveWishlistButton(item: item),
            ],
          ),
        ],
      ),
    );
  }
}

class _AddToCartButton extends StatelessWidget {
  final Product item;

  const _AddToCartButton({required this.item});

  @override
  Widget build(BuildContext context) {
    return BlocListener<CartBloc, CartState>(
      listener: (context, state) {
        if (state.status == CartStatus.failure && state.error != null) {
          showTopSnackBar(
            Overlay.of(context),
            AppToast(message: state.error!, type: ToastType.error),
            snackBarPosition: SnackBarPosition.top,
            padding: const EdgeInsets.all(30),
          );
        }
        if (state.status == CartStatus.success && state.message != null) {
          showTopSnackBar(
            Overlay.of(context),
            AppToast(message: state.message!, type: ToastType.success),
            snackBarPosition: SnackBarPosition.top,
            padding: const EdgeInsets.all(30),
          );
        }
      },
      child: SizedBox(
        height: 36,
        child: ElevatedButton(
          onPressed: () {
            HapticFeedback.lightImpact();
            context.read<CartBloc>().add(AddToCart(item));
          },

          style: ElevatedButton.styleFrom(
            minimumSize: Size(150, 100),
            backgroundColor: Colors.black,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 18),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            elevation: 0,
          ),
          child: Text(
            S.of(context)!.addToCart,
            style: TextStyle(fontSize: 13.5),
          ),
        ),
      ),
    );
  }
}

class _RemoveWishlistButton extends StatelessWidget {
  final Product item;

  const _RemoveWishlistButton({required this.item});

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () {
        context.read<WishListBloc>().add(
          RemoveFromWishList(productId: item.id.toString()),
        );
      },
      icon: const Icon(
        CupertinoIcons.heart_fill,
        size: 20,
        color: AppColors.red,
      ),
      splashRadius: 22,
    );
  }
}
