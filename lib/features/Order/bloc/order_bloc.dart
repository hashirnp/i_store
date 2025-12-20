import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:i_store/features/Order/Domain/entities/order.dart';
import 'package:i_store/features/Order/Domain/usecase/add_order_usecase.dart';
import 'package:i_store/features/Order/Domain/usecase/get_orders_usecase.dart';
import 'package:i_store/features/Order/Domain/usecase/update_order_usecase.dart';
import 'package:injectable/injectable.dart';

part 'order_event.dart';
part 'order_state.dart';

@injectable
class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final AddOrderUsecase addOrderUsecase;
  final UpdateOrderUsecase updateOrderUsecase;
  final GetOrdersUsecase getOrdersUsecase;

  OrderBloc(
    this.addOrderUsecase,
    this.updateOrderUsecase,
    this.getOrdersUsecase,
  ) : super(const OrderState()) {
    on<FetchOrders>(_onFetchOrders);

    on<CreateOrder>(_onCreateOrder);

    on<UpdateOrderStatus>(_onUpdateOrderStatus);
  }

  Future<void> _onFetchOrders(
    FetchOrders event,
    Emitter<OrderState> emit,
  ) async {
    emit(state.copyWith(status: OrderStatusState.loading));

    final result = await getOrdersUsecase();

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: OrderStatusState.failure,
          error: failure.message,
        ),
      ),
      (orders) => emit(
        state.copyWith(
          status: OrderStatusState.success,
          orders: orders,
          error: null,
        ),
      ),
    );
  }

  Future<void> _onCreateOrder(
    CreateOrder event,
    Emitter<OrderState> emit,
  ) async {
    emit(state.copyWith(status: OrderStatusState.loading));

    final result = await addOrderUsecase(model: event.order);

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: OrderStatusState.failure,
          error: failure.message,
        ),
      ),
      (_) =>
          emit(state.copyWith(status: OrderStatusState.success, error: null)),
    );
  }

  Future<void> _onUpdateOrderStatus(
    UpdateOrderStatus event,
    Emitter<OrderState> emit,
  ) async {
    emit(state.copyWith(status: OrderStatusState.loading));

    final result = await updateOrderUsecase(
      orderId: event.orderId,
      status: event.status,
    );

    result.fold(
      (failure) => emit(
        state.copyWith(
          status: OrderStatusState.failure,
          error: failure.message,
        ),
      ),
      (_) {
        final updatedOrders = state.orders.map((order) {
          if (order.orderId == event.orderId) {
            return OrderModel(
              orderId: order.orderId,
              paymentId: order.paymentId,
              products: order.products,
              orderStatus: event.status,
              orderTime: order.orderTime,
              userId: order.userId,
            );
          }
          return order;
        }).toList();

        emit(
          state.copyWith(
            status: OrderStatusState.success,
            orders: updatedOrders,
            error: null,
          ),
        );
      },
    );
  }
}
