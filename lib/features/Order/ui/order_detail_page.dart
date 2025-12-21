import 'package:flutter/material.dart';
import 'package:i_store/core/di/service_locator.dart';
import 'package:i_store/core/navigation/navigation_service.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
import 'package:i_store/features/Order/Domain/entities/order.dart';
import 'package:i_store/features/Order/ui/widgets/order_item_tile.dart';
import 'package:i_store/features/Order/ui/widgets/order_summary_card.dart';
import 'package:i_store/l10n/l10n.dart';

class OrderDetailPage extends StatelessWidget {
  final OrderModel order;

  const OrderDetailPage({super.key, required this.order});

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
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          children: [
            OrderSummaryCard(order: order),
            verticalSpace(24),

            Text(
              S.of(context)!.items,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            verticalSpace(12),

            ...order.products.map(
              (product) => OrderItemTile(cartItem: product),
            ),
          ],
        ),
      ),
    );
  }
}
