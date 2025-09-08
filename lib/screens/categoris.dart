
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:my_project/screens/product_List_page.dart';

import '../drawer.dart';
import '../provider/cart_provider.dart';
import '../style/Colors.dart';
import 'cartpage.dart';

class CategoryPage extends StatefulWidget {
  @override
  _CategoryPageState createState() => _CategoryPageState();
}

class _CategoryPageState extends State<CategoryPage> {
  List<Map<String, String>> categories = [
    {"name": "Men", "image": "assest/product_image/boy.png"},
    {"name": "Women", "image": "assest/product_image/woman.png"},
    {"name": "Accessories", "image": "assest/product_image/handbags.png"},
    {"name": "Shoes", "image": "assest/product_image/sneakers.png"},

  ];

  String searchQuery = "";
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    final filteredCategories = categories.where((cat) {
      final name = cat["name"]!.toLowerCase();
      return name.contains(searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        elevation: 0,
        toolbarHeight: 70,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.darkBlue, Colors.blueAccent],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: Text(
          "Categories",
          style: TextStyle(
              fontSize: 26, fontWeight: FontWeight.bold, color: Colors.white),
        ),
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white, size: 28),
        actions: [
          IconButton(
            icon: Icon(Icons.shopping_cart, color: Colors.white, size: 28),
            onPressed: () async {
              await CartService.loadCart();
              Navigator.push(
                  context, MaterialPageRoute(builder: (_) => CartPage()));
            },
          ),
        ],
      ),
      drawer: MyDrawer(),
      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Column(
        children: [

          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
              decoration: InputDecoration(
                prefixIcon: Icon(Icons.search, color: Colors.blueAccent),
                hintText: "Search categories...",
                hintStyle: TextStyle(color: Colors.black54),
                filled: true,
                fillColor: Colors.white,
                contentPadding:
                EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),


          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(16),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 2 columns
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.9,
              ),
              itemCount: filteredCategories.length,
              itemBuilder: (context, index) {
                final category = filteredCategories[index];
                return GestureDetector(
                  onTap: () {
                    String apiCategory = "";
                    if (category["name"] == "AllProduct") apiCategory = "all";
                    if (category["name"] == "Men") apiCategory = "mens-shirts";
                    if (category["name"] == "Women") apiCategory = "womens-dresses";
                    if (category["name"] == "Accessories") apiCategory = "womens-bags";
                    if (category["name"] == "Shoes") apiCategory = "mens-shoes";

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            ProductListPage(category: apiCategory),
                      ),
                    );
                  },
                  child: AnimatedContainer(
                    duration: Duration(milliseconds: 200),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 8,
                          spreadRadius: 2,
                          offset: Offset(2, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Image.asset(
                              category["image"] ?? "",
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          category["name"] ?? "",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: AppColors.darkBlue,
                          ),
                        ),
                        SizedBox(height: 12),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
