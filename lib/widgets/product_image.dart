import 'package:flutter/material.dart';

import '../models/product.dart';

/// Ürün görseli: ürünün rengine göre yumuşak geçişli bir zemin
/// üzerinde ürün ikonunu gösterir.
class ProductImage extends StatelessWidget {
  const ProductImage({
    super.key,
    required this.product,
    this.iconSize = 56,
    this.borderRadius = 20,
  });

  final Product product;
  final double iconSize;
  final double borderRadius;

  @override
  Widget build(BuildContext context) {
    final color = product.accentColor;

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(borderRadius),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.withValues(alpha: 0.10),
            color.withValues(alpha: 0.28),
          ],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -iconSize * 0.4,
            top: -iconSize * 0.4,
            child: Container(
              width: iconSize * 1.6,
              height: iconSize * 1.6,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.35),
              ),
            ),
          ),
          Center(
            child: Icon(product.iconData, size: iconSize, color: color),
          ),
        ],
      ),
    );
  }
}
