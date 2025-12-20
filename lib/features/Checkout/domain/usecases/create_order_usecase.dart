import 'package:i_store/features/Checkout/domain/entities/razorpay_order.dart';
import 'package:i_store/features/Checkout/domain/repositories/payment_repository.dart';
import 'package:injectable/injectable.dart';

@injectable
class CreateOrderUsecase {
  final PaymentRepository repository;

  CreateOrderUsecase(this.repository);

  Future<RazorpayOrder> call({required int amount, required String currency}) {
    return repository.createOrder(amount: amount, currency: currency);
  }
}
