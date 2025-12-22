import 'package:i_store/core/payment/domain/entities/payment_request.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

sealed class PaymentEvent {}

class StartPayment extends PaymentEvent {
  final PaymentRequest request;
  StartPayment(this.request);
}

class PaymentSucceeded extends PaymentEvent {
  final PaymentSuccessResponse response;
  PaymentSucceeded(this.response);
}

class PaymentFailed extends PaymentEvent {
  final PaymentFailureResponse response;
  PaymentFailed(this.response);
}

class ClearPayment extends PaymentEvent {}
