import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/di/service_locator.dart';
import 'package:i_store/core/navigation/navigation_service.dart';
import 'package:i_store/core/notification/local_notification_service.dart';
import 'package:i_store/core/notification/notificaiton_helper.dart';
import 'package:i_store/core/utils/order_notification_mapper.dart';
import 'package:i_store/features/Order/Domain/entities/order.dart';
import 'package:i_store/features/Order/bloc/order_bloc.dart';
import 'package:i_store/features/Order/ui/widgets/order_state_widgets.dart';
import 'package:i_store/features/Order/ui/widgets/orders_list.dart';
import 'package:i_store/l10n/l10n.dart';

class MyOrdersPage extends StatefulWidget {
  const MyOrdersPage({super.key});

  @override
  State<MyOrdersPage> createState() => _MyOrdersPageState();
}

class _MyOrdersPageState extends State<MyOrdersPage> {
  List<OrderModel> _previousOrders = [];

  @override
  void initState() {
    super.initState();
    context.read<OrderBloc>().add(FetchOrders());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => getIt<NavigationService>().pop(),
          icon: Icon(Icons.chevron_left, size: 32),
        ),
        title: Text(S.of(context)!.myOrders),
        centerTitle: true,
      ),
      body: SafeArea(
        child: BlocConsumer<OrderBloc, OrderState>(
          listenWhen: (prev, curr) =>
              prev.orders != curr.orders &&
              curr.status == OrderStatusState.success,
          listener: _handleOrderNotifications,
          builder: (context, state) {
            switch (state.status) {
              case OrderStatusState.loading:
                return const OrdersLoading();

              case OrderStatusState.failure:
                return OrdersError(
                  message: state.error ?? S.of(context)!.somethingWentWrong,
                  onRetry: () => context.read<OrderBloc>().add(FetchOrders()),
                );

              case OrderStatusState.success:
                if (state.orders.isEmpty) {
                  return const EmptyOrders();
                }
                return OrdersList(state.orders);

              default:
                return const SizedBox();
            }
          },
        ),
      ),
    );
  }

  void _handleOrderNotifications(BuildContext context, OrderState state) {
    final notificationService = getIt<LocalNotificationService>();

    for (final order in state.orders) {
      final oldOrder = _previousOrders.firstWhere(
        (o) => o.orderId == order.orderId,
        orElse: () => order,
      );

      if (oldOrder.orderStatus != order.orderStatus) {
        final data = OrderNotificationMapper.map(
          order.orderStatus,
          order.orderId,
        );

        notificationService.showOrderNotification(
          id: order.orderId.hashCode,
          title: data.title,
          body: data.body,
          imageUrl: order.products.first.product.image,
          type: NotificaitonHelper.getNotificationType(order.orderStatus),
        );
      }
    }

    _previousOrders = List.from(state.orders);
  }
}
