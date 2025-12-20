import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/di/service_locator.dart';
import 'package:i_store/core/navigation/navigation_service.dart';
import 'package:i_store/core/payment/payment_service.dart';
import 'package:i_store/core/theme/app_colors.dart';
import 'package:i_store/core/theme/app_theme.dart';
import 'package:i_store/core/widgets/custom_toast.dart';
import 'package:i_store/features/Cart/bloc/cart_bloc.dart';
import 'package:i_store/features/Cart/bloc/cart_state.dart';
import 'package:i_store/features/Cart/ui/cart_tab.dart';
import 'package:i_store/features/Checkout/bloc/check_out_bloc.dart';
import 'package:i_store/features/Checkout/bloc/check_out_event.dart';
import 'package:i_store/features/Checkout/bloc/check_out_state.dart';
import 'package:i_store/features/Order/ui/order_success_page.dart';
import 'package:i_store/l10n/l10n.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

class CheckoutBar extends StatefulWidget {
  const CheckoutBar({super.key});

  @override
  State<CheckoutBar> createState() => _CheckoutBarState();
}

class _CheckoutBarState extends State<CheckoutBar> {
  late final PaymentService _paymentService;

  @override
  void initState() {
    super.initState();

    _paymentService = getIt<PaymentService>();

    _paymentService.registerCallbacks(
      onSuccess: (response) {
        if (mounted) {
          context.read<CheckoutBloc>().add(PaymentSuccess(response.paymentId!));
        }
      },
      onError: (response) {
        if (mounted) {
          context.read<CheckoutBloc>().add(
            PaymentFailed(response.message ?? 'Payment failed'),
          );
        }
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CheckoutBloc, CheckoutState>(
      listener: (context, state) {
        if (state.status == CheckoutStatus.success) {
          if (!mounted) return;

          getIt<NavigationService>().push(const OrderSuccessPage());
        }

        if (state.status == CheckoutStatus.failure) {
          showTopSnackBar(
            Overlay.of(context),
            ErrorToast(maxLines: 3, message: state.error),
            snackBarPosition: SnackBarPosition.top,
            padding: const EdgeInsets.all(30),
          );
        }
      },
      child: Container(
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
                  value: "₹${state.totalPrice.toStringAsFixed(2)}",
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
                  value: "₹${state.totalPrice.toStringAsFixed(2)}",
                ),

                GestureDetector(
                  onTap: () {
                    // getIt<NavigationService>().push(CheckoutPage());
                    context.read<CheckoutBloc>().add(
                      CheckoutStarted(amount: state.totalPrice),
                    );
                  },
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
      ),
    );
  }
}
