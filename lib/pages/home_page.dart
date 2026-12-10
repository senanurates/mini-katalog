import 'package:flutter/material.dart';

import '../main.dart';
import '../models/product.dart';
import '../services/product_service.dart';
import '../theme/app_theme.dart';
import '../widgets/cart_button.dart';
import '../widgets/product_card.dart';
import '../widgets/section_header.dart';

/// Ana sayfa: karşılama, banner, kategoriler ve öne çıkan ürünler.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final Future<List<Product>> _productsFuture;

  static const Map<String, IconData> _categoryIcons = {
    'Elektronik': Icons.devices_other_rounded,
    'Giyim': Icons.checkroom_rounded,
    'Kitap': Icons.menu_book_rounded,
    'Kozmetik': Icons.spa_rounded,
    'Ev ve Yaşam': Icons.chair_rounded,
  };

  @override
  void initState() {
    super.initState();
    _productsFuture = ProductService.loadProducts();
  }

  void _openProducts([String? category]) {
    Navigator.pushNamed(context, MiniKatalogApp.productsRoute, arguments: category);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 72,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Merhaba 👋', style: TextStyle(fontSize: 13, color: AppTheme.textMuted)),
            SizedBox(height: 2),
            Text('NovaStore', style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800)),
          ],
        ),
        actions: const [CartButton()],
      ),
      body: FutureBuilder<List<Product>>(
        future: _productsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState != ConnectionState.done) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return Center(child: Text('Ürünler yüklenemedi: ${snapshot.error}'));
          }

          final products = snapshot.data!;
          final categories = ProductService.categoriesOf(products);
          final featured = [...products]..sort((a, b) => b.rating.compareTo(a.rating));

          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            children: [
              // Arama kutusu: dokununca ürün listesi sayfasına gider
              GestureDetector(
                onTap: _openProducts,
                child: AbsorbPointer(
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Ürün ara...',
                      prefixIcon: const Icon(Icons.search_rounded),
                      hintStyle: TextStyle(color: Colors.grey.shade500),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),

              // Banner (Image.asset ile yerel görsel)
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Image.asset(
                  'assets/images/banner.png',
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(height: 24),

              // Kategoriler
              const SectionHeader(title: 'Kategoriler'),
              const SizedBox(height: 12),
              SizedBox(
                height: 92,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    return _CategoryTile(
                      label: category,
                      icon: _categoryIcons[category] ?? Icons.category_rounded,
                      onTap: () => _openProducts(category),
                    );
                  },
                ),
              ),
              const SizedBox(height: 20),

              // Öne çıkan ürünler (en yüksek puanlı 4 ürün)
              SectionHeader(
                title: 'Öne Çıkanlar',
                actionText: 'Tümünü gör',
                onAction: _openProducts,
              ),
              const SizedBox(height: 8),
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 4,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 14,
                  crossAxisSpacing: 14,
                  childAspectRatio: 0.72,
                ),
                itemBuilder: (context, index) => ProductCard(product: featured[index]),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({required this.label, required this.icon, required this.onTap});

  final String label;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: SizedBox(
        width: 78,
        child: Column(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: AppTheme.border),
              ),
              child: Icon(icon, color: AppTheme.primary, size: 28),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12, color: AppTheme.textDark),
            ),
          ],
        ),
      ),
    );
  }
}
