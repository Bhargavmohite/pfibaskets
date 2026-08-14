import 'package:flutter/material.dart';

class billing_triggers extends StatefulWidget {
  const billing_triggers({super.key});

  @override
  State<billing_triggers> createState() => _billing_triggersState();
}

class _billing_triggersState extends State<billing_triggers> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Text("Billing Triggers..."),
      ),
    );
  }
}