import 'package:flutter/foundation.dart';

class Product {
  final String name;
  final String imageAsset;
  final String description;

  Product(this.name, this.imageAsset, this.description);
}

class CartModel extends ChangeNotifier {
  final List<Product> _items = [];

  List<Product> get items => _items;

  int get totalItems => _items.length;

  void add(Product product) {
    _items.add(product);
    notifyListeners();
  }

  // Menghapus produk dari keranjang
  void removeAt(int index) {
    _items.removeAt(index);
    notifyListeners();
  }
}
