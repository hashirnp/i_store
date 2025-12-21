import 'package:flutter/material.dart';
import 'package:i_store/core/widgets/loading_widget.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
import 'package:i_store/features/Cart/domain/entities/cart.dart';
import 'package:i_store/l10n/l10n.dart';

class OrderItemTile extends StatelessWidget {
  final CartItem cartItem;

  const OrderItemTile({super.key, required this.cartItem});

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
          verticalSpace(12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  cartItem.product.title ?? 'Product',
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                verticalSpace(4),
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
