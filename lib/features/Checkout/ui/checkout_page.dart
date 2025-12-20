import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/di/service_locator.dart';
import 'package:i_store/core/navigation/navigation_service.dart';
import 'package:i_store/core/widgets/custom_toast.dart';
import 'package:i_store/features/Checkout/bloc/check_out_bloc.dart';
import 'package:i_store/features/Checkout/bloc/check_out_event.dart';
import 'package:i_store/features/Checkout/bloc/check_out_state.dart';
import 'package:i_store/features/Order/ui/order_success_page.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  late Razorpay _razorpay;

  @override
  void initState() {
    super.initState();

    _razorpay = getIt<Razorpay>();

    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, (
      PaymentSuccessResponse response,
    ) {
      log("success response ${response.data!}");
      context.read<CheckoutBloc>().add(PaymentSuccess(response.paymentId!));
    });

    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, (
      PaymentFailureResponse response,
    ) {
      log("error resp[onse ]${response.message!}");
      context.read<CheckoutBloc>().add(
        PaymentFailed(response.message ?? 'Payment failed'),
      );
    });
  }

  @override
  void dispose() {
    _razorpay.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<CheckoutBloc, CheckoutState>(
      listener: (context, state) {
        if (state.status == CheckoutStatus.success) {
          getIt<NavigationService>().push(OrderSuccessPage());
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
      child: ElevatedButton(
        onPressed: () {
          context.read<CheckoutBloc>().add(CheckoutStarted(amount: 0.0));
        },
        child: const Text('Pay Now'),
      ),
    );
  }
}
