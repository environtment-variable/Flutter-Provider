import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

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
  static const String _userNameKey = 'user_name';

  final List<Product> _items = [];
  String _userName = '';

  CartModel() {
    loadUserName();
  }

  List<Product> get items => List.unmodifiable(_items);
  int get totalItems => _items.length;
  int get totalHarga => _items.fold(0, (sum, item) => sum + item.harga);
  String get userName => _userName;

  Future<void> loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    _userName = prefs.getString(_userNameKey) ?? '';
    notifyListeners();
  }

  Future<void> setUserName(String name) async {
    final trimmed = name.trim();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userNameKey, trimmed);
    _userName = trimmed;
    notifyListeners();
  }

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