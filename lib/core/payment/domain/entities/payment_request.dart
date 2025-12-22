import 'package:i_store/core/payment/domain/entities/payment_context.dart';

class PaymentRequest {
  final double amount;
  final String currency;
  final String email;
  final String contact;

  //orderId 
  final String referenceId;

  final PaymentContextType context;

  const PaymentRequest({
    required this.amount,
    required this.currency,
    required this.email,
    required this.contact,
    required this.referenceId,
    required this.context,
  });
}
