import 'package:flutter/material.dart';
import 'package:pfi_baskets/app/database/database_helper.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:shared_preferences/shared_preferences.dart';

class basketcategories extends StatefulWidget {
  // const basketcategories({super.key});
  final String searchQuery;

  const basketcategories({super.key, this.searchQuery = ''});
  @override
  State<basketcategories> createState() => _basketcategoriesState();
}

class _basketcategoriesState extends State<basketcategories> {
  bool isSwitched = false;

  TextEditingController categoryname = TextEditingController();
  TextEditingController oldCategoryName = TextEditingController();
  TextEditingController newCategoryName = TextEditingController();

  List<Map<String, dynamic>> categories = [];
  List<Map<String, dynamic>> filteredcategories = [];
  @override
  void initState() {
    super.initState();
    loadCategories();
  }

  //Filter function
  void filterCategories(String query) {
    final search = query.trim().toLowerCase();

    setState(() {
      if (search.isEmpty) {
        filteredcategories = List<Map<String, dynamic>>.from(categories);
      } else {
        filteredcategories = categories.where((categories) {
          return categories['name'].toString().toLowerCase().contains(search);
        }).toList();
      }
    });
  }

  Future<int?> getCurrentUserId() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getInt('userId');
  }

  Future<void> loadCategories() async {
    try {
      final db = await DatabaseHelper.instance.database;

      final int? userId = await getCurrentUserId();

      if (userId == null) {
        Fluttertoast.showToast(msg: "User ID not found");
        return;
      }

      final result = await db.query(
        'basketscategories',
        where: 'user_id = ?',
        whereArgs: [userId],
        orderBy: 'id DESC',
      );

      setState(() {
        categories = List<Map<String, dynamic>>.from(result);
        filteredcategories = List<Map<String, dynamic>>.from(result);
      });
    } catch (e) {
      print("Error loading basket categories: $e");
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

      if (categoryname.text.trim().isEmpty) {
        Fluttertoast.showToast(msg: "Enter basket category name");
        return;
      }

      final String currentDate = DateTime.now().toIso8601String().split('T')[0];

      final int insertedId = await db.insert('basketscategories', {
        'user_id': userId,
        'name': categoryname.text.trim(),
        'date': currentDate,
        'status': isSwitched ? 'Active' : 'Inactive',
      });

      print("Inserted basket category ID: $insertedId");

      categoryname.clear();

      await loadCategories();

      if (mounted) {
        Navigator.pop(context);
      }

      Fluttertoast.showToast(msg: "Basket category added successfully");
    } catch (e) {
      print("Error inserting basket category: $e");

      Fluttertoast.showToast(msg: "Error adding basket category: $e");
    }
  }

  // UPDATE
  Future<void> handleupdate(int categoryId) async {
    try {
      final db = await DatabaseHelper.instance.database;

      final prefs = await SharedPreferences.getInstance();

      final int? userId = prefs.getInt('userId');

      if (userId == null) {
        Fluttertoast.showToast(msg: "User ID not found");
        return;
      }

      if (newCategoryName.text.trim().isEmpty) {
        Fluttertoast.showToast(msg: "Enter new basket category name");
        return;
      }

      final result = await db.update(
        'basketscategories',
        {
          'name': newCategoryName.text.trim(),
          'status': isSwitched ? 'Active' : 'Inactive',
        },
        where: 'id = ? AND user_id = ?',
        whereArgs: [categoryId, userId],
      );

      if (result > 0) {
        if (mounted) {
          Navigator.pop(context);
        }

        await loadCategories();

        Fluttertoast.showToast(msg: "Basket category updated successfully");
      } else {
        Fluttertoast.showToast(msg: "Basket category not found");
      }
    } catch (e) {
      print("Error updating basket category: $e");

      Fluttertoast.showToast(msg: "Error updating basket category: $e");
    }
  }

  // DELETE
  Future<void> handledelete(int categoryId) async {
    try {
      final db = await DatabaseHelper.instance.database;

      final prefs = await SharedPreferences.getInstance();

      final int? userId = prefs.getInt('userId');

      print("Clicked basket category ID: $categoryId");
      print("Current user ID: $userId");

      if (userId == null) {
        Fluttertoast.showToast(msg: "User ID not found");
        return;
      }

      final check = await db.query(
        'basketscategories',
        where: 'id = ? AND user_id = ?',
        whereArgs: [categoryId, userId],
      );

      print("Category before DELETE: $check");

      final result = await db.delete(
        'basketscategories',
        where: 'id = ? AND user_id = ?',
        whereArgs: [categoryId, userId],
      );

      print("Rows deleted: $result");

      if (result > 0) {
        await loadCategories();

        Fluttertoast.showToast(msg: "Basket category deleted successfully");
      } else {
        Fluttertoast.showToast(msg: "Basket category not found");
      }
    } catch (e) {
      print("DELETE ERROR: $e");

      Fluttertoast.showToast(msg: "Error deleting basket category: $e");
    }
  }

  // UPDATE DIALOG
  void updatefun(Map<String, dynamic> category) {
    oldCategoryName.text = category['name'];

    newCategoryName.clear();

    isSwitched = category['status'] == 'Active';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Updating Basket Category"),
        backgroundColor: Colors.white,
        content: StatefulBuilder(
          builder: (context, setDialogState) {
            return SizedBox(
              height: 220,
              child: Column(
                spacing: 12,
                children: [
                  TextField(
                    controller: oldCategoryName,
                    readOnly: true,
                    decoration: const InputDecoration(
                      labelText: "Current Name",
                      border: OutlineInputBorder(),
                    ),
                  ),

                  TextField(
                    controller: newCategoryName,
                    decoration: const InputDecoration(
                      labelText: "New Name",
                      hintText: "Enter new basket category name...",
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
            child: const Text("Cancel", style: TextStyle(color: Colors.black)),
          ),

          ElevatedButton(
            onPressed: () {
              handleupdate(category['id']);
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
    final filteredcategories = categories.where((category) {
      final name = category['name'].toString().toLowerCase();

      return name.contains(widget.searchQuery.toLowerCase());
    }).toList();
    return Scaffold(
      body: filteredcategories.isEmpty
          ? const Center(
              child: Text(
                "No basket categories found",
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: filteredcategories.length,
              itemBuilder: (context, index) {
                final category = filteredcategories[index];

                final bool isActive = category['status'] == 'Active';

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
                                category['name'],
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
                                  category['status'],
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
                                  Text("Created on ${category['date']}"),
                                ],
                              ),

                              Row(
                                children: [
                                  IconButton(
                                    onPressed: () {
                                      updatefun(category);
                                    },
                                    icon: const Icon(Icons.edit),
                                  ),

                                  IconButton(
                                    onPressed: () {
                                      handledelete(category['id'] as int);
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
          categoryname.clear();
          isSwitched = false;

          showDialog(
            context: context,
            barrierColor: Colors.black45,
            builder: (context) => AlertDialog(
              title: const Text("Adding Basket Category"),
              backgroundColor: Colors.white,
              content: StatefulBuilder(
                builder: (context, setDialogState) {
                  return SizedBox(
                    height: 150,
                    child: Column(
                      spacing: 12,
                      children: [
                        TextField(
                          controller: categoryname,
                          decoration: const InputDecoration(
                            labelText: "Name",
                            labelStyle: TextStyle(color: Colors.black),
                            hintText: "Enter The Basket Category Name...",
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
