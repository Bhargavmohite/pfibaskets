import 'package:flutter/material.dart';
import 'package:pfi_baskets/app/Pages/Innerpages/admin/pages/baskets.dart';
import 'package:pfi_baskets/app/Pages/Innerpages/admin/pages/marketindices.dart';
import 'package:pfi_baskets/app/Pages/Innerpages/admin/pages/masterdata.dart';
import 'package:pfi_baskets/app/Pages/Innerpages/home.dart';

class admin extends StatefulWidget {
  const admin({super.key});

  @override
  State<admin> createState() => _adminState();
}

class _adminState extends State<admin> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Admin Dashboard"),
        backgroundColor: Colors.blue,
        actions: [
          IconButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => home()),
              );
            },
            icon: Icon(Icons.person),
          ),
        ],
      ),
      drawer: Drawer(
        child: Column(
          children: [
            DrawerHeader(child: Image.asset("assets/images/logo.png")),
            Column(
              children: [
                ListTile(
                  leading: Icon(Icons.dashboard),
                  title: Text("Dashboard"),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => admin()),
                    );
                  },
                ),
                ListTile(
                  leading: Icon(Icons.masks_outlined),
                  title: Text("Master Data"),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => masterdata()),
                    );
                  },
                ),

                ListTile(
                  leading: Icon(Icons.shopping_basket_sharp),
                  title: Text("Baskets"),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => baskets()),
                    );
                  },
                ),

                ListTile(
                  leading: Icon(Icons.auto_graph),
                  title: Text("Market indices"),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => marketindices()),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ),
      body: Center(
        child: Container(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [Text("Card 1"), Text("Card 2")],
          ),
        ),
      ),
    );
  }
}
