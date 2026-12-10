import 'package:flutter/material.dart';

/// Ürün veri modeli.
/// assets/data/products.json dosyasındaki her kayıt bir [Product] nesnesine dönüştürülür.
class Product {
  final int id;
  final String title;
  final String subtitle;
  final String category;
  final double price;
  final double rating;
  final int stock;
  final String icon;
  final String color;
  final String description;
  final Map<String, String> specs;

  const Product({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.category,
    required this.price,
    required this.rating,
    required this.stock,
    required this.icon,
    required this.color,
    required this.description,
    required this.specs,
  });

  /// JSON (Map) -> Product
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as int,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String? ?? '',
      category: json['category'] as String,
      price: (json['price'] as num).toDouble(),
      rating: (json['rating'] as num?)?.toDouble() ?? 0,
      stock: json['stock'] as int? ?? 0,
      icon: json['icon'] as String? ?? 'shopping_bag',
      color: json['color'] as String? ?? '#6366F1',
      description: json['description'] as String? ?? '',
      specs: (json['specs'] as Map<String, dynamic>? ?? {})
          .map((key, value) => MapEntry(key, value.toString())),
    );
  }

  /// Product -> JSON (Map)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'subtitle': subtitle,
      'category': category,
      'price': price,
      'rating': rating,
      'stock': stock,
      'icon': icon,
      'color': color,
      'description': description,
      'specs': specs,
    };
  }

  /// "#RRGGBB" biçimindeki rengi Flutter [Color] nesnesine çevirir.
  Color get accentColor {
    final hex = color.replaceFirst('#', '');
    return Color(int.parse('FF$hex', radix: 16));
  }

  /// JSON'daki ikon adını Material ikonuna eşler.
  IconData get iconData => _icons[icon] ?? Icons.shopping_bag_outlined;

  bool get isLowStock => stock < 10;

  static const Map<String, IconData> _icons = {
    'headphones': Icons.headphones_rounded,
    'watch': Icons.watch_rounded,
    'speaker': Icons.speaker_rounded,
    'checkroom': Icons.checkroom_rounded,
    'dry_cleaning': Icons.dry_cleaning_rounded,
    'ac_unit': Icons.ac_unit_rounded,
    'menu_book': Icons.menu_book_rounded,
    'auto_stories': Icons.auto_stories_rounded,
    'spa': Icons.spa_rounded,
    'wb_sunny': Icons.wb_sunny_rounded,
    'coffee': Icons.coffee_rounded,
    'light': Icons.light_rounded,
  };
}
