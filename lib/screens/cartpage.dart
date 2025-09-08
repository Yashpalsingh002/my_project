import 'package:flutter/material.dart';
import 'package:my_project/screens/product_details_page.dart';
import '../modles/productmodles.dart';
import '../provider/cart_provider.dart';
import '../style/Colors.dart';

class CartPage extends StatefulWidget {
  @override
  _CartPageState createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  fatchproduct? products;
  @override
  void initState() {
    super.initState();
    _loadCart();
  }

  void _loadCart() async {
    await CartService.loadCart();
    setState(() {});
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text(
          "My Cart",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        iconTheme: IconThemeData(color: Colors.white, size: 28),
        backgroundColor: AppColors.darkBlue,
      ),
      body: CartService.items.isEmpty
          ? Center(
          child: Text("🛒 Your Cart is Empty",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500)))
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: CartService.items.length,
              itemBuilder: (context, index) {
            //    itemBuilder: (context, index) {
                  final item = CartService.items[index];
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ProductDetailsPage(product: item),
                        ),
                      );
                    },
                    child: Card(
                      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      child: Padding(
                        padding: EdgeInsets.all(10),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                item["thumbnail"],
                                width: 70,
                                height: 70,
                                fit: BoxFit.cover,
                              ),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(item["title"],
                                      style: TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.w600)),
                                  SizedBox(height: 6),
                                  Text("₹ ${item["price"]}",
                                      style: TextStyle(
                                          fontSize: 14,
                                          color: Colors.grey[700])),
                                  SizedBox(height: 6),
                                  Row(
                                    children: [
                                      _quantityButton(Icons.remove, () async {
                                        await CartService.updateQuantity(index, false);
                                        setState(() {});
                                      }),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 8),
                                        child: Text(
                                          "${item["quantity"]}",
                                          style: TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      _quantityButton(Icons.add, () async {
                                        await CartService.updateQuantity(index, true);
                                        setState(() {});
                                      }),
                                    ],
                                  )
                                ],
                              ),
                            ),
                            IconButton(
                              icon: Icon(Icons.delete, color: Colors.red),
                              onPressed: () async {
                                await CartService.removeItem(index);
                                setState(() {});
                              },
                            )
                          ],
                        ),
                      ),
                    ),
                  );
                }

                ),
          ),
          // Bottom Checkout Section
          Container(
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, -2))
              ],
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text("Total:",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    Text(
                        "₹ ${CartService.getTotalPrice().toStringAsFixed(2)}",
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold,
                            color: AppColors.darkBlue)),
                  ],
                ),
                SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColors.darkBlue,
                      padding: EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content: Text("✅ Checkout Successful"),
                            backgroundColor: Colors.green),
                      );
                    },
                    child: Text("Proceed to Checkout",
                        style:
                        TextStyle(fontSize: 18, color: Colors.white)),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _quantityButton(IconData icon, VoidCallback onPressed) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade400),
          borderRadius: BorderRadius.circular(6),
        ),
        child: Icon(icon, size: 20),
      ),
    );
  }
}
