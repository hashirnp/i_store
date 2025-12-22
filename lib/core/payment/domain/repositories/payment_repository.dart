import 'package:i_store/core/payment/domain/entities/payment_order.dart';
import 'package:i_store/core/payment/domain/entities/payment_request.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

abstract class PaymentRepository {
  Future<PaymentOrder> createOrder(PaymentRequest request);

  Future<void> openCheckout({
    required PaymentOrder order,
    required PaymentRequest request,
  });

  Stream<PaymentSuccessResponse> get onSuccess;
  Stream<PaymentFailureResponse> get onFailure;
  Stream<ExternalWalletResponse> get onExternalWallet;

  void clear();
}
