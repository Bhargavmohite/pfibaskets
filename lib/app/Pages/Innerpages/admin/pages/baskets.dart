import 'package:flutter/material.dart';

class baskets extends StatefulWidget {
  const baskets({super.key});

  @override
  State<baskets> createState() => _basketsState();
}

class _basketsState extends State<baskets> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(body: Center(child: Text("This is Basket page")));
  }
}
