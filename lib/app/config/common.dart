import 'package:flutter/material.dart';

//Under Develop Function
void handleUnderBuild(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: Colors.white,
      title: const Text(
        "Alert",
        style: TextStyle(color: Color.fromARGB(255, 196, 186, 186)),
      ),
      content: const Text(
        "This Feature is Under Development. "
        "It will come in Future Updates. Thank You.",
      ),
      actions: [
        ElevatedButton(
          onPressed: () => Navigator.pop(context),
          style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
          child: const Text("Cancel", style: TextStyle(color: Colors.white)),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(context),
          style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
          child: const Text("Okay", style: TextStyle(color: Colors.white)),
        ),
      ],
    ),
  );
}

//to handle From alert
void handlealert(BuildContext context,String titles,String contents) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      backgroundColor: Colors.white,
      title: Text(
        titles,
        style: TextStyle(color: Color.fromARGB(255, 196, 186, 186)),
      ),
      content: Text(
        contents
      ),
      actions: [
        ElevatedButton(
          onPressed: () => Navigator.pop(context),
          style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
          child: const Text("Cancel", style: TextStyle(color: Colors.white)),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(context),
          style: ElevatedButton.styleFrom(backgroundColor: Colors.black),
          child: const Text("Okay", style: TextStyle(color: Colors.white)),
        ),
      ],
    ),
  );
}

//To Make The forms Filled Empty
void handleClear(List<TextEditingController> controller) {
  for (final a in controller) {
    a.clear();
  }
  ;
}
