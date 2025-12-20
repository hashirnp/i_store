import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/features/Checkout/bloc/check_out_event.dart';
import 'package:i_store/features/Checkout/bloc/check_out_state.dart';
import 'package:i_store/features/Checkout/domain/usecases/create_order_usecase.dart';
import 'package:i_store/features/Checkout/domain/usecases/start_payment_usecase.dart';
import 'package:injectable/injectable.dart';

@injectable
class CheckoutBloc extends Bloc<CheckoutEvent, CheckoutState> {
  final CreateOrderUsecase createOrderUsecase;
  final StartPaymentUsecase startPaymentUsecase;

  CheckoutBloc(this.createOrderUsecase, this.startPaymentUsecase)
    : super(const CheckoutState()) {
    on<CheckoutStarted>((event, emit) async {
      emit(state.copyWith(status: CheckoutStatus.processing));

      try {
        await startPaymentUsecase(
          email: 'test@mail.com',
          contact: '9999999999',
          amount: event.amount,
        );
      } catch (e) {
        emit(
          state.copyWith(status: CheckoutStatus.failure, error: e.toString()),
        );
      }
    });

    on<PaymentSuccess>((event, emit) {
      emit(
        state.copyWith(
          status: CheckoutStatus.success,
          paymentId: event.paymentId,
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
