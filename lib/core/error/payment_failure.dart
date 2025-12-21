enum PaymentErrorType {
  network,
  cancelled,
  invalidAmount,
  razorpay,
  unknown,
}

class PaymentFailure {
  final PaymentErrorType type;
  final String message;

  const PaymentFailure(this.type, this.message);

  static PaymentFailure network() =>
      const PaymentFailure(PaymentErrorType.network, "Network error. Please try again.");

  static PaymentFailure cancelled() =>
      const PaymentFailure(PaymentErrorType.cancelled, "Payment was cancelled.");

  static PaymentFailure invalidAmount() =>
      const PaymentFailure(PaymentErrorType.invalidAmount, "Invalid payment amount.");

  static PaymentFailure unknown() =>
      const PaymentFailure(PaymentErrorType.unknown, "Something went wrong. Please try again.");
}
