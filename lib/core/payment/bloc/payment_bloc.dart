import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/payment/domain/repositories/payment_repository.dart';
import 'package:i_store/core/payment/domain/usecases/start_payment_usecase.dart';
import 'package:injectable/injectable.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

import 'payment_event.dart';
import 'payment_state.dart';

@injectable
class PaymentBloc extends Bloc<PaymentEvent, PaymentState> {
  final PaymentRepository repository;
  final StartPaymentUseCase startPayment;

  late final StreamSubscription _successSub;
  late final StreamSubscription _failureSub;

  PaymentBloc(this.repository, this.startPayment)
    : super(const PaymentState()) {
    on<StartPayment>(_onStartPayment);
    on<PaymentSucceeded>(_onSuccess);
    on<PaymentFailed>(_onFailure);
    on<ClearPayment>(_onClear);

    _successSub = repository.onSuccess.listen(
      (res) => add(PaymentSucceeded(res)),
    );

    _failureSub = repository.onFailure.listen((res) => add(PaymentFailed(res)));
  }

  Future<void> _onStartPayment(
    StartPayment event,
    Emitter<PaymentState> emit,
  ) async {
    emit(state.copyWith(loading: true, error: null, success: null));
    await startPayment(event.request);
  }

  void _onSuccess(PaymentSucceeded event, Emitter<PaymentState> emit) {
    emit(state.copyWith(loading: false, success: event.response, error: null));
  }

  void _onFailure(PaymentFailed event, Emitter<PaymentState> emit) {
    final errorMessage = _mapRazorpayError(event.response);
    emit(state.copyWith(loading: false, error: errorMessage, success: null));
  }

  void _onClear(ClearPayment event, Emitter<PaymentState> emit) {
    emit(const PaymentState());
  }

  String _mapRazorpayError(PaymentFailureResponse response) {
    if (response.code == Razorpay.PAYMENT_CANCELLED) {
      return 'Payment cancelled by user';
    }
    return response.message ?? 'Payment failed. Please try again.';
  }

  @override
  Future<void> close() {
    _successSub.cancel();
    _failureSub.cancel();
    repository.clear();
    return super.close();
  }
}
