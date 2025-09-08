import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileProvider with ChangeNotifier {
  String _name = 'Guest';
  String _email = 'guest@example.com';

  String get name => _name;
  String get email => _email;

  Future<void> loadProfile() async {
    final prefs = await SharedPreferences.getInstance();
    _name = prefs.getString('user_name') ?? 'Guest';
    _email = prefs.getString('user_email') ?? 'guest@example.com';
    notifyListeners();
  }

  Future<void> updateProfile(String name, String email) async {
    final prefs = await SharedPreferences.getInstance();
    _name = name;
    _email = email;
    await prefs.setString('user_name', name);
    await prefs.setString('user_email', email);
    notifyListeners();
  }
}
