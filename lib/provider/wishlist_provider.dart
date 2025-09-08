import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class WishlistService {
  static List<Map<String, dynamic>> items = [];


  static Future<void> loadWishlist() async {
    final prefs = await SharedPreferences.getInstance();
    String? data = prefs.getString("wishlist");
    if (data != null) {
      items = List<Map<String, dynamic>>.from(json.decode(data));
    }
  }


  static Future<void> saveWishlist() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setString("wishlist", json.encode(items));
  }


  static Future<String> addItem(Map<String, dynamic> product) async {
    await loadWishlist();
    bool exists = items.any((item) => item["title"] == product["title"]);
    if (!exists) {
      items.add(product);
      await saveWishlist();
      return "Added to wishlist";
    } else {
      return "Already in wishlist";
    }
  }

  static Future<void> removeItem(String title) async {
    items.removeWhere((item) => item["title"] == title);
    await saveWishlist();
  }


  static bool isInWishlist(String title) {
    return items.any((item) => item["title"] == title);
  }

  static List<Map<String, dynamic>> getWishlist() {
    return items;
  }
}
