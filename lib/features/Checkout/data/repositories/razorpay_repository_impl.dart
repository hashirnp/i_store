import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:i_store/core/network/dio_client.dart';
import 'package:i_store/features/Checkout/domain/entities/razorpay_order.dart';
import 'package:i_store/features/Checkout/domain/repositories/payment_repository.dart';
import 'package:injectable/injectable.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

@LazySingleton(as: PaymentRepository)
class PaymentRepositoryImpl implements PaymentRepository {
  final DioClient _dioClient;
  final Razorpay _razorpay;

  static const _keyId = 'rzp_test_Rtqcd1LKosq3CD';
  static const _keySecret = 'YFQWWIphe4OQ3HzgcEujl1un';

  PaymentRepositoryImpl(this._dioClient, this._razorpay);

  @override
  Future<RazorpayOrder> createOrder({
    required int amount,
    required String currency,
  }) async {
    final auth = 'Basic ${base64Encode(utf8.encode('$_keyId:$_keySecret'))}';

    final response = await _dioClient.dio.post(
      'https://api.razorpay.com/v1/orders',
      options: Options(
        headers: {'Authorization': auth, 'Content-Type': 'application/json'},
      ),
      data: {
        'amount': amount * 100, // INR → paise
        'currency': currency,
        'receipt': 'rcpt_${DateTime.now().millisecondsSinceEpoch}',
        'payment_capture': 1,
      },
    );

    return RazorpayOrder(
      id: response.data['id'],
      amount: response.data['amount'],
      currency: response.data['currency'],
    );
  }

  @override
  Future<void> openCheckout({
    required RazorpayOrder order,
    required String email,
    required String contact,
  }) async {
    final options = {
      'key': _keyId,
      'order_id': order.id,
      'amount': order.amount,
      'currency': order.currency,
      'name': 'iStore',
      'description': 'Order Payment',
      'prefill': {'email': email, 'contact': contact},
    };

    _razorpay.open(options);
  }

  void dispose() {
    _razorpay.clear();
  }
}
