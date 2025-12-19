import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/features/Cart/bloc/cart_event.dart';
import 'package:i_store/features/Cart/bloc/cart_state.dart';
import 'package:i_store/features/Product/domain/entities/prodcut.dart';
import 'package:i_store/features/cart/bloc/cart_bloc.dart';

class AddToCartSection extends StatelessWidget {
  final Product product;

  const AddToCartSection({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartBloc, CartState>(
      builder: (context, state) {
        final quantity = state.getQuantity(product.id!);

        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            if (quantity == 0)
              ElevatedButton(
                onPressed: () {
                  context.read<CartBloc>().add(
                        AddToCart(product),
                      );
                },
                child: const Text("Add to Cart"),
              )
            else
              Row(
                children: [
                  IconButton(
                    onPressed: () {
                      context.read<CartBloc>().add(
                            DecreaseQuantity(product),
                          );
                    },
                    icon: const Icon(Icons.remove),
                  ),
                  Text(
                    quantity.toString(),
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      context.read<CartBloc>().add(
                            IncreaseQuantity(product),
                          );
                    },
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
          ],
        );
      },
    );
  }
}
