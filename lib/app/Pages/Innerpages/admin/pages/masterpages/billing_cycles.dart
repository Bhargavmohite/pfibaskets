import 'package:flutter/material.dart';
import 'package:pfi_baskets/app/database/database_helper.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

class billingcycles extends StatefulWidget {
  // const billingcycles({super.key});
  final String searchQuery;

  const billingcycles({super.key, this.searchQuery = ''});

  @override
  State<billingcycles> createState() => _billingcyclesState();
}

class _billingcyclesState extends State<billingcycles> {
  bool isSwitched = false;

  TextEditingController cyclename = TextEditingController();
  TextEditingController oldCycleName = TextEditingController();
  TextEditingController newCycleName = TextEditingController();

  List<Map<String, dynamic>> cycles = [];
  List<Map<String, dynamic>> filteredCycles = [];
  @override
  void initState() {
    super.initState();
    loadCycles();
  }

  //filter function

  void filterCycles(String query) {
    final search = query.trim().toLowerCase();

    setState(() {
      if (search.isEmpty) {
        filteredCycles = List<Map<String, dynamic>>.from(cycles);
      } else {
        filteredCycles = cycles.where((cycle) {
          return cycle['name'].toString().toLowerCase().contains(search);
        }).toList();
      }
    });
  }

  // Get current logged-in user's ID
  Future<int?> getCurrentUserId() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getInt('userId');
  }

  // Load only logged-in user's billing cycles
  Future<void> loadCycles() async {
    try {
      final db = await DatabaseHelper.instance.database;

      final int? userId = await getCurrentUserId();

      if (userId == null) {
        Fluttertoast.showToast(msg: "User ID not found");
        return;
      }

      final result = await db.query(
        'billingcycles',
        where: 'user_id = ?',
        whereArgs: [userId],
        orderBy: 'id DESC',
      );

      setState(() {
        cycles = List<Map<String, dynamic>>.from(result);
      });
    } catch (e) {
      print("Error loading billing cycles: $e");

      Fluttertoast.showToast(msg: "Error loading billing cycles");
    }
  }

  // INSERT
  Future<void> handlesubmit() async {
    try {
      final db = await DatabaseHelper.instance.database;

      final prefs = await SharedPreferences.getInstance();

      final int? userId = prefs.getInt('userId');

      if (userId == null) {
        Fluttertoast.showToast(msg: "User ID not found");
        return;
      }

      if (cyclename.text.trim().isEmpty) {
        Fluttertoast.showToast(msg: "Enter billing cycle name");
        return;
      }

      final String currentDate = DateTime.now().toIso8601String().split('T')[0];

      final int insertedId = await db.insert('billingcycles', {
        'user_id': userId,
        'name': cyclename.text.trim(),
        'date': currentDate,
        'status': isSwitched ? 'Active' : 'Inactive',
      });

      print("Inserted billing cycle ID: $insertedId");

      cyclename.clear();

      await loadCycles();

      if (mounted) {
        Navigator.pop(context);
      }

      Fluttertoast.showToast(msg: "Billing cycle added successfully");
    } catch (e) {
      print("Error inserting billing cycle: $e");

      Fluttertoast.showToast(msg: "Error adding billing cycle: $e");
    }
  }

  // UPDATE
  Future<void> handleupdate(int cycleId) async {
    try {
      final db = await DatabaseHelper.instance.database;

      final prefs = await SharedPreferences.getInstance();

      final int? userId = prefs.getInt('userId');

      if (userId == null) {
        Fluttertoast.showToast(msg: "User ID not found");
        return;
      }

      if (newCycleName.text.trim().isEmpty) {
        Fluttertoast.showToast(msg: "Enter new billing cycle name");
        return;
      }

      final result = await db.update(
        'billingcycles',
        {
          'name': newCycleName.text.trim(),
          'status': isSwitched ? 'Active' : 'Inactive',
        },
        where: 'id = ? AND user_id = ?',
        whereArgs: [cycleId, userId],
      );

      if (result > 0) {
        if (mounted) {
          Navigator.pop(context);
        }

        await loadCycles();

        Fluttertoast.showToast(msg: "Billing cycle updated successfully");
      } else {
        Fluttertoast.showToast(msg: "Billing cycle not found");
      }
    } catch (e) {
      print("Error updating billing cycle: $e");

      Fluttertoast.showToast(msg: "Error updating billing cycle: $e");
    }
  }

  // DELETE
  Future<void> handledelete(int cycleId) async {
    try {
      final db = await DatabaseHelper.instance.database;

      final prefs = await SharedPreferences.getInstance();

      final int? userId = prefs.getInt('userId');

      print("Clicked billing cycle ID: $cycleId");
      print("Current user ID: $userId");

      if (userId == null) {
        Fluttertoast.showToast(msg: "User ID not found");
        return;
      }

      final check = await db.query(
        'billingcycles',
        where: 'id = ? AND user_id = ?',
        whereArgs: [cycleId, userId],
      );

      print("Billing cycle before DELETE: $check");

      final result = await db.delete(
        'billingcycles',
        where: 'id = ? AND user_id = ?',
        whereArgs: [cycleId, userId],
      );

      print("Rows deleted: $result");

      if (result > 0) {
        await loadCycles();

        Fluttertoast.showToast(msg: "Billing cycle deleted successfully");
      } else {
        Fluttertoast.showToast(msg: "Billing cycle not found");
      }
    } catch (e) {
      print("DELETE ERROR: $e");

      Fluttertoast.showToast(msg: "Error deleting billing cycle: $e");
    }
  }

  // UPDATE DIALOG
  void updatefun(Map<String, dynamic> cycle) {
    oldCycleName.text = cycle['name'];

    newCycleName.clear();

    isSwitched = cycle['status'] == 'Active';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Updating Billing Cycle"),
        backgroundColor: Colors.white,
        content: StatefulBuilder(
          builder: (context, setDialogState) {
            return SizedBox(
              height: 220,
              child: Column(
                spacing: 12,
                children: [
                  TextField(
                    controller: oldCycleName,
                    readOnly: true,
                    decoration: const InputDecoration(
                      labelText: "Current Name",
                      border: OutlineInputBorder(),
                    ),
                  ),

                  TextField(
                    controller: newCycleName,
                    decoration: const InputDecoration(
                      labelText: "New Name",
                      hintText: "Enter new billing cycle name...",
                      border: OutlineInputBorder(),
                    ),
                  ),

                  Row(
                    children: [
                      Switch(
                        value: isSwitched,
                        activeThumbColor: Colors.blue,
                        onChanged: (value) {
                          setDialogState(() {
                            isSwitched = value;
                          });
                        },
                      ),
                      Text(isSwitched ? "Active" : "Inactive"),
                    ],
                  ),
                ],
              ),
            );
          },
        ),

        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            // style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
            child: const Text("Cancel", style: TextStyle(color: Colors.black)),
          ),

          ElevatedButton(
            onPressed: () {
              handleupdate(cycle['id']);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
            child: const Text("Update", style: TextStyle(color: Colors.black)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final filteredCycles = cycles.where((cycle) {
      final name = cycle['name'].toString().toLowerCase();

      return name.contains(widget.searchQuery.toLowerCase());
    }).toList();
    return Scaffold(
      body: filteredCycles.isEmpty
          ? const Center(
              child: Text(
                "No billing cycles found",
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: filteredCycles.length,
              itemBuilder: (context, index) {
                final cycle = filteredCycles[index];

                final bool isActive = cycle['status'] == 'Active';

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  width: double.infinity,
                  height: 150,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: const Border(
                      left: BorderSide(color: Colors.blue, width: 4),
                    ),
                    borderRadius: BorderRadius.circular(10),
                  ),

                  child: Card(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                cycle['name'],
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),

                              TextButton(
                                onPressed: () {},

                                style: TextButton.styleFrom(
                                  backgroundColor: isActive
                                      ? const Color.fromARGB(255, 125, 233, 129)
                                      : const Color.fromARGB(
                                          255,
                                          201,
                                          197,
                                          197,
                                        ),
                                ),

                                child: Text(
                                  cycle['status'],
                                  style: TextStyle(
                                    color: isActive
                                        ? const Color.fromARGB(255, 0, 0, 0)
                                        : const Color.fromARGB(255, 0, 0, 0),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        Padding(
                          padding: const EdgeInsets.all(8),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.date_range_rounded),
                                  const SizedBox(width: 5),
                                  Text("Created on ${cycle['date']}"),
                                ],
                              ),

                              Row(
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      updatefun(cycle);
                                    },
                                    icon: const Icon(Icons.edit),
                                  ),

                                  IconButton(
                                    onPressed: () {
                                      print(
                                        "Clicked billing cycle: ${cycle['id']}",
                                      );

                                      handledelete(cycle['id'] as int);
                                    },
                                    icon: const Icon(Icons.delete),
                                    color: Colors.red,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),

      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.white,

        onPressed: () {
          cyclename.clear();
          isSwitched = false;

          showDialog(
            context: context,
            barrierColor: Colors.black45,

            builder: (context) => AlertDialog(
              title: const Text("Adding Billing Cycle"),
              backgroundColor: Colors.white,
              content: StatefulBuilder(
                builder: (context, setDialogState) {
                  return SizedBox(
                    height: 150,
                    child: Column(
                      spacing: 12,
                      children: [
                        TextField(
                          controller: cyclename,
                          decoration: const InputDecoration(
                            labelText: "Name",
                            hintText: "Enter The Billing Cycle Name...",
                            border: OutlineInputBorder(),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.all(
                                Radius.circular(25),
                              ),
                            ),
                          ),
                        ),

                        Row(
                          children: [
                            Switch(
                              value: isSwitched,
                              activeThumbColor: Colors.blue,

                              onChanged: (value) {
                                setDialogState(() {
                                  isSwitched = value;
                                });
                              },
                            ),

                            Text(isSwitched ? "Active" : "Inactive"),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),

              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text(
                    "Cancel",
                    style: TextStyle(color: Colors.black),
                  ),
                ),

                ElevatedButton(
                  onPressed: handlesubmit,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                  child: const Text(
                    "Save",
                    style: TextStyle(color: Colors.black),
                  ),
                ),
              ],
            ),
          );
        },

        child: const Icon(Icons.add),
      ),
    );
  }
}
