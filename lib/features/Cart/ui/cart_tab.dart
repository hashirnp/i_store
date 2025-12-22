import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/di/service_locator.dart';
import 'package:i_store/core/navigation/navigation_service.dart';
import 'package:i_store/core/payment/bloc/payment_bloc.dart';
import 'package:i_store/core/payment/bloc/payment_state.dart';
import 'package:i_store/core/widgets/custom_loading_dialog_with_text.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
import 'package:i_store/features/Cart/bloc/cart_bloc.dart';
import 'package:i_store/features/Cart/bloc/cart_state.dart';
import 'package:i_store/features/Cart/ui/widgets/cart_item_tile.dart';
import 'package:i_store/features/Cart/ui/widgets/cart_skelton.dart';
import 'package:i_store/features/Cart/ui/widgets/check_out_bar.dart';
import 'package:i_store/features/Cart/ui/widgets/empty_cart.dart';
import 'package:i_store/features/Product/ui/pages/product_detail_page.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  static const double _checkoutBarHeight = 175;

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: BlocListener<PaymentBloc, PaymentState>(
        listenWhen: (previous, current) =>
            previous.loading != current.loading ||
            previous.success != current.success ||
            previous.error != current.error,
        listener: (context, state) {
          if (state.loading) {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (_) => const CustomLoadingDialogWithText(
                title: 'Initiating Payment...',
              ),
            );
          }

          if (!state.loading &&
              (state.success != null || state.error != null)) {
            if (getIt<NavigationService>().canPop()) {
              getIt<NavigationService>().pop();
            }
          }
        },

        child: BlocBuilder<CartBloc, CartState>(
          builder: (context, state) {
            if (state.status == CartStatus.loading) {
              return const CartSkeleton();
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
                    CartPage._checkoutBarHeight + 16,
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
                    height: CartPage._checkoutBarHeight,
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
