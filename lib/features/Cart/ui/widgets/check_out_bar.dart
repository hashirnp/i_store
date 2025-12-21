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
import 'package:i_store/features/Cart/ui/widgets/check_out_text_widget.dart';
import 'package:i_store/features/Checkout/bloc/check_out_bloc.dart';
import 'package:i_store/features/Checkout/bloc/check_out_event.dart';
import 'package:i_store/features/Checkout/bloc/check_out_state.dart';
import 'package:i_store/features/Order/Domain/entities/order.dart';
import 'package:i_store/features/Order/bloc/order_bloc.dart';
import 'package:i_store/features/Order/ui/order_success_page.dart';
import 'package:i_store/l10n/l10n.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

class CheckoutBar extends StatefulWidget {
  final CartState cartState;
  const CheckoutBar({super.key, required this.cartState});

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
        context.read<CheckoutBloc>().add(
          PaymentSuccess(
            paymentId: response.paymentId!,
            orderId: response.orderId!,
          ),
        );
      },
      onError: (response) {
        final message = response.code == Razorpay.PAYMENT_CANCELLED
            ? "Payment cancelled by user"
            : response.message ?? "Payment failed";

        context.read<CheckoutBloc>().add(PaymentFailed(message));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CheckoutBloc, CheckoutState>(
      listener: (context, state) {
        if (state.status == CheckoutStatus.success) {
          getIt<OrderBloc>().add(
            CreateOrder(
              OrderModel(
                orderId: state.orderId!,
                paymentId: state.paymentId!,
                products: widget.cartState.items,
                orderStatus: OrderStatus.processing,
                orderTime: DateTime.now(),
                userId: '',
              ),
            ),
          );

          getIt<NavigationService>().push(
            OrderSuccessPage(
              orderId: state.orderId!,
              paymentId: state.paymentId!,
            ),
          );
        }

        if (state.status == CheckoutStatus.failure) {
          showTopSnackBar(
            Overlay.of(context),
            AppToast(
              message: "Payment failed. Please try again.",
              type: ToastType.error,
            ),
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

                CheckOutTextWidget(
                  isBold: true,
                  label: S.of(context)!.estimatedTotal,
                  value: "₹${state.totalPrice.toStringAsFixed(2)}",
                ),

                GestureDetector(
                  onTap: () {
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
