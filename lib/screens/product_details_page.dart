import 'package:flutter/material.dart';
import '../provider/cart_provider.dart';
import '../style/Colors.dart';
import 'cartpage.dart';
class ProductDetailsPage extends StatelessWidget {
  final Map product;
  ProductDetailsPage({required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white, size: 30),
        backgroundColor: AppColors.darkBlue,
        title: Text(
          product["title"],
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_cart, color: Colors.white),
            onPressed: () async {
              await CartService.loadCart();
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => CartPage()),
              );
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                product["thumbnail"],
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 16),
            Text(
              product["title"],
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              "₹ ${product["price"]}",
              style: TextStyle(fontSize: 20, color: Colors.green),
            ),
            SizedBox(height: 8),
            Text(
              product["description"] ?? "No description available",
              style: TextStyle(fontSize: 16, height: 1.5),
            ),

            SizedBox(height: 20),

            Center(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
                onPressed: () async {
                  await CartService.loadCart();

                  bool isInCart = CartService.items.any(
                          (item) => item["title"] == product["title"]);

                  if (isInCart) {

                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => CartPage()),
                    );
                  } else {

                    String msg = await CartService.addItem({
                      "title": product["title"],
                      "price": product["price"],
                      "thumbnail": product["thumbnail"],
                      "description": product["description"],
                      "quantity": 1,

                    });

                    Color bgColor = msg.contains("Quantity")
                        ? Colors.orange
                        : Colors.green;

                    Icon icon = msg.contains("Quantity")
                        ? Icon(Icons.add_circle, color: Colors.white)
                        : Icon(Icons.check_circle, color: Colors.white);

                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        backgroundColor: bgColor,
                        duration: Duration(seconds: 2),
                        behavior: SnackBarBehavior.floating,
                        content: Row(
                          children: [
                            icon,
                            SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                msg,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }
                },
                icon: Icon(Icons.shopping_cart),
                label: Text("Add to Cart"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
