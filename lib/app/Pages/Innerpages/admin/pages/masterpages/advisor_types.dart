import 'package:flutter/material.dart';

class advisor_types extends StatefulWidget {
  const advisor_types({super.key});

  @override
  State<advisor_types> createState() => _advisor_typesState();
}

class _advisor_typesState extends State<advisor_types> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,

            children: [
              //container
              Container(
                width: 450,
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: const Border(
                    left: BorderSide(color: Colors.blue, width: 4),
                  ),
                  borderRadius: BorderRadius.circular(10),
                ),
                //card
                child: Card(
                  //columns
                  child: Column(
                    // spacing: 12,
                    children: [
                      //padding 1
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        //rows
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            //main text and status
                            Text(
                              "Apex inovators",
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight(500),
                              ),
                            ),
                            TextButton(
                              onPressed: () {},
                              child: Text(
                                "Active",
                                style: TextStyle(
                                  color: const Color.fromARGB(255, 10, 173, 94),
                                ),
                              ),
                              style: TextButton.styleFrom(
                                backgroundColor: const Color.fromARGB(
                                  255,
                                  183,
                                  240,
                                  185,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      //padding 2
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.date_range_rounded),
                                Text("Created on 14/8/26"),
                              ],
                            ),
                            IconButton(
                              onPressed: () {},
                              icon: Icon(Icons.edit),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          
          
          
        },
        child: Icon(Icons.add),
        backgroundColor: Colors.white,
      ),
    );
  }
}
