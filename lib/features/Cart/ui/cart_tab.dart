import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/di/service_locator.dart';
import 'package:i_store/core/navigation/navigation_service.dart';
import 'package:i_store/core/theme/app_colors.dart';
import 'package:i_store/core/theme/app_theme.dart';
import 'package:i_store/core/widgets/custom_loading_dialog_with_text.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
import 'package:i_store/features/Cart/bloc/cart_bloc.dart';
import 'package:i_store/features/Cart/bloc/cart_state.dart';
import 'package:i_store/features/Cart/ui/widgets/cart_item_title.dart';
import 'package:i_store/features/Cart/ui/widgets/check_out_bar.dart';
import 'package:i_store/features/Checkout/bloc/check_out_bloc.dart';
import 'package:i_store/features/Checkout/bloc/check_out_state.dart';
import 'package:i_store/features/Product/ui/pages/product_detail_page.dart';
import 'package:i_store/features/Product/ui/widgets/product_skeleton.dart';
import 'package:i_store/l10n/l10n.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  static const double _checkoutBarHeight = 175;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocListener<CheckoutBloc, CheckoutState>(
        listenWhen: (previous, current) => previous.status != current.status,
        listener: (context, state) {
          if (state.status == CheckoutStatus.processing) {
            showDialog(
              context: context,
              barrierDismissible: false, // prevent dismiss
              builder: (_) => const CustomLoadingDialogWithText(
                title: 'Initiating Payment...',
              ),
            );
          }

          if (state.status == CheckoutStatus.success ||
              state.status == CheckoutStatus.failure) {
            if (Navigator.canPop(context)) {
              Navigator.pop(context); // close loading dialog
            }
          }
        },
        child: BlocBuilder<CartBloc, CartState>(
          builder: (context, state) {
            if (state.status == CartStatus.loading) {
              return const ProductSkeleton();
            }

            if (state.items.isEmpty) {
              return const _EmptyCart();
            }

            return Stack(
              children: [
                ListView.separated(
                  padding: const EdgeInsets.fromLTRB(
                    16,
                    16,
                    16,
                    _checkoutBarHeight + 16,
                  ),
                  itemCount: state.items.length,
                  separatorBuilder: (_, _) => verticalSpace(8),
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () => getIt<NavigationService>().push(
                        ProductDetailPage(product: state.items[index].product),
                      ),
                      child: CartItemTile(item: state.items[index]),
                    );
                  },
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: SizedBox(
                    height: _checkoutBarHeight,
                    child: const CheckoutBar(),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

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

class CheckOutTextWidget extends StatelessWidget {
  final String label;
  final String value;
  final bool isBold;
  const CheckOutTextWidget({
    super.key,
    required this.label,
    required this.value,
    required this.isBold,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: .center,
      mainAxisAlignment: .spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            color: isBold ? AppColors.black : AppTheme.textSecondary,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            fontSize: isBold ? 16 : 14,
          ),
        ),

        Text(
          value,
          style: TextStyle(
            color: isBold ? AppColors.black : AppTheme.textSecondary,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            fontSize: isBold ? 16 : 14,
          ),
        ),
      ],
    );
  }
}
