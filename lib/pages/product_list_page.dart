import 'package:flutter/material.dart';

import '../models/product.dart';
import '../services/product_service.dart';
import '../theme/app_theme.dart';
import '../widgets/cart_button.dart';
import '../widgets/product_card.dart';

/// Ürün listesi: arama, kategori filtresi ve GridView ile ürün kartları.
class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key, this.initialCategory});

  /// Ana sayfadan bir kategoriye tıklanarak gelindiyse o kategori seçili açılır.
  final String? initialCategory;

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  static const String _all = 'Tümü';

  late final Future<List<Product>> _productsFuture;
  final TextEditingController _searchController = TextEditingController();

  String _query = '';
  late String _selectedCategory;

  @override
  void initState() {
    super.initState();
    _productsFuture = ProductService.loadProducts();
    _selectedCategory = widget.initialCategory ?? _all;
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Arama metni ve seçili kategoriye göre filtreleme.
  List<Product> _filter(List<Product> products) {
    final q = _query.trim().toLowerCase();
    return products.where((p) {
      final matchesCategory = _selectedCategory == _all || p.category == _selectedCategory;
      final matchesQuery = q.isEmpty ||
          p.title.toLowerCase().contains(q) ||
          p.subtitle.toLowerCase().contains(q) ||
          p.category.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ürünler'),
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
          final categories = [_all, ...ProductService.categoriesOf(products)];
          final visible = _filter(products);

          return Column(
            children: [
              // Arama kutusu
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
                child: TextField(
                  controller: _searchController,
                  onChanged: (value) => setState(() => _query = value),
                  decoration: InputDecoration(
                    hintText: 'Ürün, kategori ara...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _query.isEmpty
                        ? null
                        : IconButton(
                            icon: const Icon(Icons.close_rounded),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _query = '');
                            },
                          ),
                  ),
                ),
              ),

              // Kategori filtreleri
              SizedBox(
                height: 40,
                child: ListView.separated(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  scrollDirection: Axis.horizontal,
                  itemCount: categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final category = categories[index];
                    final selected = category == _selectedCategory;
                    return ChoiceChip(
                      label: Text(category),
                      selected: selected,
                      showCheckmark: false,
                      onSelected: (_) => setState(() => _selectedCategory = category),
                      selectedColor: AppTheme.textDark,
                      backgroundColor: Colors.white,
                      side: BorderSide(color: selected ? AppTheme.textDark : AppTheme.border),
                      labelStyle: TextStyle(
                        color: selected ? Colors.white : AppTheme.textDark,
                        fontWeight: FontWeight.w500,
                      ),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    );
                  },
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 20, 6),
                child: Row(
                  children: [
                    Text(
                      '${visible.length} ürün listeleniyor',
                      style: const TextStyle(color: AppTheme.textMuted, fontSize: 13),
                    ),
                  ],
                ),
              ),

              // Ürün kartları (GridView.builder)
              Expanded(
                child: visible.isEmpty
                    ? const _EmptyResult()
                    : GridView.builder(
                        padding: const EdgeInsets.fromLTRB(20, 6, 20, 24),
                        itemCount: visible.length,
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 14,
                          crossAxisSpacing: 14,
                          childAspectRatio: 0.72,
                        ),
                        itemBuilder: (context, index) => ProductCard(product: visible[index]),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _EmptyResult extends StatelessWidget {
  const _EmptyResult();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.search_off_rounded, size: 56, color: AppTheme.textMuted),
          SizedBox(height: 12),
          Text(
            'Aramanıza uygun ürün bulunamadı',
            style: TextStyle(fontWeight: FontWeight.w600, color: AppTheme.textDark),
          ),
          SizedBox(height: 4),
          Text(
            'Farklı bir kelime veya kategori deneyin.',
            style: TextStyle(color: AppTheme.textMuted),
          ),
        ],
      ),
    );
  }
}
