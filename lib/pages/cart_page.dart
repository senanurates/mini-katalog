import 'package:flutter/material.dart';

import '../models/cart.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';
import '../widgets/product_image.dart';

/// Sepet sayfası (simülasyon): adet artırma/azaltma, silme ve toplam tutar.
class CartPage extends StatelessWidget {
  const CartPage({super.key});

  void _checkout(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(Icons.check_circle_rounded, color: Color(0xFF16A34A), size: 48),
        title: const Text('Siparişiniz alındı'),
        content: Text(
          'Toplam ${formatPrice(Cart.instance.totalPrice)} tutarındaki siparişiniz '
          'oluşturuldu. (Bu bir simülasyondur, gerçek ödeme alınmaz.)',
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () {
              Cart.instance.clear();
              Navigator.pop(dialogContext);
            },
            child: const Text('Tamam'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: Cart.instance,
      builder: (context, _) {
        final cart = Cart.instance;

        return Scaffold(
          appBar: AppBar(title: const Text('Sepetim')),
          body: cart.isEmpty
              ? const _EmptyCart()
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                  itemCount: cart.items.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) => _CartItemTile(item: cart.items[index]),
                ),
          bottomNavigationBar: cart.isEmpty
              ? null
              : SafeArea(
                  minimum: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Toplam (${cart.count} ürün)',
                            style: const TextStyle(color: AppTheme.textMuted),
                          ),
                          const Spacer(),
                          Text(
                            formatPrice(cart.totalPrice),
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w800,
                              color: AppTheme.textDark,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      FilledButton(
                        onPressed: () => _checkout(context),
                        child: const Text('Siparişi Tamamla'),
                      ),
                    ],
                  ),
                ),
        );
      },
    );
  }
}

class _CartItemTile extends StatelessWidget {
  const _CartItemTile({required this.item});

  final CartItem item;

  @override
  Widget build(BuildContext context) {
    final product = item.product;

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 72,
            height: 72,
            child: ProductImage(product: product, iconSize: 32, borderRadius: 14),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  product.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w600, color: AppTheme.textDark),
                ),
                const SizedBox(height: 2),
                Text(
                  product.category,
                  style: const TextStyle(fontSize: 12, color: AppTheme.textMuted),
                ),
                const SizedBox(height: 6),
                Text(
                  formatPrice(item.total),
                  style: const TextStyle(fontWeight: FontWeight.w700, color: AppTheme.primary),
                ),
              ],
            ),
          ),
          Column(
            children: [
              IconButton(
                visualDensity: VisualDensity.compact,
                tooltip: 'Kaldır',
                onPressed: () => Cart.instance.remove(product),
                icon: const Icon(Icons.delete_outline_rounded, color: AppTheme.textMuted),
              ),
              Container(
                decoration: BoxDecoration(
                  color: AppTheme.background,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _QtyButton(icon: Icons.remove_rounded, onTap: () => Cart.instance.decrease(product)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 6),
                      child: Text('${item.quantity}', style: const TextStyle(fontWeight: FontWeight.w600)),
                    ),
                    _QtyButton(icon: Icons.add_rounded, onTap: () => Cart.instance.add(product)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _QtyButton extends StatelessWidget {
  const _QtyButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: Icon(icon, size: 18, color: AppTheme.textDark),
      ),
    );
  }
}

class _EmptyCart extends StatelessWidget {
  const _EmptyCart();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 96,
              height: 96,
              decoration: BoxDecoration(
                color: AppTheme.primary.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.shopping_bag_outlined, size: 44, color: AppTheme.primary),
            ),
            const SizedBox(height: 16),
            const Text(
              'Sepetin boş',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: AppTheme.textDark),
            ),
            const SizedBox(height: 6),
            const Text(
              'Beğendiğin ürünleri sepete ekleyerek alışverişe başla.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppTheme.textMuted),
            ),
            const SizedBox(height: 20),
            OutlinedButton(
              onPressed: () => Navigator.popUntil(context, (route) => route.isFirst),
              child: const Text('Alışverişe Başla'),
            ),
          ],
        ),
      ),
    );
  }
}
