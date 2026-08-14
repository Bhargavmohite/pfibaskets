import 'package:flutter/material.dart';
import 'package:pfi_baskets/app/Pages/Innerpages/home.dart';
import 'package:pfi_baskets/app/Pages/Login/forgot_password.dart';
import 'package:pfi_baskets/app/Pages/Login/signup.dart';
import 'package:pfi_baskets/app/config/common.dart';
import 'package:pfi_baskets/app/database/database_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqlite_api.dart';

class login extends StatefulWidget {
  const login({super.key});

  @override
  State<login> createState() => _loginState();
}

class _loginState extends State<login> {
  bool _obscurePassword = true;

  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();

  Future<void> handlesubmit(emails, passwords) async {
    try {
      final db = await DatabaseHelper.instance.database;

      final user = await db.query(
        'users',
        where: 'email = ? AND password = ?',
        whereArgs: [emails, passwords],
      );

      if (user.isNotEmpty) {
        
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('isLoggedIn', true);
        await prefs.setInt('userId', user.first['id'] as int);

        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => home()),
        );
        
        handlealert(context, "Login Success", "Login has Done Successfully");

        handleClear([email, password]);
      } else {
        handlealert(context, "Login Failed", "Invalid email and Password");
        handleClear([email, password]);
      }
    } catch (e) {
      print("Error While fetching the Data :${e.toString()}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        color: const Color(0xFFF4F7FB),
        child: Center(
          child: Container(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: Card(
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          spacing: 10,
                          children: [
                            //logo image
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 100,
                                  height: 100,
                                  child: Image.asset("assets/images/logo.png"),
                                ),
                              ],
                            ),
                            //welcome Msg
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Welcome Back",
                                  style: TextStyle(
                                    fontSize: 30,
                                    fontWeight: FontWeight(700),
                                    color: const Color.fromARGB(
                                      255,
                                      21,
                                      46,
                                      80,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            //title 1
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Enter Your Credentails to Login ",
                                  style: TextStyle(
                                    color: const Color(0xFF1E293B),
                                  ),
                                ),
                              ],
                            ),
                            //Apple and Goggle
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Row(
                                  spacing: 10,
                                  children: [
                                    ElevatedButton(
                                      onPressed: () {
                                        handleUnderBuild(context);
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color.fromARGB(
                                          255,
                                          255,
                                          255,
                                          255,
                                        ),
                                        foregroundColor: const Color.fromARGB(
                                          255,
                                          0,
                                          0,
                                          0,
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          Container(
                                            width: 30,
                                            height: 30,
                                            child: Image.asset(
                                              "assets/images/goggle.jpg",
                                            ),
                                          ),
                                          Text(" Goggle"),
                                        ],
                                      ),
                                    ),
                                    ElevatedButton(
                                      onPressed: () {
                                        handleUnderBuild(context);
                                      },
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: const Color.fromARGB(
                                          255,
                                          255,
                                          255,
                                          255,
                                        ),
                                        foregroundColor: const Color.fromARGB(
                                          255,
                                          0,
                                          0,
                                          0,
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Container(
                                            width: 20,
                                            height: 20,
                                            child: Image.asset(
                                              "assets/images/apple.jpg",
                                            ),
                                          ),
                                          Text(" Apple"),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            SizedBox(height: 12),
                            //subtitle 1
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "------ or Sigin with Email ------",
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 12),
                            //email
                            TextField(
                              controller: email,
                              decoration: InputDecoration(
                                hint: Text(
                                  "Enter Your Email...",
                                  style: TextStyle(color: Colors.blueGrey),
                                ),

                                prefixIcon: Icon(
                                  Icons.mail,
                                  color: const Color.fromARGB(255, 19, 28, 77),
                                ),

                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(11),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(11),
                                  ),
                                  borderSide: BorderSide(
                                    color: Colors.green,
                                    width: 1,
                                  ),
                                ),
                              ),
                            ),
                            //password
                            TextField(
                              controller: password,
                              obscureText: _obscurePassword,
                              decoration: InputDecoration(
                                prefixIcon: Icon(
                                  Icons.key,
                                  color: const Color.fromARGB(255, 19, 28, 77),
                                ),
                                hint: Text(
                                  "Enter Your Password...",
                                  style: TextStyle(color: Colors.blueGrey),
                                ),

                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(11),
                                  ),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.all(
                                    Radius.circular(11),
                                  ),
                                  borderSide: BorderSide(
                                    color: Colors.green,
                                    width: 1,
                                  ),
                                ),
                                suffixIcon: IconButton(
                                  onPressed: () {
                                    setState(() {
                                      _obscurePassword = !_obscurePassword;
                                    });
                                  },
                                  icon: Icon(
                                    _obscurePassword
                                        ? Icons.visibility
                                        : Icons.visibility_off,
                                  ),
                                ),
                              ),
                            ),
                            //subtitle 2
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  "Remember me",
                                  style: TextStyle(fontSize: 12),
                                ),
                                InkWell(
                                  onTap: () {
                                    setState(() {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              forgot_password(),
                                        ),
                                      );
                                    });
                                  },
                                  child: Text(
                                    "Forgot Password ?",
                                    style: TextStyle(
                                      fontSize: 10,
                                      color: Colors.blue,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 12),
                            //signin button
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 260,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      setState(() {
                                        final emails = email.text;
                                        final passwords = password.text;
                                        handlesubmit(emails, passwords);
                                      });
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color.fromARGB(
                                        255,
                                        50,
                                        129,
                                        233,
                                      ),
                                      foregroundColor: Colors.blue,
                                    ),
                                    child: Text(
                                      "Sign In",
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: Colors.white,
                                        fontWeight: FontWeight(600),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            //subtitle 3
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Not registered Yet ? ",
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 14,
                                  ),
                                ),
                                InkWell(
                                  onTap: () {
                                    setState(() {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => signup(),
                                        ),
                                      );
                                    });
                                  },
                                  child: Text(
                                    "Create Account",
                                    style: TextStyle(
                                      color: Colors.blueAccent,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 12),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
