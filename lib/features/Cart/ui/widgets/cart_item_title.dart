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
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surfaceColor,
        borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Product image
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              item.product.image ?? '',
              width: 64,
              height: 64,
              fit: BoxFit.contain,
            ),
          ),

          horizontalSpace(12),

          // Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.product.title ?? '',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                verticalSpace(6),
                Text(
                  "\$${item.product.price?.toStringAsFixed(2)}",
                  style: const TextStyle(color: AppTheme.textSecondary),
                ),
              ],
            ),
          ),

          // Quantity controls
          Row(
            children: [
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
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Text(
                  item.quantity.toString(),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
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
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Container(
        width: 32,
        height: 32,
        decoration: BoxDecoration(
          border: Border.all(color: AppTheme.borderColor),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(icon, size: 18),
      ),
    );
  }
}
