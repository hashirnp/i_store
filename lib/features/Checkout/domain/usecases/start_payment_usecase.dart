import 'package:i_store/core/payment/payment_service.dart';
import 'package:injectable/injectable.dart';

@injectable
class StartPaymentUsecase {
  final PaymentService paymentService;

  StartPaymentUsecase(this.paymentService);

  Future<void> call({
    required double amount,
    required String email,
    required String contact,
  }) async {
    final orderId = await paymentService.createOrder(
      amount: amount,
      currency: 'INR',
    );

    paymentService.openCheckout(
      orderId: orderId,
      amount: amount,
      email: email,
      contact: contact,
    );
  }
}
