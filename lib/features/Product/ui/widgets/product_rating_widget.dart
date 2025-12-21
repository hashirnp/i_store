import 'package:flutter/material.dart';
import 'package:i_store/features/Product/domain/entities/rating.dart';

class ProductRating extends StatelessWidget {
  final Rating rating;

  const ProductRating({super.key, required this.rating});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(
          Icons.star_rounded,
          color: Colors.amber,
          size: 20,
        ),

        const SizedBox(width: 4),

        Text(
          rating.rate!.toStringAsFixed(1),
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(width: 6),

        Text(
          "(${rating.count})",
          style: theme.textTheme.bodySmall?.copyWith(
            color: Colors.grey.shade600,
          ),
        ),
      ],
    );
  }
}
