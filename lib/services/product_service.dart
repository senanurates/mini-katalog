import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;

import '../models/product.dart';

/// Ürün verilerini sağlayan servis.
/// Gerçek bir API yerine assets/data/products.json dosyası okunarak
/// API yanıtı simüle edilir (JSON simülasyonu).
class ProductService {
  ProductService._();

  static List<Product>? _cache;

  static Future<List<Product>> loadProducts() async {
    if (_cache != null) return _cache!;

    // Ağ gecikmesini simüle etmek için kısa bir bekleme
    await Future.delayed(const Duration(milliseconds: 400));

    final jsonString = await rootBundle.loadString('assets/data/products.json');
    final List<dynamic> data = jsonDecode(jsonString) as List<dynamic>;

    _cache = data
        .map((item) => Product.fromJson(item as Map<String, dynamic>))
        .toList();
    return _cache!;
  }

  /// Ürünlerden benzersiz kategori listesini çıkarır.
  static List<String> categoriesOf(List<Product> products) {
    final set = <String>{};
    for (final p in products) {
      set.add(p.category);
    }
    return set.toList();
  }
}
