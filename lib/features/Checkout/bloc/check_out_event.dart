sealed class CheckoutEvent {}

class CheckoutStarted extends CheckoutEvent {
  final double amount;
  CheckoutStarted({required this.amount});
}

class PaymentSuccess extends CheckoutEvent {
  final String paymentId;
  PaymentSuccess(this.paymentId);
}

class PaymentFailed extends CheckoutEvent {
  final String message;
  PaymentFailed(this.message);
}
