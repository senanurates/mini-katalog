import 'package:flutter/material.dart';

import '../main.dart';
import '../models/cart.dart';
import '../theme/app_theme.dart';

/// AppBar'da duran, sepetteki ürün sayısını rozet olarak gösteren buton.
/// Sepet değiştikçe ListenableBuilder sayesinde kendini günceller.
class CartButton extends StatelessWidget {
  const CartButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Cart.instance,
      builder: (context, _) {
        final count = Cart.instance.count;
        return Padding(
          padding: const EdgeInsets.only(right: 8),
          child: IconButton(
            tooltip: 'Sepet',
            onPressed: () => Navigator.pushNamed(context, MiniKatalogApp.cartRoute),
            icon: Badge(
              isLabelVisible: count > 0,
              label: Text('$count'),
              backgroundColor: AppTheme.primary,
              child: const Icon(Icons.shopping_bag_outlined),
            ),
          ),
        );
      },
    );
  }
}
