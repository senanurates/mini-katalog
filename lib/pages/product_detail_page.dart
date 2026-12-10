import 'package:flutter/material.dart';

import '../models/cart.dart';
import '../models/product.dart';
import '../theme/app_theme.dart';
import '../utils/formatters.dart';
import '../widgets/cart_button.dart';
import '../widgets/product_image.dart';

/// Ürün detay sayfası. Gösterilecek ürün, rota argümanı (Route Arguments)
/// olarak gelir ve main.dart içinde bu sayfaya aktarılır.
class ProductDetailPage extends StatelessWidget {
  const ProductDetailPage({super.key, required this.product});

  final Product product;

  void _addToCart(BuildContext context) {
    Cart.instance.add(product);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('${product.title} sepete eklendi'),
          duration: const Duration(seconds: 2),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ürün Detayı'),
        actions: const [CartButton()],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
        children: [
          AspectRatio(
            aspectRatio: 1.15,
            child: Hero(
              tag: 'product-${product.id}',
              child: ProductImage(product: product, iconSize: 120, borderRadius: 28),
            ),
          ),
          const SizedBox(height: 20),

          // Kategori ve puan
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: product.accentColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  product.category,
                  style: TextStyle(
                    color: product.accentColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ),
              const Spacer(),
              const Icon(Icons.star_rounded, color: Color(0xFFF59E0B), size: 20),
              const SizedBox(width: 4),
              Text(
                product.rating.toStringAsFixed(1),
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: 12),

          Text(
            product.title,
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.w800,
              color: AppTheme.textDark,
            ),
          ),
          const SizedBox(height: 4),
          Text(product.subtitle, style: const TextStyle(color: AppTheme.textMuted)),
          const SizedBox(height: 12),

          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                formatPrice(product.price),
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                  color: AppTheme.primary,
                ),
              ),
              const Spacer(),
              Text(
                product.isLowStock ? 'Son ${product.stock} ürün!' : 'Stokta var',
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: product.isLowStock ? const Color(0xFFDC2626) : const Color(0xFF16A34A),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          const Text(
            'Açıklama',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppTheme.textDark),
          ),
          const SizedBox(height: 8),
          Text(
            product.description,
            style: const TextStyle(height: 1.5, color: Color(0xFF374151)),
          ),
          const SizedBox(height: 24),

          const Text(
            'Özellikler',
            style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: AppTheme.textDark),
          ),
          const SizedBox(height: 10),
          Row(
            children: product.specs.entries
                .map(
                  (spec) => Expanded(
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: AppTheme.border),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            spec.key,
                            style: const TextStyle(fontSize: 11, color: AppTheme.textMuted),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            spec.value,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.textDark,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),

      // Alt kısımda sabit "Sepete Ekle" butonu; adet bilgisi sepet değiştikçe güncellenir.
      bottomNavigationBar: SafeArea(
        minimum: const EdgeInsets.fromLTRB(20, 8, 20, 16),
        child: ListenableBuilder(
          listenable: Cart.instance,
          builder: (context, _) {
            final inCart = Cart.instance.quantityOf(product);
            return FilledButton.icon(
              onPressed: () => _addToCart(context),
              icon: const Icon(Icons.add_shopping_cart_rounded),
              label: Text(inCart == 0 ? 'Sepete Ekle' : 'Sepete Ekle  ·  Sepette $inCart adet'),
            );
          },
        ),
      ),
    );
  }
}
