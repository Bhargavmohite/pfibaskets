import 'package:flutter/material.dart';
import 'package:pfi_baskets/app/Pages/Login/login.dart';
import 'package:pfi_baskets/app/Pages/Login/signup.dart';
import 'package:pfi_baskets/app/config/common.dart';
import 'package:pfi_baskets/app/database/database_helper.dart';

class forgot_password extends StatefulWidget {
  const forgot_password({super.key});

  @override
  State<forgot_password> createState() => _forgot_passwordState();
}

class _forgot_passwordState extends State<forgot_password> {
  final TextEditingController email = TextEditingController();
  final TextEditingController newpass = TextEditingController();
  final TextEditingController confirmPass = TextEditingController();
  bool _password = true;
  Future<void> handleforgot(String emails, String newpassword) async {
    try {
      print("Email entered: $emails");
      print("New password: $newpassword");

      final db = await DatabaseHelper.instance.database;

      final result = await db.update(
        'users',
        {'password': newpassword},
        where: 'email = ?',
        whereArgs: [emails],
      );
      print("Rows updated: $result");
      if (result > 0) {
        handlealert(context, "Forgot Password", "Your Password is Updated");
        handleClear([email, newpass]);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => login()),
        );
      } else {
        handlealert(context, "Forgot Password", "Your Password is not Updated");
        handleClear([email, newpass]);
      }
    } catch (e) {
      handlealert(context, "Alert", "Error While Updating the Data : ${e}");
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
                            //logo Image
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
                            //Forgot Message
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Forget password",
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
                            SizedBox(height: 12),
                            //subtitle 1
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "------ Foget Your Password Now ------",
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
                              decoration: InputDecoration(
                                hint: Text(
                                  "Enter Your Email...",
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

                                prefixIcon: Icon(Icons.mail),
                              ),
                            ),
                            //New password
                            TextField(
                              controller: newpass,
                              obscureText: _password,
                              decoration: InputDecoration(
                                prefixIcon: Icon(Icons.key),
                                hint: Text(
                                  "Enter New Password...",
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
                                      _password = !_password;
                                    });
                                  },
                                  icon: Icon(
                                    _password
                                        ? Icons.visibility
                                        : Icons.visibility_off,
                                  ),
                                ),
                              ),
                            ),
                            //confirm password
                            TextField(
                              controller: newpass,
                              obscureText: _password,
                              decoration: InputDecoration(
                                prefixIcon: Icon(Icons.key),
                                hint: Text(
                                  "Confirm Your pass...",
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
                                      _password = !_password;
                                    });
                                  },
                                  icon: Icon(
                                    _password
                                        ? Icons.visibility
                                        : Icons.visibility_off,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(height: 12),
                            //forgot button
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 260,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      handleforgot(
                                        email.text.trim(),
                                        newpass.text,
                                      );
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
                                      "Forgot",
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
                            SizedBox(height: 12),
                            //subtitle 2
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
