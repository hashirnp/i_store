enum CheckoutStatus { initial, processing, success, failure }

class CheckoutState {
  final CheckoutStatus status;
  final String? error;
  final String? paymentId;
  final String? orderId;

  const CheckoutState({
    this.status = CheckoutStatus.initial,
    this.error,
    this.paymentId,
    this.orderId,
  });

  CheckoutState copyWith({
    CheckoutStatus? status,
    String? error,
    String? paymentId,
    String? orderId,
  }) {
    return CheckoutState(
      status: status ?? this.status,
      error: error,
      paymentId: paymentId ?? this.paymentId,
      orderId: orderId ?? this.orderId,
    );
  }
}
