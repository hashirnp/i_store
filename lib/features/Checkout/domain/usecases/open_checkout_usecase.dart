import 'package:i_store/core/payment/payment_service.dart';
import 'package:injectable/injectable.dart';

@injectable
class OpenCheckoutUsecase {
  final PaymentService paymentService;

  OpenCheckoutUsecase(this.paymentService);

  Future<void> call({
    required String orderId,
    required double amount,
    required String email,
    required String contact,
  }) async {
    paymentService.openCheckout(
      orderId: orderId,
      amount: amount,
      email: email,
      contact: contact,
    );
  }
}
