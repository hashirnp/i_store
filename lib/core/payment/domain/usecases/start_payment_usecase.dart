import 'package:injectable/injectable.dart';
import '../entities/payment_request.dart';
import '../repositories/payment_repository.dart';

@injectable
class StartPaymentUseCase {
  final PaymentRepository repository;

  StartPaymentUseCase(this.repository);

  Future<void> call(PaymentRequest request) async {
    final order = await repository.createOrder(request);
    await repository.openCheckout(order: order, request: request);
  }
}
