import 'package:flutter/material.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
import 'package:i_store/features/Order/Domain/entities/order.dart';
import 'package:i_store/l10n/l10n.dart';

class OrderHeader extends StatelessWidget {
  final OrderModel order;

  const OrderHeader(this.order, {super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '${S.of(context)!.order} #${order.orderId}',
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
        ),
        verticalSpace(4),
        Text(
          '${S.of(context)!.placedOn} ${_formatDate(order.orderTime)}',
          style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
        ),
      ],
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}

class OrderFooter extends StatelessWidget {
  final OrderModel order;

  const OrderFooter(this.order, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        StatusChip(order.orderStatus),
        Text(
          '${order.products.length} ${S.of(context)!.items}',
          style: const TextStyle(fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}

class StatusChip extends StatelessWidget {
  final OrderStatus status;

  const StatusChip(this.status, {super.key});

  @override
  Widget build(BuildContext context) {
    final style = _OrderStatusStyle.from(status);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: style.color.withValues(alpha: .15),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        style.label,
        style: TextStyle(
          color: style.color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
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
