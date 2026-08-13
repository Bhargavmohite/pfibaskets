import 'package:flutter/material.dart';
import 'package:pfi_baskets/app/Pages/Innerpages/home.dart';
import 'package:pfi_baskets/app/Pages/Login/login.dart';
import 'package:pfi_baskets/app/database/database_helper.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();

  final bool isLogin = prefs.getBool('isLoggedIn') ?? false;

  final db = await DatabaseHelper.instance.database;

  print('Database created: ${db.path}');
  print('Login Status: $isLogin');

  runApp(MyApp(isLogin: isLogin));
}

class MyApp extends StatelessWidget {
  final bool isLogin;

  const MyApp({super.key, required this.isLogin});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: isLogin ? home() : login(),
    );
  }
}
