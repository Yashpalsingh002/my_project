import 'package:flutter/material.dart';
import 'package:my_project/screens/Login_Page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../style/Colors.dart';

class SignupScreen extends StatefulWidget {
  @override
  _SignupScreenState createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _numberController = TextEditingController();
  String? errorMessage;

  Future<void> signup() async {
    if (_usernameController.text.isEmpty || _passwordController.text.isEmpty) {
      setState(() {
        errorMessage = "Username and password cannot be empty!";
      });
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("username", _usernameController.text.trim());
    await prefs.setString("password", _passwordController.text.trim());
    await prefs.setString("Number", _numberController.text.trim());

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text("Signup Successful.")),
    );

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkBlue,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              ShaderMask(
                shaderCallback: (bounds) => LinearGradient(
                  colors: [AppColors.orange, Colors.yellowAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ).createShader(bounds),
                child: Text(
                  "Sign Up",
                  style: TextStyle(
                    fontSize: 38,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),

              SizedBox(height: 30),


              TextField(
                controller: _usernameController,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.person),
                  labelText: "Username",
                  filled: true,
                  fillColor: AppColors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(34),
                  ),
                  contentPadding:
                  EdgeInsets.symmetric(vertical: 22, horizontal: 20),
                ),
              ),

              SizedBox(height: 15),

              TextField(
                controller: _passwordController,
                obscureText: true,
                obscuringCharacter: "*",
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.lock),
                  labelText: "Password",
                  filled: true,
                  fillColor: AppColors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(34),
                  ),
                  contentPadding:
                  EdgeInsets.symmetric(vertical: 22, horizontal: 20),
                ),
              ),

              SizedBox(height: 15),

              TextField(
                controller: _numberController,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.phone),
                  labelText: "Mobile Number",
                  filled: true,
                  fillColor: AppColors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(34),
                  ),
                  contentPadding:
                  EdgeInsets.symmetric(vertical: 22, horizontal: 20),
                ),
                keyboardType: TextInputType.phone,
              ),

              if (errorMessage != null) ...[
                SizedBox(height: 10),
                Text(errorMessage!,
                    style: TextStyle(color: Colors.red, fontSize: 14)),
              ],

              SizedBox(height: 25),

              ElevatedButton(
                onPressed: signup,
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 65),
                  backgroundColor: AppColors.orange,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(34),
                  ),
                  elevation: 6,
                  shadowColor: Colors.black54,
                ),
                child: Text(
                  "Create Account",
                  style: TextStyle(
                    color: AppColors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Already have an account? ",
                    style: TextStyle(color: Colors.white70, fontSize: 15),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => LoginScreen()),
                      );
                    },
                    child: Text(
                      "Login",
                      style: TextStyle(
                        color: AppColors.orange,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  )
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}