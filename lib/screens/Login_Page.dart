// import 'package:flutter/material.dart';
// import 'package:my_project/screens/signup_page.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../style/Colors.dart';
// import 'categoris.dart';
//
// class LoginScreen extends StatefulWidget {
//   @override
//   _LoginScreenState createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends State<LoginScreen> {
//   final TextEditingController _usernameController = TextEditingController();
//   final TextEditingController _passwordController = TextEditingController();
//   String? errorMessage;
//
//   Future<void> login() async {
//     final prefs = await SharedPreferences.getInstance();
//     final savedUsername = prefs.getString("username");
//     final savedPassword = prefs.getString("password");
//
//     if (_usernameController.text.trim() == savedUsername &&
//         _passwordController.text.trim() == savedPassword) {
//       await prefs.setBool("isLoggedIn", true);
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => CategoryPage()),
//       );
//     } else {
//       setState(() {
//         errorMessage = "Invalid username or password!";
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Stack(
//         children: [
//           Container(
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [AppColors.darkBlue, Colors.blueAccent],
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//               ),
//             ),
//           ),
//
//           Center(
//             child: SingleChildScrollView(
//               padding: EdgeInsets.all(20),
//               child: Column(
//                 mainAxisAlignment: MainAxisAlignment.center,
//                 children: [
//                   CircleAvatar(
//                     radius: 55,
//                     backgroundColor: Colors.white.withOpacity(0.2),
//                     child: Icon(Icons.shopping_bag,
//                         size: 60, color: AppColors.white),
//                   ),
//                   SizedBox(height: 25),
//
//                   Text("Welcome Back",
//                       style: TextStyle(
//                           fontSize: 32,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.white)),
//
//                   SizedBox(height: 8),
//                   Text("Login to continue",
//                       style: TextStyle(color: Colors.white70, fontSize: 16)),
//
//                   SizedBox(height: 35),
//
//                   Container(
//                     padding: EdgeInsets.all(20),
//                     decoration: BoxDecoration(
//                       color: Colors.white.withOpacity(0.15),
//                       borderRadius: BorderRadius.circular(25),
//                       boxShadow: [
//                         BoxShadow(
//                           color: Colors.black26,
//                           blurRadius: 10,
//                           offset: Offset(0, 4),
//                         ),
//                       ],
//                     ),
//                     child: Column(
//                       children: [
//                         // Username
//                         TextField(
//                           controller: _usernameController,
//                           style: TextStyle(color: Colors.white),
//                           decoration: InputDecoration(
//                             prefixIcon:
//                             Icon(Icons.person, color: Colors.white70),
//                             labelText: "Username or Mobile",
//                             labelStyle: TextStyle(color: Colors.white70),
//                             filled: true,
//                             fillColor: Colors.white.withOpacity(0.05),
//                             border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(20),
//                                 borderSide: BorderSide.none),
//                           ),
//                         ),
//                         SizedBox(height: 20),
//
//
//                         TextField(
//                           controller: _passwordController,
//                           obscureText: true,
//                           obscuringCharacter: "*",
//                           style: TextStyle(color: Colors.white),
//                           decoration: InputDecoration(
//                             prefixIcon: Icon(Icons.lock, color: Colors.white70),
//                             labelText: "Password",
//                             labelStyle: TextStyle(color: Colors.white70),
//                             filled: true,
//                             fillColor: Colors.white.withOpacity(0.05),
//                             border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(20),
//                                 borderSide: BorderSide.none),
//                           ),
//                         ),
//
//                         if (errorMessage != null) ...[
//                           SizedBox(height: 10),
//                           Text(errorMessage!,
//                               style:
//                               TextStyle(color: Colors.red, fontSize: 14)),
//                         ],
//
//                         SizedBox(height: 25),
//
//
//                         ElevatedButton(
//                           onPressed: login,
//                           style: ElevatedButton.styleFrom(
//                             minimumSize: Size(double.infinity, 55),
//                             backgroundColor: AppColors.orange,
//                             shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(20)),
//                             elevation: 6,
//                           ),
//                           child: Text("Login",
//                               style: TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 20,
//                                   fontWeight: FontWeight.bold)),
//                         ),
//
//                         SizedBox(height: 15),
//
//                         // Signup Link
//                         TextButton(
//                           onPressed: () {
//                             Navigator.pushReplacement(
//                               context,
//                               MaterialPageRoute(
//                                   builder: (_) => SignupScreen()),
//                             );
//                           },
//                           child: Text("Don’t have an account? Signup",
//                               style: TextStyle(color: Colors.white)),
//                         )
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//}
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../style/Colors.dart'; // apka colors.dart file
import 'categoris.dart';
import 'main_screen.dart'; // category page


class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController usernameController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  bool loading = false;
  String? errorMessage;

  Future<void> login() async {
    setState(() {
      loading = true;
      errorMessage = null;
    });

    final response = await http.post(
      Uri.parse("https://dummyjson.com/auth/login"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "username": usernameController.text.trim(),
        "password": passwordController.text.trim(),
      }),
    );

    setState(() => loading = false);

    if (!mounted) return;

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      String token = (data["token"] ?? '').toString();
      print(token);
      if (token.isEmpty) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString("token", token);
        await prefs.setBool("isLoggedIn", true);

        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text("Login Success!")));

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => MainScreen()),
        );
      }
    } else {
      final data = jsonDecode(response.body);
      print(data);
      String token = (data["message"] ?? '').toString();
      setState(() {
        errorMessage = data["message"];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Gradient Background
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.darkBlue, Colors.blueAccent],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),

          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Logo / Avatar
                  CircleAvatar(
                    radius: 55,
                    backgroundColor: Colors.white.withOpacity(0.2),
                    child: Icon(
                      Icons.shopping_bag,
                      size: 60,
                      color: AppColors.white,
                    ),
                  ),
                  const SizedBox(height: 25),

                  const Text(
                    "Welcome Back",
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 8),
                  const Text(
                    "Login to continue",
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),

                  const SizedBox(height: 35),

                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        // Username
                        TextField(
                          controller: usernameController,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            prefixIcon: const Icon(
                              Icons.person,
                              color: Colors.white70,
                            ),
                            labelText: "Username",
                            labelStyle: const TextStyle(color: Colors.white70),
                            filled: true,
                            fillColor: Colors.white.withOpacity(0.05),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Password
                        TextField(
                          controller: passwordController,
                          //obscureText: true,
                          obscuringCharacter: "*",
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            prefixIcon: const Icon(
                              Icons.lock,
                              color: Colors.white70,
                            ),
                            labelText: "Password",
                            labelStyle: const TextStyle(color: Colors.white70),
                            filled: true,
                            fillColor: Colors.white.withOpacity(0.05),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),

                        if (errorMessage != null) ...[
                          const SizedBox(height: 10),
                          Text(
                            errorMessage!,
                            style: const TextStyle(
                              color: Colors.red,
                              fontSize: 14,
                            ),
                          ),
                        ],

                        const SizedBox(height: 25),

                        // Login Button
                        ElevatedButton(
                          onPressed: loading ? null : login,
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(double.infinity, 55),
                            backgroundColor: AppColors.orange,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            elevation: 6,
                          ),
                          child: loading
                              ? const CircularProgressIndicator(
                                  color: Colors.white,
                                )
                              : const Text(
                                  "Login",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 20,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
