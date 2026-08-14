import 'package:flutter/material.dart';

class billing_cycles extends StatefulWidget {
  const billing_cycles({super.key});

  @override
  State<billing_cycles> createState() => _billing_cyclesState();
}

class _billing_cyclesState extends State<billing_cycles> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text("Billing Cycles"),
      ),
    );
  }
}