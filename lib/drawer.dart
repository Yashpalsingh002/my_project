import 'dart:io';
import 'package:flutter/material.dart';
import 'package:my_project/screens/Login_Page.dart';
import 'package:my_project/screens/cartpage.dart';
import 'package:my_project/screens/categoris.dart';
import 'package:my_project/screens/profile_screen.dart';
import 'package:my_project/screens/wishlist_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:provider/provider.dart';
import '../provider/profile_provider.dart';
import '../style/Colors.dart';

class MyDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final profile = Provider.of<ProfileProvider>(context);

    return Drawer(
      child: Column(
        children: [
          UserAccountsDrawerHeader(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.darkBlue, Colors.blueAccent],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            currentAccountPicture: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ProfileScreen()),
                );
              },
              child: CircleAvatar(
                radius: 40,
                backgroundImage: profile.imagePath != null &&
                    profile.imagePath!.isNotEmpty
                    ? FileImage(File(profile.imagePath!))
                    : AssetImage("assets/profile.png") as ImageProvider,
              ),
            ),
            accountName: Text(
              profile.name.isNotEmpty ? profile.name : "Guest User",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
            ),
            accountEmail: Text(
              profile.email.isNotEmpty ? profile.email : "No Email",
              style: TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ),

          Expanded(
            child: ListView(
              children: [
                _buildDrawerItem(
                  icon: Icons.home,
                  text: "Home",
                  onTap: () => Navigator.pop(context),
                ),
                _buildDrawerItem(
                  icon: Icons.category,
                  text: "Categories",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => CategoryPage()),
                    );
                  },
                ),
                _buildDrawerItem(
                  icon: Icons.shopping_cart,
                  text: "My Cart",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => CartPage()),
                    );
                  },
                ),
                _buildDrawerItem(
                  icon: Icons.person,
                  text: "Profile",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => ProfileScreen()),
                    );
                  },
                ),


                _buildDrawerItem(
                  icon: Icons.favorite,
                  text: "WishList",
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => WishlistPage()),
                    );
                  },
                ),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text("Account",
                      style: TextStyle(
                          color: Colors.grey[600],
                          fontWeight: FontWeight.bold)),
                ),

                _buildDrawerItem(
                  icon: Icons.logout,
                  text: "Logout",
                  color: Colors.red,
                  onTap: () async {
                    final prefs = await SharedPreferences.getInstance();
                    await prefs.remove("token");
                    await prefs.setBool("isLoggedIn", false);
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => LoginScreen()),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
    Color? color,
  }) {
    return InkWell(
      onTap: onTap,
      child: ListTile(
        leading: Icon(icon, color: color ?? AppColors.darkBlue),
        title: Text(
          text,
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}
