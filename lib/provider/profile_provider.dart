import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProfileProvider with ChangeNotifier {
  String _name = "Guest User";
  String _email = "guest@example.com";
  String? _imagePath;

  String get name => _name;
  String get email => _email;
  String? get imagePath => _imagePath;

  ProfileProvider() {
    loadProfile();
  }

  Future<void> loadProfile() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _name = prefs.getString("name") ?? _name;
    _email = prefs.getString("email") ?? _email;
    _imagePath = prefs.getString("imagePath");
    notifyListeners();
  }

  Future<void> updateProfile(String name, String email) async {
    _name = name;
    _email = email;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString("name", name);
    await prefs.setString("email", email);
    notifyListeners();
  }

  Future<void> updateImage(String path) async {
    _imagePath = path;
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString("imagePath", path);
    notifyListeners();
  }
}
