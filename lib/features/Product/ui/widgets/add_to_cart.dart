import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/theme/app_colors.dart';
import 'package:i_store/core/widgets/custom_toast.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
import 'package:i_store/features/Cart/bloc/cart_bloc.dart';
import 'package:i_store/features/Cart/bloc/cart_event.dart';
import 'package:i_store/features/Cart/bloc/cart_state.dart';
import 'package:i_store/features/Product/domain/entities/prodcut.dart';
import 'package:i_store/l10n/l10n.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

class AddToCartSection extends StatelessWidget {
  final Product product;

  const AddToCartSection({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    if (product.id == null) return const SizedBox.shrink();

    return BlocBuilder<CartBloc, CartState>(
      buildWhen: (prev, curr) =>
          prev.getQuantity(product.id!) != curr.getQuantity(product.id!),
      builder: (context, state) {
        final quantity = state.getQuantity(product.id!);

        return SizedBox(
          child: quantity == 0
              ? _AddButton(product: product)
              : _QuantitySelector(quantity: quantity, product: product),
        );
      },
    );
  }
}

class _AddButton extends StatelessWidget {
  final Product product;

  const _AddButton({required this.product});

  @override
  Widget build(BuildContext context) {
    return BlocListener<CartBloc, CartState>(
      listener: (context, state) {
        if (state.status == CartStatus.failure) {
          showTopSnackBar(
            Overlay.of(context),
            AppToast(message: state.error!, type: ToastType.error),
            snackBarPosition: SnackBarPosition.top,
            padding: const EdgeInsets.all(30),
          );
        } else if (state.status == CartStatus.success &&
            state.message != null) {
          showTopSnackBar(
            Overlay.of(context),
            AppToast(message: state.message!, type: ToastType.success),
            snackBarPosition: SnackBarPosition.top,
            padding: const EdgeInsets.all(30),
          );
        }
      },
      child: SizedBox(
        width: 140,
        height: 48,
        child: Material(
          color: AppColors.black,
          borderRadius: BorderRadius.circular(14),
          elevation: 4,
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () {
              context.read<CartBloc>().add(AddToCart(product));
            },
            child: Center(
              child: Text(
                S.of(context)!.addToCart,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _QuantitySelector extends StatelessWidget {
  final int quantity;
  final Product product;

  const _QuantitySelector({required this.quantity, required this.product});

  @override
  Widget build(BuildContext context) {
    return BlocListener<CartBloc, CartState>(
      listener: (context, state) {
        if (state.status == CartStatus.failure) {
          showTopSnackBar(
            Overlay.of(context),
            AppToast(message: state.error!, type: ToastType.error),
            snackBarPosition: SnackBarPosition.top,
            padding: const EdgeInsets.all(30),
          );
        } else if (state.status == CartStatus.success &&
            state.message != null) {
          showTopSnackBar(
            Overlay.of(context),
            AppToast(message: state.message!, type: ToastType.success),
            snackBarPosition: SnackBarPosition.top,
            padding: const EdgeInsets.all(30),
          );
        }
      },
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _ActionButton(
                      icon: Icons.remove,
                      onTap: () {
                        quantity == 1
                            ? context.read<CartBloc>().add(
                                RemoveFromCart(
                                  productId: product.id.toString(),
                                ),
                              )
                            : context.read<CartBloc>().add(
                                UpdateCartItemQuantity(
                                  id: product.id.toString(),
                                  quantity: quantity - 1,
                                ),
                              );
                      },
                    ),
                    horizontalSpace(16),
                    Text(
                      quantity.toString(),
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    horizontalSpace(16),
                    _ActionButton(
                      icon: Icons.add,
                      onTap: () {
                        context.read<CartBloc>().add(
                          UpdateCartItemQuantity(
                            id: product.id.toString(),
                            quantity: quantity + 1,
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),

          TextButton(
            onPressed: () => context.read<CartBloc>().add(
              RemoveFromCart(productId: product.id.toString()),
            ),
            child: Text("Remove from Cart"),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _ActionButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, size: 20),
      ),
    );
  }
}
