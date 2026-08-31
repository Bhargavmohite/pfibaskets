import 'package:flutter/material.dart';
import 'package:pfi_baskets/app/database/database_helper.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

class advisor_types extends StatefulWidget {
  final String searchQuery;

  const advisor_types({super.key, this.searchQuery = ''});

  @override
  State<advisor_types> createState() => _advisor_typesState();
}

class _advisor_typesState extends State<advisor_types> {
  bool isSwitched = false;

  TextEditingController advisorname = TextEditingController();
  TextEditingController oldAdvisorName = TextEditingController();
  TextEditingController newAdvisorName = TextEditingController();

  List<Map<String, dynamic>> advisors = [];
  List<Map<String, dynamic>> filteredAdvisors = [];

  @override
  void initState() {
    super.initState();
    loadAdvisors();
  }

  //filter Function
  void filterAdvisors(String query) {
    final search = query.trim().toLowerCase();

    setState(() {
      if (search.isEmpty) {
        filteredAdvisors = List<Map<String, dynamic>>.from(advisors);
      } else {
        filteredAdvisors = advisors.where((advisor) {
          return advisor['name'].toString().toLowerCase().contains(search);
        }).toList();
      }
    });
  }

  // Get current user's ID from SharedPreferences -> users table
  Future<int?> getCurrentUserId() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getInt('userId');
  }

  // Load only logged-in user's advisors
  Future<void> loadAdvisors() async {
    try {
      final db = await DatabaseHelper.instance.database;

      final int? userId = await getCurrentUserId();

      if (userId == null) {
        Fluttertoast.showToast(msg: "User not found");
        return;
      }

      final result = await db.query(
        'advisors',
        where: 'user_id = ?',
        whereArgs: [userId],
        orderBy: 'id DESC',
      );

      setState(() {
        advisors = List<Map<String, dynamic>>.from(result);
        filteredAdvisors = List<Map<String, dynamic>>.from(result);
      });
    } catch (e) {
      print("Error loading advisors: $e");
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

      if (advisorname.text.trim().isEmpty) {
        Fluttertoast.showToast(msg: "Enter advisor name");
        return;
      }

      final String currentDate = DateTime.now().toIso8601String().split('T')[0];

      final int insertedId = await db.insert('advisors', {
        'user_id': userId,
        'name': advisorname.text.trim(),
        'date': currentDate,
        'status': isSwitched ? 'Active' : 'Inactive',
      });

      print("Inserted advisor ID: $insertedId");

      final check = await db.query('advisors');

      print("Advisors after INSERT:");
      print(check);

      advisorname.clear();

      await loadAdvisors();

      if (mounted) {
        Navigator.pop(context);
      }

      Fluttertoast.showToast(msg: "Advisor added successfully");
    } catch (e) {
      print("Error inserting advisor: $e");

      Fluttertoast.showToast(msg: "Error adding advisor: $e");
    }
  }

  // UPDATE
  Future<void> handleupdate(int advisorId) async {
    try {
      final db = await DatabaseHelper.instance.database;

      final prefs = await SharedPreferences.getInstance();

      final int? userId = prefs.getInt('userId');

      if (userId == null) {
        Fluttertoast.showToast(msg: "User ID not found");
        return;
      }

      if (newAdvisorName.text.trim().isEmpty) {
        Fluttertoast.showToast(msg: "Enter new advisor name");
        return;
      }

      final result = await db.update(
        'advisors',
        {
          'name': newAdvisorName.text.trim(),
          'status': isSwitched ? 'Active' : 'Inactive',
        },
        where: 'id = ? AND user_id = ?',
        whereArgs: [advisorId, userId],
      );

      if (result > 0) {
        if (mounted) {
          Navigator.pop(context);
        }

        await loadAdvisors();

        Fluttertoast.showToast(msg: "Advisor updated successfully");
      } else {
        Fluttertoast.showToast(msg: "Advisor not found");
      }
    } catch (e) {
      print("Error updating advisor: $e");

      Fluttertoast.showToast(msg: "Error updating advisor: $e");
    }
  }

  // DELETE
  Future<void> handledelete(int advisorId) async {
    try {
      final db = await DatabaseHelper.instance.database;

      final prefs = await SharedPreferences.getInstance();

      final int? userId = prefs.getInt('userId');

      print("Clicked advisor ID: $advisorId");
      print("Current user ID: $userId");

      if (userId == null) {
        Fluttertoast.showToast(msg: "User ID not found");
        return;
      }

      final check = await db.query(
        'advisors',
        where: 'id = ? AND user_id = ?',
        whereArgs: [advisorId, userId],
      );

      print("Advisor before DELETE: $check");

      final result = await db.delete(
        'advisors',
        where: 'id = ? AND user_id = ?',
        whereArgs: [advisorId, userId],
      );

      print("Rows deleted: $result");

      if (result > 0) {
        await loadAdvisors();

        Fluttertoast.showToast(msg: "Advisor deleted successfully");
      } else {
        Fluttertoast.showToast(msg: "Advisor not found");
      }
    } catch (e) {
      print("DELETE ERROR: $e");

      Fluttertoast.showToast(msg: "Error deleting advisor: $e");
    }
  }

  // UPDATE DIALOG
  void updatefun(Map<String, dynamic> advisor) {
    oldAdvisorName.text = advisor['name'];

    newAdvisorName.clear();

    isSwitched = advisor['status'] == 'Active';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Updating advisor"),
        backgroundColor: Colors.white,
        content: StatefulBuilder(
          builder: (context, setDialogState) {
            return SizedBox(
              height: 220,
              child: Column(
                spacing: 12,
                children: [
                  TextField(
                    controller: oldAdvisorName,
                    readOnly: true,
                    decoration: const InputDecoration(
                      labelText: "Current Name",
                      border: OutlineInputBorder(),
                    ),
                  ),

                  TextField(
                    controller: newAdvisorName,
                    decoration: const InputDecoration(
                      labelText: "New Name",
                      hintText: "Enter new advisor name...",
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
            style: ElevatedButton.styleFrom(backgroundColor: Colors.grey),
            child: const Text("Cancel", style: TextStyle(color: Colors.black)),
          ),
          ElevatedButton(
            onPressed: () {
              handleupdate(advisor['id']);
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
    final filteredAdvisors = advisors.where((advisor) {
      final name = advisor['name'].toString().toLowerCase();

      return name.contains(widget.searchQuery.toLowerCase());
    }).toList();
    return Scaffold(
      body: filteredAdvisors.isEmpty
          ? const Center(
              child: Text("No advisors found", style: TextStyle(fontSize: 18)),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: filteredAdvisors.length,
              itemBuilder: (context, index) {
                final advisor = filteredAdvisors[index];

                final bool isActive = advisor['status'] == 'Active';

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
                                advisor['name'],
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
                                  advisor['status'],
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
                                  Text("Created on ${advisor['date']}"),
                                ],
                              ),

                              Row(
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      updatefun(advisor);
                                    },
                                    icon: const Icon(Icons.edit),
                                  ),

                                  IconButton(
                                    onPressed: () {
                                      print(
                                        "Clicked advisor: ${advisor['id']}",
                                      );
                                      handledelete(advisor['id'] as int);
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
          advisorname.clear();
          isSwitched = false;

          showDialog(
            context: context,

            barrierColor: Colors.black45,
            builder: (context) => AlertDialog(
              title: const Text("Adding the Advisor"),

              content: StatefulBuilder(
                builder: (context, setDialogState) {
                  return SizedBox(
                    height: 150,
                    child: Column(
                      spacing: 12,
                      children: [
                        TextField(
                          controller: advisorname,
                          decoration: const InputDecoration(
                            labelText: "Name",
                            labelStyle: TextStyle(color: Colors.black),
                            hintText: "Enter The Advisor Name...",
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
                  // backgroundColor: Colors.blue,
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
