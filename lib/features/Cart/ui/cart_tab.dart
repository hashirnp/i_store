import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/di/service_locator.dart';
import 'package:i_store/core/navigation/navigation_service.dart';
import 'package:i_store/core/theme/app_colors.dart';
import 'package:i_store/core/theme/app_theme.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
import 'package:i_store/features/Cart/bloc/cart_bloc.dart';
import 'package:i_store/features/Cart/bloc/cart_state.dart';
import 'package:i_store/features/Cart/ui/widgets/cart_item_title.dart';
import 'package:i_store/features/Product/ui/pages/product_detail_page.dart';
import 'package:i_store/l10n/l10n.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  static const double _checkoutBarHeight = 175;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocBuilder<CartBloc, CartState>(
        builder: (context, state) {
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
                  _checkoutBarHeight + 16, // 🔥 KEY FIX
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
                  child: const _CheckoutBar(),
                ),
              ),
            ],
          );
        },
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
            const SizedBox(height: 16),
            const Text(
              "Your cart is empty",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            const Text(
              "Looks like you haven't added anything yet.",
              textAlign: TextAlign.center,
              style: TextStyle(color: AppTheme.textSecondary),
            ),
          ],
        ),
      ),
    );
  }
}

class _CheckoutBar extends StatelessWidget {
  const _CheckoutBar();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 175,
      alignment: Alignment.bottomCenter,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 12,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: BlocBuilder<CartBloc, CartState>(
        builder: (context, state) {
          return Column(
            mainAxisAlignment: .end,
            spacing: 8,
            children: [
              CheckOutTextWidget(
                isBold: false,
                label: S.of(context)!.subtotal,
                value: "\$${state.totalPrice.toStringAsFixed(2)}",
              ),

              CheckOutTextWidget(
                isBold: false,
                label: S.of(context)!.delivery,
                value: "Free",
              ),
              // verticalSpace(8),
              CheckOutTextWidget(
                isBold: true,
                label: S.of(context)!.estimatedTotal,
                value: "\$${state.totalPrice.toStringAsFixed(2)}",
              ),

              GestureDetector(
                onTap: () {},
                child: Container(
                  height: 48,
                  padding: const EdgeInsets.symmetric(horizontal: 28),
                  decoration: BoxDecoration(
                    color: AppColors.black,
                    borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.black.withValues(alpha: .35),
                        blurRadius: 12,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  alignment: .center,
                  child: Text(
                    S.of(context)!.checkOut,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: .w600,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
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
