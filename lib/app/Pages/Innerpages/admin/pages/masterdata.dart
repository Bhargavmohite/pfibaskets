import 'package:flutter/material.dart';

import 'package:pfi_baskets/app/Pages/Innerpages/admin/pages/masterpages/advisor_types.dart';
import 'package:pfi_baskets/app/Pages/Innerpages/admin/pages/masterpages/baskets_categories.dart';
import 'package:pfi_baskets/app/Pages/Innerpages/admin/pages/masterpages/baskets_types.dart';
import 'package:pfi_baskets/app/Pages/Innerpages/admin/pages/masterpages/billing_cycles.dart';
import 'package:pfi_baskets/app/Pages/Innerpages/admin/pages/masterpages/billing_triggers.dart';

class masterdata extends StatefulWidget {
  const masterdata({super.key});

  @override
  State<masterdata> createState() => _masterdataState();
}

class _masterdataState extends State<masterdata> {
  TextEditingController searchbar = TextEditingController();

  List<Widget> get _pages => [
    advisor_types(searchQuery: searchbar.text),
    basketstypes(searchQuery: searchbar.text),
    basketcategories(searchQuery: searchbar.text),
    billingcycles(searchQuery: searchbar.text),
    basketstriggers(searchQuery: searchbar.text),
  ];

  final List<String> _tabs = [
    "Advisor Types",
    "Baskets Types",
    "Baskets Categories",
    "Billing Cycles",
    "Billing Triggers",
  ];

  // final List<String> _alldata = [];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: _tabs.length,
      child: Scaffold(
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                pinned: true,
                expandedHeight: 180,

                title: const Text(
                  "Master Data",
                  style: TextStyle(color: Colors.black87),
                ),

                backgroundColor: const Color.fromARGB(255, 18, 211, 224),

                flexibleSpace: FlexibleSpaceBar(
                  background: Padding(
                    padding: const EdgeInsets.only(
                      top: 100,
                      left: 16,
                      right: 16,
                    ),
                    child: TextField(
                      controller: searchbar,
                      onChanged: (value) {
                        setState(() {});
                      },
                      decoration: InputDecoration(
                        hintText: "Search...",
                        prefixIcon: const Icon(Icons.search),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ),
                ),

                bottom: TabBar(
                  isScrollable: true,
                  indicatorSize: TabBarIndicatorSize.label,
                  labelColor: Colors.black,
                  indicatorColor: const Color.fromARGB(255, 0, 0, 0),
                  tabAlignment: TabAlignment.start,
                  tabs: _tabs.map((name) {
                    return Tab(text: name);
                  }).toList(),
                ),
              ),
            ];
          },

          body: TabBarView(children: _pages),
        ),
      ),
    );
  }
}
