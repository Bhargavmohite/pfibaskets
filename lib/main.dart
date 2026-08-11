import 'package:flutter/material.dart';
import 'package:pfi_baskets/app/Pages/Login/login.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PFI Baskets',
      theme: ThemeData(),
      debugShowCheckedModeBanner: false,
      home: login(),
    );
  }
}
