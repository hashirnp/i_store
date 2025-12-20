part of 'order_bloc.dart';

enum OrderStatusState { initial, loading, success, failure }

class OrderState extends Equatable {
  final OrderStatusState status;
  final List<OrderModel> orders;
  final String? error;

  const OrderState({
    this.status = OrderStatusState.initial,
    this.orders = const [],
    this.error,
  });

  OrderState copyWith({
    OrderStatusState? status,
    List<OrderModel>? orders,
    String? error,
  }) {
    return OrderState(
      status: status ?? this.status,
      orders: orders ?? this.orders,
      error: error,
    );
  }

  @override
  List<Object?> get props => [status, orders, error];
}
