import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:my_project/screens/product_details_page.dart';

import '../modles/product.dart';
import '../modles/productmodles.dart';
import '../provider/cart_provider.dart';
import '../provider/wishlist_provider.dart';
import '../style/Colors.dart';
import 'cartpage.dart';

class ProductListPage extends StatefulWidget {
  final String category;
  ProductListPage({required this.category});

  @override
  _ProductListPageState createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  fatchproduct? products;
  bool isLoading = true;
  TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    fatchproduct_();
  }

  Future<void> fatchproduct_() async {
    String url = "";
    if (widget.category == "all") {
      url = "https://dummyjson.com/products";
    } else {
      url = "https://dummyjson.com/products/category/${widget.category}";
    }
    final response = await http.get(Uri.parse(url));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      setState(() {
        products = fatchproduct.fromJson(data);
        isLoading = false;
      });
    } else {
      throw Exception("Failed to load products");
    }
  }

  Future<void> searchProducts(String query) async {
    if (query.isEmpty) {
      fatchproduct_();
      return;
    }

    setState(() {
      isLoading = true;
    });

    final url = Uri.parse("https://dummyjson.com/products/search?q=$query");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      setState(() {
        products = fatchproduct.fromJson(data);
        isLoading = false;
      });
    } else {
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(
          color: Colors.white,
          size: 30,
        ),
        backgroundColor: AppColors.darkBlue,
        title: Text(
          widget.category,
          style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold, fontSize: 30),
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
      body: SafeArea(
        child: Column(
          children: [
            // 🔎 Search Box
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  hintText: "Search products...",
                  prefixIcon: Icon(Icons.search),
                  suffixIcon: IconButton(
                    icon: Icon(Icons.clear),
                    onPressed: () {
                      _searchController.clear();
                      fatchproduct_(); // Reset to category products
                    },
                  ),
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                  contentPadding:
                  EdgeInsets.symmetric(vertical: 17, horizontal: 15),
                ),
                style: TextStyle(fontWeight: FontWeight.bold),
                onSubmitted: (value) {
                  searchProducts(value);
                },
              ),
            ),

            // 📦 Product Grid
            Expanded(
              child: isLoading
                  ? Center(child: CircularProgressIndicator())
                  : products?.products?.isEmpty == true
                  ? Center(child: Text("No products found"))
                  : LayoutBuilder(
                builder: (context, constraints) {
                  double width = constraints.maxWidth;
                  double itemWidth = (width / 2) - 12;
                  double itemHeight = itemWidth + 120;
                  double aspectRatio = itemWidth / itemHeight;

                  return GridView.builder(
                    padding: EdgeInsets.all(12),
                    gridDelegate:
                    SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: aspectRatio,
                    ),
                    itemCount: products?.products?.length,
                    itemBuilder: (context, index) {
                      final product = products?.products?[index];
                      return InkWell(
                        onTap: () {
                          // Navigator.push(
                          //   context,
                          //   MaterialPageRoute(
                          //     builder: (context) =>
                          //         ProductDetailsPage(
                          //             product: product),
                          //   ),
                          // );
                        },
                        child: Card(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          elevation: 4,
                          child: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment.start,
                            children: [
                              Stack(
                                children: [
                                  ClipRRect(
                                    borderRadius:
                                    BorderRadius.vertical(
                                        top: Radius.circular(16)),
                                    child: Image.network(
                                      product?.thumbnail ?? "",
                                      width: double.infinity,
                                      height: 200,
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                  Positioned(
                                    top: 8,
                                    right: 8,
                                    child: FutureBuilder(
                                      future: WishlistService
                                          .loadWishlist(),
                                      builder: (context, snapshot) {
                                        bool inWishlist =
                                        WishlistService
                                            .isInWishlist(
                                            product?.title ?? "Product");
                                        return IconButton(
                                          icon: Icon(
                                            inWishlist
                                                ? Icons.favorite
                                                : Icons
                                                .favorite_border,
                                            color: Colors.red,
                                          ),
                                          onPressed: () async {
                                            String msg;
                                            if (!inWishlist) {
                                              msg =
                                              await WishlistService
                                                  .addItem(
                                                  product as Map<String, dynamic>);
                                            } else {
                                              await WishlistService
                                                  .removeItem(product?.title??"");
                                              msg =
                                              "Removed from wishlist";
                                            }
                                            setState(() {});
                                            ScaffoldMessenger.of(
                                                context)
                                                .showSnackBar(
                                              SnackBar(
                                                content: Text(msg),
                                                duration: Duration(
                                                    seconds: 1),
                                              ),
                                            );
                                          },
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                              Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product?.title??"",
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                          fontWeight:
                                          FontWeight.bold),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      "₹ ${product?.price??""}",
                                      style: TextStyle(
                                          color: Colors.green,
                                          fontSize: 16),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
