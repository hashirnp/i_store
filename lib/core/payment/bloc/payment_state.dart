import 'package:equatable/equatable.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';

class PaymentState extends Equatable {
  final bool loading;
  final String? error;
  final PaymentSuccessResponse? success;

  const PaymentState({
    this.loading = false,
    this.error,
    this.success,
  });

  PaymentState copyWith({
    bool? loading,
    String? error,
    PaymentSuccessResponse? success,
  }) {
    return PaymentState(
      loading: loading ?? this.loading,
      error: error,
      success: success,
    );
  }

  @override
  List<Object?> get props => [
        loading,
        error,
        success,
      ];
}
