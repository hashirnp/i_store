import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/features/Checkout/bloc/check_out_event.dart';
import 'package:i_store/features/Checkout/bloc/check_out_state.dart';
import 'package:i_store/features/Checkout/domain/usecases/start_payment_usecase.dart';
import 'package:i_store/features/Order/Domain/usecase/add_order_usecase.dart';
import 'package:injectable/injectable.dart';

@injectable
class CheckoutBloc extends Bloc<CheckoutEvent, CheckoutState> {
  final StartPaymentUsecase startPaymentUsecase;
  final AddOrderUsecase addOrderUsecase;

  CheckoutBloc(this.startPaymentUsecase, this.addOrderUsecase)
    : super(const CheckoutState()) {
    on<CheckoutStarted>((event, emit) async {
      emit(state.copyWith(status: CheckoutStatus.processing));

      try {
        await startPaymentUsecase(
          email: 'test@mail.com',
          contact: '9999999999',
          amount: double.parse(event.amount.toStringAsFixed(2)),
        );
      } catch (e) {
        emit(
          state.copyWith(status: CheckoutStatus.failure, error: e.toString()),
        );
      }
    });

    on<PaymentSuccess>((event, emit) async {
      emit(
        state.copyWith(
          status: CheckoutStatus.success,
          paymentId: event.paymentId,
          orderId: event.orderId,
        ),
      );
    });

    on<PaymentFailed>((event, emit) {
      emit(
        state.copyWith(status: CheckoutStatus.failure, error: event.message),
      );
    });
  }
}
