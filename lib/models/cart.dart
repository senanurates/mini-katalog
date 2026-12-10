import 'package:flutter/foundation.dart';

import 'product.dart';

/// Sepetteki tek bir kalem (ürün + adet).
class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});

  double get total => product.price * quantity;
}

/// Basit sepet durumu (state) yönetimi.
/// Ekstra paket kullanılmadığı için Flutter'ın kendi [ChangeNotifier] sınıfı kullanılır;
/// sepet değiştiğinde dinleyen widget'lar (ListenableBuilder) kendini yeniler.
class Cart extends ChangeNotifier {
  Cart._();

  /// Uygulama genelinde tek bir sepet örneği.
  static final Cart instance = Cart._();

  final Map<int, CartItem> _items = {};

  List<CartItem> get items => _items.values.toList();

  bool get isEmpty => _items.isEmpty;

  /// Sepetteki toplam ürün adedi (rozet için).
  int get count => _items.values.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice =>
      _items.values.fold(0.0, (sum, item) => sum + item.total);

  int quantityOf(Product product) => _items[product.id]?.quantity ?? 0;

  void add(Product product) {
    final item = _items[product.id];
    if (item == null) {
      _items[product.id] = CartItem(product: product);
    } else {
      item.quantity++;
    }
    notifyListeners();
  }

  void decrease(Product product) {
    final item = _items[product.id];
    if (item == null) return;
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      _items.remove(product.id);
    }
    notifyListeners();
  }

  void remove(Product product) {
    _items.remove(product.id);
    notifyListeners();
  }

  void clear() {
    _items.clear();
    notifyListeners();
  }
}
