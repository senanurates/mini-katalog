import 'package:flutter_test/flutter_test.dart';

import 'package:mini_katalog/models/product.dart';
import 'package:mini_katalog/utils/formatters.dart';

void main() {
  test('Fiyat Türk Lirası biçiminde yazılır', () {
    expect(formatPrice(1299.9), '₺1.299,90');
    expect(formatPrice(145), '₺145,00');
    expect(formatPrice(1234567.5), '₺1.234.567,50');
  });

  test('Product.fromJson ve toJson birbiriyle uyumludur', () {
    final json = {
      'id': 1,
      'title': 'Kablosuz Kulaklık',
      'subtitle': 'Test',
      'category': 'Elektronik',
      'price': 1299.90,
      'rating': 4.7,
      'stock': 35,
      'icon': 'headphones',
      'color': '#6366F1',
      'description': 'Açıklama',
      'specs': {'Pil': '30 saat'},
    };
    final product = Product.fromJson(json);
    expect(product.title, 'Kablosuz Kulaklık');
    expect(product.price, 1299.90);
    expect(product.toJson()['specs'], {'Pil': '30 saat'});
  });
}
