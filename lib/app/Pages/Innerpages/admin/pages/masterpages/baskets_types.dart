import 'package:flutter/material.dart';
import 'package:pfi_baskets/app/database/database_helper.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

class basketstypes extends StatefulWidget {
  // const basketstypes({super.key});
  final String searchQuery;

  const basketstypes({super.key, this.searchQuery = ''});
  @override
  State<basketstypes> createState() => _basketstypesState();
}

class _basketstypesState extends State<basketstypes> {
  bool isSwitched = false;

  TextEditingController typename = TextEditingController();
  TextEditingController oldTypeName = TextEditingController();
  TextEditingController newTypeName = TextEditingController();

  List<Map<String, dynamic>> types = [];
  List<Map<String, dynamic>> filteredtypes = [];
  @override
  void initState() {
    super.initState();
    loadTypes();
  }

  //filter function
  void filterTypes(String query) {
    final search = query.trim().toLowerCase();

    setState(() {
      if (search.isEmpty) {
        filteredtypes = List<Map<String, dynamic>>.from(types);
      } else {
        filteredtypes = types.where((type) {
          return type['name'].toString().toLowerCase().contains(search);
        }).toList();
      }
    });
  }

  // Get current logged-in user's ID
  Future<int?> getCurrentUserId() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getInt('userId');
  }

  // Load only logged-in user's basket types

  Future<void> loadTypes() async {
    try {
      final db = await DatabaseHelper.instance.database;

      final int? userId = await getCurrentUserId();

      if (userId == null) {
        Fluttertoast.showToast(msg: "User ID not found");
        return;
      }

      final result = await db.query(
        'basketstypes',
        where: 'user_id = ?',
        whereArgs: [userId],
        orderBy: 'id DESC',
      );

      setState(() {
        types = List<Map<String, dynamic>>.from(result);
      });
    } catch (e) {
      print("Error loading basket types: $e");

      Fluttertoast.showToast(msg: "Error loading basket types");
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

      if (typename.text.trim().isEmpty) {
        Fluttertoast.showToast(msg: "Enter basket type name");
        return;
      }

      final String currentDate = DateTime.now().toIso8601String().split('T')[0];

      final int insertedId = await db.insert('basketstypes', {
        'user_id': userId,
        'name': typename.text.trim(),
        'date': currentDate,
        'status': isSwitched ? 'Active' : 'Inactive',
      });

      print("Inserted basket type ID: $insertedId");

      typename.clear();

      await loadTypes();

      if (mounted) {
        Navigator.pop(context);
      }

      Fluttertoast.showToast(msg: "Basket type added successfully");
    } catch (e) {
      print("Error inserting basket type: $e");

      Fluttertoast.showToast(msg: "Error adding basket type: $e");
    }
  }

  // UPDATE
  Future<void> handleupdate(int typeId) async {
    try {
      final db = await DatabaseHelper.instance.database;

      final prefs = await SharedPreferences.getInstance();

      final int? userId = prefs.getInt('userId');

      if (userId == null) {
        Fluttertoast.showToast(msg: "User ID not found");
        return;
      }

      if (newTypeName.text.trim().isEmpty) {
        Fluttertoast.showToast(msg: "Enter new basket type name");
        return;
      }

      final result = await db.update(
        'basketstypes',
        {
          'name': newTypeName.text.trim(),
          'status': isSwitched ? 'Active' : 'Inactive',
        },
        where: 'id = ? AND user_id = ?',
        whereArgs: [typeId, userId],
      );

      if (result > 0) {
        if (mounted) {
          Navigator.pop(context);
        }

        await loadTypes();

        Fluttertoast.showToast(msg: "Basket type updated successfully");
      } else {
        Fluttertoast.showToast(msg: "Basket type not found");
      }
    } catch (e) {
      print("Error updating basket type: $e");

      Fluttertoast.showToast(msg: "Error updating basket type: $e");
    }
  }

  // DELETE
  Future<void> handledelete(int typeId) async {
    try {
      final db = await DatabaseHelper.instance.database;

      final prefs = await SharedPreferences.getInstance();

      final int? userId = prefs.getInt('userId');

      print("Clicked basket type ID: $typeId");
      print("Current user ID: $userId");

      if (userId == null) {
        Fluttertoast.showToast(msg: "User ID not found");
        return;
      }

      final check = await db.query(
        'basketstypes',
        where: 'id = ? AND user_id = ?',
        whereArgs: [typeId, userId],
      );

      print("Basket type before DELETE: $check");

      final result = await db.delete(
        'basketstypes',
        where: 'id = ? AND user_id = ?',
        whereArgs: [typeId, userId],
      );

      print("Rows deleted: $result");

      if (result > 0) {
        await loadTypes();

        Fluttertoast.showToast(msg: "Basket type deleted successfully");
      } else {
        Fluttertoast.showToast(msg: "Basket type not found");
      }
    } catch (e) {
      print("DELETE ERROR: $e");

      Fluttertoast.showToast(msg: "Error deleting basket type: $e");
    }
  }

  // UPDATE DIALOG
  void updatefun(Map<String, dynamic> type) {
    oldTypeName.text = type['name'];

    newTypeName.clear();

    isSwitched = type['status'] == 'Active';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Updating Basket Type"),
        backgroundColor: Colors.white,
        content: StatefulBuilder(
          builder: (context, setDialogState) {
            return SizedBox(
              height: 220,
              child: Column(
                spacing: 12,
                children: [
                  TextField(
                    controller: oldTypeName,
                    readOnly: true,
                    decoration: const InputDecoration(
                      labelText: "Current Name",
                      border: OutlineInputBorder(),
                    ),
                  ),

                  TextField(
                    controller: newTypeName,
                    decoration: const InputDecoration(
                      labelText: "New Name",
                      hintText: "Enter new basket type name...",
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
              handleupdate(type['id']);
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
    final filteredtypes = types.where((type) {
      final name = type['name'].toString().toLowerCase();

      return name.contains(widget.searchQuery.toLowerCase());
    }).toList();

    return Scaffold(
      body: filteredtypes.isEmpty
          ? const Center(
              child: Text(
                "No basket types found",
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: filteredtypes.length,
              itemBuilder: (context, index) {
                final type = filteredtypes[index];

                final bool isActive = type['status'] == 'Active';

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
                                type['name'],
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
                                  type['status'],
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
                                  Text("Created on ${type['date']}"),
                                ],
                              ),

                              Row(
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      updatefun(type);
                                    },
                                    icon: const Icon(Icons.edit),
                                  ),

                                  IconButton(
                                    onPressed: () {
                                      print(
                                        "Clicked basket type: ${type['id']}",
                                      );

                                      handledelete(type['id'] as int);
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
          typename.clear();
          isSwitched = false;

          showDialog(
            context: context,
            barrierColor: Colors.black45,

            builder: (context) => AlertDialog(
              title: const Text("Adding Basket Type"),
              backgroundColor: Colors.white,
              content: StatefulBuilder(
                builder: (context, setDialogState) {
                  return SizedBox(
                    height: 150,
                    child: Column(
                      spacing: 12,
                      children: [
                        TextField(
                          controller: typename,
                          decoration: const InputDecoration(
                            labelText: "Name",
                            hintText: "Enter The Basket Type Name...",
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
