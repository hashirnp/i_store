class PaymentOrder {
  final String orderId;
  final double amount;
  final String currency;

  const PaymentOrder({
    required this.orderId,
    required this.amount,
    required this.currency,
  });
}
