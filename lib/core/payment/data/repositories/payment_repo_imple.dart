import 'dart:async';
import 'dart:convert';

import 'package:injectable/injectable.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

import '../../../config/payment_config.dart';
import '../../../error/payment_failure.dart';
import '../../../network/dio_client.dart';
import '../../domain/entities/payment_order.dart';
import '../../domain/entities/payment_request.dart';
import '../../domain/repositories/payment_repository.dart';

@LazySingleton(as: PaymentRepository)
class RazorpayPaymentRepository implements PaymentRepository {
  final Razorpay _razorpay;
  final DioClient _dio;
  final PaymentConfig _config;

  RazorpayPaymentRepository(this._razorpay, this._dio, this._config) {
    _razorpay.on(
      Razorpay.EVENT_PAYMENT_SUCCESS,
      (res) => _successController.add(res),
    );

    _razorpay.on(
      Razorpay.EVENT_PAYMENT_ERROR,
      (res) => _failureController.add(res),
    );

    _razorpay.on(
      Razorpay.EVENT_EXTERNAL_WALLET,
      (res) => _walletController.add(res),
    );
  }

  final _successController =
      StreamController<PaymentSuccessResponse>.broadcast();

  final _failureController =
      StreamController<PaymentFailureResponse>.broadcast();

  final _walletController =
      StreamController<ExternalWalletResponse>.broadcast();

  @override
  Future<PaymentOrder> createOrder(PaymentRequest request) async {
    if (request.amount <= 0) {
      throw PaymentFailure.invalidAmount();
    }

    final auth =
        'Basic ${base64Encode(utf8.encode('${_config.keyId}:${_config.keySecret}'))}';

    try {
      final response = await _dio.post(
        'https://api.razorpay.com/v1/orders',
        headers: {'Authorization': auth, 'Content-Type': 'application/json'},
        data: {
          'amount': (request.amount * 100).round(),
          'currency': request.currency,
          'receipt': request.referenceId,
          'notes': {'context': request.context.name},
          'payment_capture': 1,
        },
      );

      return PaymentOrder(
        orderId: response.data['id'],
        amount: request.amount,
        currency: request.currency,
      );
    } catch (_) {
      throw PaymentFailure.network();
    }
  }

  @override
  Future<void> openCheckout({
    required PaymentOrder order,
    required PaymentRequest request,
  }) async {
    _razorpay.open({
      'key': _config.keyId,
      'order_id': order.orderId,
      'amount': order.amount * 100,
      'currency': order.currency,
      'name': 'iStore',
      'description': request.context.name,
      'prefill': {'email': request.email, 'contact': request.contact},
    });
  }


  @override
  Stream<PaymentSuccessResponse> get onSuccess => _successController.stream;

  @override
  Stream<PaymentFailureResponse> get onFailure => _failureController.stream;

  @override
  Stream<ExternalWalletResponse> get onExternalWallet =>
      _walletController.stream;

  @override
  void clear() {
    _razorpay.clear();
  }
}
