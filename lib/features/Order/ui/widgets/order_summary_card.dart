import 'package:flutter/material.dart';
import 'package:i_store/features/Order/Domain/entities/order.dart';
import 'package:i_store/features/Order/ui/widgets/infor_row.dart';
import 'package:i_store/features/Order/ui/widgets/order_status_tile.dart';
import 'package:i_store/l10n/l10n.dart';

class OrderSummaryCard extends StatelessWidget {
  final OrderModel order;

  const OrderSummaryCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: .06),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        children: [
          InfoRow(S.of(context)!.orderId, order.orderId),
          InfoRow(S.of(context)!.transactionId, order.paymentId),
          InfoRow(S.of(context)!.orderDate, _formatDate(order.orderTime)),
          const Divider(height: 24),
          OrderStatusTile(order: order),
        ],
      ),
    );
  }

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }
}
