import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class CartService {
  static List<Map<String, dynamic>> items = [];


  static Future<void> saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    String cartJson = jsonEncode(items);
    await prefs.setString("cart", cartJson);
  }


  static Future<void> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    String? cartJson = prefs.getString("cart");
    if (cartJson != null) {
      List decoded = jsonDecode(cartJson);
      items = decoded.map((e) => Map<String, dynamic>.from(e)).toList();
    }
  }


  static Future<String> addItem(Map<String, dynamic> product) async {
    var existing = items.indexWhere((item) => item["title"] == product["title"]);
    String message;
    if (existing != -1) {

      message = "you are Already Added";

    } else {
      items.add(product);
      message = "Added to cart ✅";

    }
    await saveCart();
    return message;
  }


  static Future<void> removeItem(int index) async {
    items.removeAt(index);
    await saveCart();
  }


  static Future<void> updateQuantity(int index, bool isAdd) async {
    if (isAdd) {
      items[index]["quantity"]++;
    } else {
      if (items[index]["quantity"] > 1) {
        items[index]["quantity"]--;
      }
    }
    await saveCart();
  }


  static double getTotalPrice() {
    double total = 0;
    for (var item in items) {
      total += item["price"] * item["quantity"];
    }
    return total;
  }
}
