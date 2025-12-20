import 'package:flutter/material.dart';
import 'package:i_store/core/widgets/size_widgets.dart';

class EmptyProductWidget extends StatelessWidget {
  const EmptyProductWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: .center,
          crossAxisAlignment: .center,
          children: [
            Icon(
              Icons.inventory_2_outlined,
              size: 80,
              color: Colors.grey.shade400,
            ),
            verticalSpace(16),
            const Text(
              "No products found",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
            ),
            verticalSpace(8),
            const Text(
              "Please check back later",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
