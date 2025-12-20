import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/di/service_locator.dart';
import 'package:i_store/core/navigation/navigation_service.dart';
import 'package:i_store/core/utils/extensions.dart';
import 'package:i_store/core/widgets/loading_widget.dart';
import 'package:i_store/features/Cart/domain/entities/cart.dart';
import 'package:i_store/features/Order/Domain/entities/order.dart';
import 'package:i_store/features/Order/bloc/order_bloc.dart';
import 'package:i_store/l10n/l10n.dart';

class OrderDetailPage extends StatelessWidget {
  final OrderModel order;

  const OrderDetailPage({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: AppBar(title: Text(S.of(context)!.myOrders)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _InfoTile(S.of(context)!.orderId, order.orderId),
          _InfoTile(S.of(context)!.transactionId, order.paymentId),
          _OrderStatusTile(order: order),
          _InfoTile(
            S.of(context)!.orderDate,
            order.orderTime.toLocal().toString(),
          ),
          const SizedBox(height: 24),

          Text(
            S.of(context)!.items,
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 12),

          ...order.products.map((product) => _OrderItemTile(cartItem: product)),
        ],
      ),
    );
  }
}

class _OrderStatusTile extends StatelessWidget {
  final OrderModel order;

  const _OrderStatusTile({required this.order});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => _showStatusSelector(context),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              S.of(context)!.status,
              style: TextStyle(color: Colors.grey.shade600),
            ),
            Row(
              children: [
                Text(
                  order.orderStatus.name.capitalizeFirst(),
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(width: 6),
                const Icon(Icons.arrow_drop_down),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _showStatusSelector(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: OrderStatus.values.map((status) {
              return ListTile(
                title: Text(status.name.capitalizeFirst()),
                trailing: status == order.orderStatus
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
            }).toList(),
          ),
        );
      },
    );
  }
}

class _InfoTile extends StatelessWidget {
  final String label;
  final String value;

  const _InfoTile(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey.shade600)),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

class _OrderItemTile extends StatelessWidget {
  final CartItem cartItem;

  const _OrderItemTile({required this.cartItem});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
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
      child: Row(
        children: [
          Container(
            height: 48,
            width: 48,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Image.network(
              cartItem.product.image!,
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) {
                  return child;
                }
                return LoadingWidget();
              },
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cartItem.product.title ?? 'Product',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: .spaceBetween,
                  children: [
                    Text(
                      '${S.of(context)!.qty} ${cartItem.quantity}',
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                    Text(
                      '₹ ${cartItem.product.price}',
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
