import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/di/service_locator.dart';
import 'package:i_store/core/notification/local_notification_service.dart';
import 'package:i_store/core/utils/order_notification_mapper.dart';
import 'package:i_store/features/Order/Domain/entities/order.dart';
import 'package:i_store/features/Order/bloc/order_bloc.dart';
import 'package:i_store/features/Order/ui/order_detail_page.dart';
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
      appBar: AppBar(title: Text(S.of(context)!.myOrders)),

      body: BlocConsumer<OrderBloc, OrderState>(
        listenWhen: (previous, current) =>
            previous.orders != current.orders &&
            current.status == OrderStatusState.success,
        listener: (context, state) {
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
                type: getNotificationType(order.orderStatus),
              );
            }
          }

          _previousOrders = List.from(state.orders);
        },

        builder: (context, state) {
          if (state.status == OrderStatusState.loading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.status == OrderStatusState.failure) {
            return Center(
              child: Text(state.error ?? S.of(context)!.somethingWentWrong),
            );
          }

          if (state.orders.isEmpty) {
            return Center(child: Text(S.of(context)!.noOrdersFound));
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: state.orders.length,
            separatorBuilder: (_, i) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final order = state.orders[index];

              return InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => OrderDetailPage(order: order),
                    ),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${S.of(context)!.order} #${order.orderId}',
                        style: const TextStyle(fontWeight: FontWeight.w600),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${S.of(context)!.placedOn} ${order.orderTime.toLocal()}',
                        style: TextStyle(
                          color: Colors.grey.shade600,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _StatusChip(order.orderStatus),
                          Text(
                            '${order.products.length} ${S.of(context)!.items}',
                            style: const TextStyle(fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  OrderNotificationType getNotificationType(OrderStatus orderStatus) {
    switch (orderStatus) {
      case OrderStatus.cancelled:
        return OrderNotificationType.cancelled;
      case OrderStatus.delivered:
        return OrderNotificationType.delivered;
      case OrderStatus.onTransisit:
        return OrderNotificationType.shipped;
      default:
        return OrderNotificationType.success;
    }
  }
}

class _StatusChip extends StatelessWidget {
  final OrderStatus status;

  const _StatusChip(this.status);

  @override
  Widget build(BuildContext context) {
    Color color;

    switch (status) {
      case OrderStatus.delivered:
        color = Colors.green;
        break;
      case OrderStatus.cancelled:
        color = Colors.red;
        break;
      default:
        color = Colors.orange;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status.name.toUpperCase(),
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
