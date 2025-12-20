import 'package:i_store/features/Checkout/domain/entities/razorpay_order.dart';

abstract class PaymentRepository {
  Future<RazorpayOrder> createOrder({
    required int amount,
    required String currency,
  });

  Future<void> openCheckout({
    required RazorpayOrder order,
    required String email,
    required String contact,
  });
}
