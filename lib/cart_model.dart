import 'package:flutter/material.dart';

class Product {
  final String nama;
  final int harga;
  final String imageUrl;

  Product({
    required this.nama,
    required this.harga,
    required this.imageUrl,
  });
}

class CartModel extends ChangeNotifier {
  final List<Product> _items = [];

  List<Product> get items => List.unmodifiable(_items);
  int get totalItems => _items.length;
  int get totalHarga => _items.fold(0, (sum, item) => sum + item.harga);

  void add(Product product) {
    _items.add(product);
    notifyListeners();
  }

  void removeAt(int index) {
    if (index >= 0 && index < _items.length) {
      _items.removeAt(index);
      notifyListeners();
    }
  }
}