import 'package:flutter/material.dart';
import 'package:pfi_baskets/app/Pages/Innerpages/admin/admin.dart';
import 'package:pfi_baskets/app/Pages/Login/login.dart';

class home extends StatefulWidget {
  const home({super.key});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Profit From it Baskets...",
          style: TextStyle(color: const Color.fromARGB(255, 246, 247, 244)),
        ),
        backgroundColor: const Color.fromARGB(255, 17, 156, 236),
      ),
      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(child: Image.asset('assets/images/logo.png')),
            Container(
              child: Padding(
                padding: const EdgeInsets.all(17),
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.admin_panel_settings_rounded),
                      title: Text("Admin"),
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => admin()),
                      ),
                    ),
                    ListTile(
                      leading: Icon(Icons.settings),
                      title: Text("Settings"),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              width: 250,
              // decoration: BoxDecoration(
              //   border: Border.all(color: Colors.black),
              // ),
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: ElevatedButton(
                  onPressed: () {
                    setState(() {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => login()),
                      );
                    });
                  },
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  child: Text(
                    "Logout",
                    style: TextStyle(color: Colors.white, fontSize: 13),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      body: Center(child: Text("Welcome to The Home Page.....")),
    );
  }
}
