import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/error/payment_failure.dart';
import 'package:i_store/features/Checkout/bloc/check_out_event.dart';
import 'package:i_store/features/Checkout/bloc/check_out_state.dart';
import 'package:i_store/features/Checkout/domain/usecases/start_payment_usecase.dart';
import 'package:i_store/features/Order/Domain/usecase/add_order_usecase.dart';
import 'package:injectable/injectable.dart';

@injectable
class CheckoutBloc extends Bloc<CheckoutEvent, CheckoutState> {
  final StartPaymentUsecase startPaymentUsecase;
  final AddOrderUsecase addOrderUsecase;
  final FirebaseAuth auth;

  CheckoutBloc(this.startPaymentUsecase, this.addOrderUsecase, this.auth)
    : super(const CheckoutState()) {
    on<CheckoutStarted>((event, emit) async {
      if (state.status == CheckoutStatus.processing) return;

      emit(state.copyWith(status: CheckoutStatus.processing, error: null));

      final user = auth.currentUser;
      if (user == null || user.email == null) {
        emit(
          state.copyWith(
            status: CheckoutStatus.failure,
            error: "Please login to continue checkout",
          ),
        );
        return;
      }

      try {
        await startPaymentUsecase(
          email: user.email!,
          contact: '9999999999',
          amount: event.amount,
        );
      } on PaymentFailure catch (e) {
        emit(state.copyWith(status: CheckoutStatus.failure, error: e.message));
      } catch (_) {
        emit(
          state.copyWith(
            status: CheckoutStatus.failure,
            error: "Unexpected error occurred. Try again.",
          ),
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
