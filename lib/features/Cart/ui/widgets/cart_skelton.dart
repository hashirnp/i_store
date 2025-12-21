import 'package:flutter/material.dart';
import 'package:i_store/features/Cart/ui/widgets/cart_item_skelton.dart';

class CartSkeleton extends StatelessWidget {
  const CartSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,

      padding: const EdgeInsets.all(16),
      itemCount: 6,
      itemBuilder: (_, _) => CartItemTileSkeleton(),
    );
  }
}
