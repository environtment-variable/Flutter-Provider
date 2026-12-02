import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserProvider extends ChangeNotifier {
  static const String _userNameKey = 'user_name_key';

  String _userName = '';
  String get userName => _userName;

  UserProvider() {
    _loadUserName();
  }

  Future<void> _loadUserName() async {
    final prefs = await SharedPreferences.getInstance();
    _userName = prefs.getString(_userNameKey) ?? '';
    notifyListeners();
  }

  Future<void> saveUserName(String name) async {
    final trimmed = name.trim();
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_userNameKey, trimmed);
    _userName = trimmed;
    notifyListeners();
  }
}