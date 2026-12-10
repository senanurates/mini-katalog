import 'package:flutter/material.dart';

import 'models/product.dart';
import 'pages/cart_page.dart';
import 'pages/home_page.dart';
import 'pages/product_detail_page.dart';
import 'pages/product_list_page.dart';
import 'theme/app_theme.dart';

void main() {
  runApp(const MiniKatalogApp());
}

/// Uygulamanın kök widget'ı.
/// Sayfalar arası geçişler isimlendirilmiş rotalarla (Named Routes) yapılır.
class MiniKatalogApp extends StatelessWidget {
  const MiniKatalogApp({super.key});

  static const String homeRoute = '/';
  static const String productsRoute = '/products';
  static const String detailRoute = '/detail';
  static const String cartRoute = '/cart';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Katalog',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: homeRoute,
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case homeRoute:
            return MaterialPageRoute(
              builder: (_) => const HomePage(),
              settings: settings,
            );
          case productsRoute:
            // Argüman olarak isteğe bağlı bir kategori adı gelebilir.
            return MaterialPageRoute(
              builder: (_) => ProductListPage(
                initialCategory: settings.arguments as String?,
              ),
              settings: settings,
            );
          case detailRoute:
            // Argüman olarak seçilen ürün gelir (Route Arguments).
            return MaterialPageRoute(
              builder: (_) => ProductDetailPage(
                product: settings.arguments as Product,
              ),
              settings: settings,
            );
          case cartRoute:
            return MaterialPageRoute(
              builder: (_) => const CartPage(),
              settings: settings,
            );
          default:
            return MaterialPageRoute(builder: (_) => const HomePage());
        }
      },
    );
  }
}
