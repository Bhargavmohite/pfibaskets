import 'package:flutter/material.dart';
import 'package:pfi_baskets/app/database/database_helper.dart';

class signup extends StatefulWidget {
  const signup({super.key});

  @override
  State<signup> createState() => _signupState();
}

class _signupState extends State<signup> {
  bool _obscurePassword = true;

  final TextEditingController name = TextEditingController();
  final TextEditingController email = TextEditingController();
  final TextEditingController password = TextEditingController();
  final TextEditingController mobilenumber = TextEditingController();

  handleclear() {
    name.clear();
    email.clear();
    password.clear();
    mobilenumber.clear();
  }

  Future<void> handlesubmit(names, emails, passwords, mobilenumbers) async {
    try {
      final db = await DatabaseHelper.instance.database;
      await db.insert('users', {
        'name': names,
        'email': emails,
        'password': passwords,
        'mobile_number': mobilenumbers,
      });

      print("Database Has been Inserted Successfully");
      
      Navigator.pop(context);

      await handleclear();
    } catch (e) {
      print("Error is created while Insert in data : ${e.toString()}");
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
                            //Register msg
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "Registered A/c",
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
                            SizedBox(height: 3),
                            //subtitle 1
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text("Enter Your Credentails to sigin "),
                              ],
                            ),
                            //Goggle And Apple
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Row(
                                  spacing: 10,
                                  children: [
                                    ElevatedButton(
                                      onPressed: () {},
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
                                      onPressed: () {},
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
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "------ or Sigup Now ------",
                                  style: TextStyle(
                                    color: Colors.grey,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 12),
                            //Name
                            TextField(
                              controller: name,
                              decoration: InputDecoration(
                                hint: Text(
                                  "Enter Your Name...",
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

                                prefixIcon: Icon(Icons.person),
                              ),
                            ),
                            //email
                            TextField(
                              controller: email,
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
                            //password
                            TextField(
                              controller: password,
                              obscureText: _obscurePassword,
                              decoration: InputDecoration(
                                prefixIcon: Icon(Icons.key),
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
                            //Mobile no.
                            TextField(
                              controller: mobilenumber,
                              obscureText: true,
                              keyboardType: TextInputType.numberWithOptions(),
                              decoration: InputDecoration(
                                prefixIcon: Icon(Icons.phone),
                                hint: Text(
                                  "Enter Your Mobile No.",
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
                              ),
                            ),
                            SizedBox(height: 12),
                            //signup
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 260,
                                  child: ElevatedButton(
                                    onPressed: () {
                                      setState(() {
                                        final names = name.text;
                                        final emails = email.text;
                                        final passwords = password.text;
                                        final mobilenumbers = mobilenumber.text;
                                        handlesubmit(
                                          names,
                                          emails,
                                          passwords,
                                          mobilenumbers,
                                        );
                                      });
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color.fromARGB(
                                        255,
                                        20,
                                        91,
                                        212,
                                      ),
                                      foregroundColor: Colors.blue,
                                    ),
                                    child: Text(
                                      "Sign Up",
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
