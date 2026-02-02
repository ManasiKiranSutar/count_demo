import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(MyApp());
}

// ================= MAIN APP =================

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}

// ================= SPLASH SCREEN =================

class SplashScreen extends StatefulWidget {
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {

  @override
  void initState() {
    super.initState();
    checkUserLogin();
  }

  // This function checks if user already logged in or not
  Future<void> checkUserLogin() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    bool isLoggedIn = prefs.getBool("isLoggedIn") ?? false;

    if (isLoggedIn) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(child: CircularProgressIndicator()),
    );
  }
}

// ================= LOGIN SCREEN =================

class LoginScreen extends StatefulWidget {
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  void initState() {
    super.initState();
    saveUsersFirstTime();
  }

  // Save 5 login users only one time
  Future<void> saveUsersFirstTime() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    if (!prefs.containsKey("users")) {

      List<Map<String, String>> userList = [
        {"email": "mina@gmail.com", "password": "1234"},
        {"email": "rina@gmail.com", "password": "1234"},
        {"email": "tina@gmail.com", "password": "1234"},
        {"email": "eina@gmail.com", "password": "1234"},
        {"email": "dina@gmail.com", "password": "1234"},
      ];

      await prefs.setString("users", jsonEncode(userList));
    }
  }

  // Login check function
  Future<void> loginUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    String? savedUsers = prefs.getString("users");
    if (savedUsers == null) return;

    List userList = jsonDecode(savedUsers);

    bool loginSuccess = false;

    for (var user in userList) {
      if (user["email"] == emailController.text.trim() &&
          user["password"] == passwordController.text.trim()) {
        loginSuccess = true;
        break;
      }
    }

    if (loginSuccess) {
      await prefs.setBool("isLoggedIn", true);
      await prefs.setString("email", emailController.text.trim());

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Wrong Email or Password")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login Page")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            TextField(
              controller: emailController,
              decoration: InputDecoration(labelText: "Enter Email"),
            ),

            SizedBox(height: 20),

            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(labelText: "Enter Password"),
            ),

            SizedBox(height: 30),

            ElevatedButton(
              onPressed: loginUser,
              child: Text("Login"),
            ),
          ],
        ),
      ),
    );
  }
}

// ================= HOME SCREEN =================

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  String userEmail = "";

  @override
  void initState() {
    super.initState();
    loadUserEmail();
  }

  // Get logged in user email
  Future<void> loadUserEmail() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();

    setState(() {
      userEmail = prefs.getString("email") ?? "";
    });
  }

  // Logout function
  Future<void> logoutUser() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.clear();

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
        actions: [
          IconButton(
            onPressed: logoutUser,
            icon: Icon(Icons.logout),
          ),
        ],
      ),
      body: Center(
        child: Text(
          "Welcome\n$userEmail",
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 22),
        ),
      ),
    );
  }
}
