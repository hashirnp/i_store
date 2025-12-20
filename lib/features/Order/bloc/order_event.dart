part of 'order_bloc.dart';

sealed class OrderEvent extends Equatable {
  const OrderEvent();

  @override
  List<Object?> get props => [];
}

final class FetchOrders extends OrderEvent {}

final class CreateOrder extends OrderEvent {
  final OrderModel order;

  const CreateOrder(this.order);

  @override
  List<Object?> get props => [order];
}

final class UpdateOrderStatus extends OrderEvent {
  final String orderId;
  final OrderStatus status;

  const UpdateOrderStatus({required this.orderId, required this.status});

  @override
  List<Object?> get props => [orderId, status];
}
