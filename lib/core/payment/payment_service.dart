import 'dart:convert';

import 'package:i_store/core/config/payment_config.dart';
import 'package:i_store/core/network/dio_client.dart';
import 'package:injectable/injectable.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

@LazySingleton()
class PaymentService {
  final Razorpay _razorpay;
  final DioClient _dio;
  final PaymentConfig paymentConfig;

  PaymentService(this._razorpay, this._dio, this.paymentConfig);

  // ---------------------------------------------------------------------------
  // Create Razorpay Order (API)
  // ---------------------------------------------------------------------------
  Future<String> createOrder({
    required double amount,
    required String currency,
  }) async {
    final auth =
        'Basic ${base64Encode(utf8.encode('${paymentConfig.keyId}:${paymentConfig.keySecret}'))}';

    final response = await _dio.post(
      'https://api.razorpay.com/v1/orders',
      headers: {'Authorization': auth, 'Content-Type': 'application/json'},

      data: {
        'amount': amount * 100, // INR → paise
        'currency': currency,
        'receipt': 'rcpt_${DateTime.now().millisecondsSinceEpoch}',
        'payment_capture': 1,
      },
    );

    return response.data['id'];
  }

  // ---------------------------------------------------------------------------
  // Open Razorpay Checkout
  // ---------------------------------------------------------------------------
  void openCheckout({
    required String orderId,
    required double amount,
    required String email,
    required String contact,
  }) {
    final options = {
      'key': paymentConfig.keyId,
      'order_id': orderId,
      'amount': amount * 100,
      'currency': 'INR',
      'name': 'iStore',
      'description': 'Order Payment',
      'prefill': {'email': email, 'contact': contact},
    };

    _razorpay.open(options);
  }

  // ---------------------------------------------------------------------------
  // Razorpay Callbacks (UI will subscribe)
  // ---------------------------------------------------------------------------
  void onPaymentSuccess(Function(PaymentSuccessResponse) handler) {
    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, handler);
  }

  void onPaymentError(Function(PaymentFailureResponse) handler) {
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, handler);
  }

  void onExternalWallet(Function(ExternalWalletResponse) handler) {
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, handler);
  }

  // ---------------------------------------------------------------------------
  // Cleanup
  // ---------------------------------------------------------------------------
  @disposeMethod
  void dispose() {
    _razorpay.clear();
  }

  bool _callbacksRegistered = false;

  void registerCallbacks({
    required Function(PaymentSuccessResponse) onSuccess,
    required Function(PaymentFailureResponse) onError,
  }) {
    if (_callbacksRegistered) return;

    _callbacksRegistered = true;

    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, onSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, onError);
  }
}
