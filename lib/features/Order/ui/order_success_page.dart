import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:i_store/core/theme/app_colors.dart';
import 'package:i_store/core/utils/order_utils.dart';
import 'package:i_store/core/widgets/size_widgets.dart';
import 'package:i_store/features/Cart/bloc/cart_bloc.dart';
import 'package:i_store/features/Cart/bloc/cart_event.dart';
import 'package:i_store/features/Cart/bloc/cart_state.dart';
import 'package:i_store/l10n/l10n.dart';

class OrderSuccessPage extends StatefulWidget {
  const OrderSuccessPage({super.key});

  @override
  State<OrderSuccessPage> createState() => _OrderSuccessPageState();
}

class _OrderSuccessPageState extends State<OrderSuccessPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scaleAnimation;
  late final Animation<double> _fadeAnimation;

  late final String orderId;
  late final String transactionId;

  @override
  void initState() {
    super.initState();

    orderId = OrderUtils.generateOrderId();
    transactionId = OrderUtils.generateTransactionId();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.elasticOut,
    );

    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: BlocBuilder<CartBloc, CartState>(
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Spacer(),

                  FadeTransition(
                    opacity: _fadeAnimation,
                    child: ScaleTransition(
                      scale: _scaleAnimation,
                      child: const Icon(
                        Icons.check_circle,
                        color: Colors.green,
                        size: 96,
                      ),
                    ),
                  ),

                  verticalSpace(24),

                  Text(
                    S.of(context)!.orderSuccessfulTitle,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.w700),
                  ),

                  verticalSpace(12),

                  Text(
                    S.of(context)!.orderSuccessfulMessage,
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                  ),

                  verticalSpace(32),

                  _OrderInfoTile(label: S.of(context)!.orderId, value: orderId),
                  _OrderInfoTile(
                    label: S.of(context)!.transactionId,
                    value: transactionId,
                  ),
                  _OrderInfoTile(
                    label: S.of(context)!.items,
                    value: '${state.items.length}',
                  ),
                  _OrderInfoTile(
                    label: S.of(context)!.totalAmount,
                    value: '₹ ${state.totalPrice.toStringAsFixed(2)}',
                  ),

                  const Spacer(),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        context.read<CartBloc>().add(ClearCart());

                        Navigator.popUntil(context, (route) => route.isFirst);
                      },
                      child: Text(S.of(context)!.continueShopping),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _OrderInfoTile extends StatelessWidget {
  final String label;
  final String value;

  const _OrderInfoTile({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(color: Colors.grey.shade600, fontSize: 14),
          ),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
          ),
        ],
      ),
    );
  }
}
