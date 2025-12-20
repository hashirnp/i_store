import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/di/service_locator.dart';
import 'package:i_store/core/navigation/navigation_service.dart';
import 'package:i_store/core/widgets/custom_loading_dialog_with_text.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
import 'package:i_store/features/Cart/bloc/cart_bloc.dart';
import 'package:i_store/features/Cart/bloc/cart_state.dart';
import 'package:i_store/features/Cart/ui/widgets/cart_item_title.dart';
import 'package:i_store/features/Cart/ui/widgets/check_out_bar.dart';
import 'package:i_store/features/Cart/ui/widgets/empty_cart.dart';
import 'package:i_store/features/Checkout/bloc/check_out_bloc.dart';
import 'package:i_store/features/Checkout/bloc/check_out_state.dart';
import 'package:i_store/features/Product/ui/pages/product_detail_page.dart';
import 'package:i_store/features/Product/ui/widgets/product_skeleton.dart';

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
              barrierDismissible: false, 
              builder: (_) => const CustomLoadingDialogWithText(
                title: 'Initiating Payment...',
              ),
            );
          }

          if (state.status == CheckoutStatus.success ||
              state.status == CheckoutStatus.failure) {
            if (Navigator.canPop(context)) {
              Navigator.pop(context); 
            }
          }
        },
        child: BlocBuilder<CartBloc, CartState>(
          builder: (context, state) {
            if (state.status == CartStatus.loading) {
              return const ProductSkeleton();
            }

            if (state.items.isEmpty) {
              return const EmptyCart();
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
                    child: CheckoutBar(cartState: state),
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
