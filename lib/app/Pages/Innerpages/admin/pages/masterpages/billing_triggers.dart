import 'package:flutter/material.dart';
import 'package:pfi_baskets/app/database/database_helper.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

class basketstriggers extends StatefulWidget {
  // const basketstriggers({super.key});
  final String searchQuery;

  const basketstriggers({super.key, this.searchQuery = ''});

  @override
  State<basketstriggers> createState() => _basketstriggersState();
}

class _basketstriggersState extends State<basketstriggers> {
  bool isSwitched = false;

  TextEditingController basketstriggername = TextEditingController();
  TextEditingController oldBasketsTriggerName = TextEditingController();
  TextEditingController newBasketsTriggerName = TextEditingController();

  List<Map<String, dynamic>> basketstriggers = [];
  List<Map<String, dynamic>> filteredBasketsTriggers = [];
  @override
  void initState() {
    super.initState();
    loadBasketsTriggers();
  }

  //filter function
  void filterBasketsTriggers(String query) {
    final search = query.trim().toLowerCase();

    setState(() {
      filteredBasketsTriggers = basketstriggers.where((trigger) {
        final name = trigger['name'].toString().toLowerCase();

        return name.contains(search);
      }).toList();
    });
  }

  // Get current user's ID from SharedPreferences
  Future<int?> getCurrentUserId() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getInt('userId');
  }

  // Load only logged-in user's billing triggers
  Future<void> loadBasketsTriggers() async {
    try {
      final db = await DatabaseHelper.instance.database;

      final int? userId = await getCurrentUserId();

      if (userId == null) {
        Fluttertoast.showToast(msg: "User not found");
        return;
      }

      final result = await db.query(
        'billingtriggers',
        where: 'user_id = ?',
        whereArgs: [userId],
        orderBy: 'id DESC',
      );

      setState(() {
        basketstriggers = List<Map<String, dynamic>>.from(result);
      });
    } catch (e) {
      print("Error loading billing triggers: $e");
      Fluttertoast.showToast(msg: "Error loading billing triggers");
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

      if (basketstriggername.text.trim().isEmpty) {
        Fluttertoast.showToast(msg: "Enter billing trigger name");
        return;
      }

      final String currentDate = DateTime.now().toIso8601String().split('T')[0];

      final int insertedId = await db.insert('billingtriggers', {
        'user_id': userId,
        'name': basketstriggername.text.trim(),
        'date': currentDate,
        'status': isSwitched ? 'Active' : 'Inactive',
      });

      print("Inserted billing trigger ID: $insertedId");

      final check = await db.query('billingtriggers');

      print("Billing triggers after INSERT:");
      print(check);

      basketstriggername.clear();

      await loadBasketsTriggers();

      if (mounted) {
        Navigator.pop(context);
      }

      Fluttertoast.showToast(msg: "Billing trigger added successfully");
    } catch (e) {
      print("Error inserting billing trigger: $e");

      Fluttertoast.showToast(msg: "Error adding billing trigger: $e");
    }
  }

  // UPDATE
  Future<void> handleupdate(int triggerId) async {
    try {
      final db = await DatabaseHelper.instance.database;

      final prefs = await SharedPreferences.getInstance();

      final int? userId = prefs.getInt('userId');

      if (userId == null) {
        Fluttertoast.showToast(msg: "User ID not found");
        return;
      }

      if (newBasketsTriggerName.text.trim().isEmpty) {
        Fluttertoast.showToast(msg: "Enter new billing trigger name");
        return;
      }

      final result = await db.update(
        'billingtriggers',
        {
          'name': newBasketsTriggerName.text.trim(),
          'status': isSwitched ? 'Active' : 'Inactive',
        },
        where: 'id = ? AND user_id = ?',
        whereArgs: [triggerId, userId],
      );

      if (result > 0) {
        if (mounted) {
          Navigator.pop(context);
        }

        await loadBasketsTriggers();

        Fluttertoast.showToast(msg: "Billing trigger updated successfully");
      } else {
        Fluttertoast.showToast(msg: "Billing trigger not found");
      }
    } catch (e) {
      print("Error updating billing trigger: $e");

      Fluttertoast.showToast(msg: "Error updating billing trigger: $e");
    }
  }

  // DELETE
  Future<void> handledelete(int triggerId) async {
    try {
      final db = await DatabaseHelper.instance.database;

      final prefs = await SharedPreferences.getInstance();

      final int? userId = prefs.getInt('userId');

      print("Clicked billing trigger ID: $triggerId");
      print("Current user ID: $userId");

      if (userId == null) {
        Fluttertoast.showToast(msg: "User ID not found");
        return;
      }

      final check = await db.query(
        'billingtriggers',
        where: 'id = ? AND user_id = ?',
        whereArgs: [triggerId, userId],
      );

      print("Billing trigger before DELETE: $check");

      final result = await db.delete(
        'billingtriggers',
        where: 'id = ? AND user_id = ?',
        whereArgs: [triggerId, userId],
      );

      print("Rows deleted: $result");

      if (result > 0) {
        await loadBasketsTriggers();

        Fluttertoast.showToast(msg: "Billing trigger deleted successfully");
      } else {
        Fluttertoast.showToast(msg: "Billing trigger not found");
      }
    } catch (e) {
      print("DELETE ERROR: $e");

      Fluttertoast.showToast(msg: "Error deleting billing trigger: $e");
    }
  }

  // UPDATE DIALOG
  void updatefun(Map<String, dynamic> trigger) {
    oldBasketsTriggerName.text = trigger['name'];

    newBasketsTriggerName.clear();

    isSwitched = trigger['status'] == 'Active';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Updating billing trigger"),
        backgroundColor: Colors.white,
        content: StatefulBuilder(
          builder: (context, setDialogState) {
            return SizedBox(
              height: 220,
              child: Column(
                spacing: 12,
                children: [
                  TextField(
                    controller: oldBasketsTriggerName,
                    readOnly: true,
                    decoration: const InputDecoration(
                      labelText: "Current Name",
                      border: OutlineInputBorder(),
                    ),
                  ),

                  TextField(
                    controller: newBasketsTriggerName,
                    decoration: const InputDecoration(
                      labelText: "New Name",
                      hintText: "Enter new billing trigger name...",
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
              handleupdate(trigger['id']);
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
    final filteredBasketsTriggers = basketstriggers.where((trigger) {
      final name = trigger['name'].toString().toLowerCase();

      return name.contains(widget.searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      body: filteredBasketsTriggers.isEmpty
          ? const Center(
              child: Text(
                "No billing triggers found",
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: filteredBasketsTriggers.length,
              itemBuilder: (context, index) {
                final trigger = filteredBasketsTriggers[index];

                final bool isActive = trigger['status'] == 'Active';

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
                                trigger['name'],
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
                                  trigger['status'],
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
                                  Text("Created on ${trigger['date']}"),
                                ],
                              ),

                              Row(
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      updatefun(trigger);
                                    },
                                    icon: const Icon(Icons.edit),
                                  ),

                                  IconButton(
                                    onPressed: () {
                                      print(
                                        "Clicked billing trigger: ${trigger['id']}",
                                      );

                                      handledelete(trigger['id'] as int);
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
          basketstriggername.clear();
          isSwitched = false;

          showDialog(
            context: context,
            barrierColor: Colors.black45,
            builder: (context) => AlertDialog(
              title: const Text("Adding the Billing Trigger"),
              backgroundColor: Colors.white,
              content: StatefulBuilder(
                builder: (context, setDialogState) {
                  return SizedBox(
                    height: 150,
                    child: Column(
                      spacing: 12,
                      children: [
                        TextField(
                          controller: basketstriggername,
                          decoration: const InputDecoration(
                            labelText: "Name",
                            hintText: "Enter The Billing Trigger Name...",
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
