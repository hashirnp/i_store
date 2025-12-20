enum CheckoutStatus { initial, processing, success, failure }

class CheckoutState {
  final CheckoutStatus status;
  final String? error;
  final String? paymentId;

  const CheckoutState({
    this.status = CheckoutStatus.initial,
    this.error,
    this.paymentId,
  });

  CheckoutState copyWith({
    CheckoutStatus? status,
    String? error,
    String? paymentId,
  }) {
    return CheckoutState(
      status: status ?? this.status,
      error: error,
      paymentId: paymentId ?? this.paymentId,
    );
  }
}
