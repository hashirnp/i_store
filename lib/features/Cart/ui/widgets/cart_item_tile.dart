import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
import 'package:i_store/features/Cart/bloc/cart_bloc.dart';
import 'package:i_store/features/Cart/bloc/cart_event.dart';
import 'package:i_store/core/theme/app_theme.dart';
import 'package:i_store/features/Cart/domain/entities/cart.dart';

class CartItemTile extends StatelessWidget {
  final CartItem item;

  const CartItemTile({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusLarge),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Product Image
          ClipRRect(
            borderRadius: BorderRadius.circular(14),
            child: Container(
              color: Colors.grey.shade100,
              width: 72,
              height: 72,
              child: Image.network(
                item.product.image ?? '',
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => const Icon(
                  Icons.image_not_supported_outlined,
                  size: 28,
                  color: Colors.grey,
                ),
              ),
            ),
          ),

          horizontalSpace(14),

          // Product Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.product.title ?? '',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.w600,
                    height: 1.2,
                  ),
                ),

                verticalSpace(6),

                Text(
                  "₹${item.product.price?.toStringAsFixed(2)}",
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: Colors.green.shade700,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          // Quantity Controls
          Column(
            children: [
              _QtyButton(
                icon: Icons.add,
                onTap: () {
                  context.read<CartBloc>().add(
                    UpdateCartItemQuantity(
                      id: item.product.id.toString(),
                      quantity: item.quantity + 1,
                    ),
                  );
                },
              ),

              Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Text(
                  item.quantity.toString(),
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              _QtyButton(
                icon: Icons.remove,
                onTap: () {
                  item.quantity == 1
                      ? context.read<CartBloc>().add(
                          RemoveFromCart(productId: item.product.id.toString()),
                        )
                      : context.read<CartBloc>().add(
                          UpdateCartItemQuantity(
                            id: item.product.id.toString(),
                            quantity: item.quantity - 1,
                          ),
                        );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QtyButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _QtyButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppTheme.borderColor.withOpacity(.6)),
        ),
        child: Icon(icon, size: 18, color: Colors.black87),
      ),
    );
  }
}
