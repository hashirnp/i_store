import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/di/service_locator.dart';
import 'package:i_store/core/navigation/navigation_service.dart';
import 'package:i_store/core/notification/local_notification_service.dart';
import 'package:i_store/core/notification/notificaiton_helper.dart';
import 'package:i_store/core/payment/bloc/payment_bloc.dart';
import 'package:i_store/core/payment/bloc/payment_event.dart';
import 'package:i_store/core/payment/bloc/payment_state.dart';
import 'package:i_store/core/payment/domain/entities/payment_context.dart';
import 'package:i_store/core/payment/domain/entities/payment_request.dart';
import 'package:i_store/core/theme/app_colors.dart';
import 'package:i_store/core/theme/app_theme.dart';
import 'package:i_store/core/utils/order_notification_mapper.dart';
import 'package:i_store/core/widgets/custom_toast.dart';
import 'package:i_store/features/Cart/bloc/cart_bloc.dart';
import 'package:i_store/features/Cart/bloc/cart_state.dart';
import 'package:i_store/features/Cart/ui/widgets/check_out_text_widget.dart';
import 'package:i_store/features/Order/Domain/entities/order.dart';
import 'package:i_store/features/Order/bloc/order_bloc.dart';
import 'package:i_store/features/Order/ui/order_success_page.dart';
import 'package:i_store/l10n/l10n.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

class CheckoutBar extends StatelessWidget {
  final CartState cartState;

  const CheckoutBar({super.key, required this.cartState});

  @override
  Widget build(BuildContext context) {
    return BlocListener<PaymentBloc, PaymentState>(
      listener: (context, state) {
        if (state.success != null) {
          final order = OrderModel(
            orderId: state.success!.orderId!,
            paymentId: state.success!.paymentId!,
            products: cartState.items,
            orderStatus: OrderStatus.processing,
            orderTime: DateTime.now(),
            userId: '',
          );

          getIt<OrderBloc>().add(CreateOrder(order));

          final data = OrderNotificationMapper.map(
            order.orderStatus,
            order.orderId,
          );

          getIt<LocalNotificationService>().showOrderNotification(
            id: order.orderId.hashCode,
            title: data.title,
            body: data.body,
            type: NotificaitonHelper.getNotificationType(order.orderStatus),
          );

          getIt<NavigationService>().push(
            OrderSuccessPage(
              orderId: order.orderId,
              paymentId: order.paymentId,
            ),
          );

          context.read<PaymentBloc>().add(ClearPayment());
        }

        if (state.error != null) {
          showTopSnackBar(
            Overlay.of(context),
            AppToast(message: state.error!, type: ToastType.error),
            snackBarPosition: SnackBarPosition.top,
            padding: const EdgeInsets.all(30),
          );

          context.read<PaymentBloc>().add(ClearPayment());
        }
      },
      child: Container(
        height: 175,
        alignment: .bottomCenter,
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
              children: [
                CheckOutTextWidget(
                  isBold: false,
                  label: S.of(context)!.subtotal,
                  value: "₹${state.totalPrice.toStringAsFixed(2)}",
                ),
                const SizedBox(height: 8),
                CheckOutTextWidget(
                  isBold: false,
                  label: S.of(context)!.delivery,
                  value: "Free",
                ),
                const SizedBox(height: 8),
                CheckOutTextWidget(
                  isBold: true,
                  label: S.of(context)!.estimatedTotal,
                  value: "₹${state.totalPrice.toStringAsFixed(2)}",
                ),
                const SizedBox(height: 12),

                GestureDetector(
                  onTap: () {
                    context.read<PaymentBloc>().add(
                      StartPayment(
                        PaymentRequest(
                          amount: state.totalPrice,
                          currency: 'INR',
                          email: 'user@email.com',
                          contact: '9999999999',
                          referenceId:
                              'order_${DateTime.now().millisecondsSinceEpoch}',
                          context: PaymentContextType.order,
                        ),
                      ),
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
                    child: const Text(
                      'Checkout',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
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
