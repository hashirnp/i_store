import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/di/service_locator.dart';
import 'package:i_store/core/navigation/navigation_service.dart';
import 'package:i_store/core/utils/extensions.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
import 'package:i_store/features/Order/Domain/entities/order.dart';
import 'package:i_store/features/Order/bloc/order_bloc.dart';
import 'package:i_store/l10n/l10n.dart';

class OrderStatusTile extends StatelessWidget {
  final OrderModel order;

  const OrderStatusTile({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final style = _OrderStatusStyle.from(order.orderStatus);

    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: () => _showStatusSelector(context),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              S.of(context)!.status,
              style: TextStyle(color: Colors.grey.shade600),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: style.color.withValues(alpha: .15),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                children: [
                  Text(
                    style.label,
                    style: TextStyle(
                      color: style.color,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  verticalSpace(4),
                  const Icon(Icons.arrow_drop_down, size: 18),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showStatusSelector(BuildContext context) {
    showModalBottomSheet(
      context: context,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade300,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              verticalSpace(16),
              ...OrderStatus.values.map((status) {
                final isSelected = status == order.orderStatus;
                return ListTile(
                  title: Text(status.name.capitalizeFirst()),
                  trailing: isSelected
                      ? const Icon(Icons.check, color: Colors.green)
                      : null,
                  onTap: () {
                    getIt<NavigationService>().pop();
                    context.read<OrderBloc>().add(
                      UpdateOrderStatus(orderId: order.orderId, status: status),
                    );
                    getIt<NavigationService>().pop();
                  },
                );
              }),
            ],
          ),
        );
      },
    );
  }
}

class _OrderStatusStyle {
  final Color color;
  final String label;

  _OrderStatusStyle(this.color, this.label);

  factory _OrderStatusStyle.from(OrderStatus status) {
    switch (status) {
      case OrderStatus.delivered:
        return _OrderStatusStyle(Colors.green, 'DELIVERED');
      case OrderStatus.cancelled:
        return _OrderStatusStyle(Colors.red, 'CANCELLED');
      case OrderStatus.onTransisit:
        return _OrderStatusStyle(Colors.orange, 'SHIPPED');
      default:
        return _OrderStatusStyle(Colors.blue, 'PROCESSING');
    }
  }
}
