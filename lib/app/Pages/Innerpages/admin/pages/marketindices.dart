import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class marketindices extends StatefulWidget {
  const marketindices({super.key});

  @override
  State<marketindices> createState() => _marketindicesState();
}

class _marketindicesState extends State<marketindices> {
  final TextEditingController searchController = TextEditingController();

  Future<void> fetchIndices() async {
    try {
      final response = await http.get(
        Uri.parse('https://www.nseindia.com/api/allIndices'),
      );

      print('Status Code: ${response.statusCode}');
      print('Response: ${response.body}');

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        print('Data type: ${data.runtimeType}');
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  final List<Map<String, String>> data = const [
    {
      'index': 'INDIA VIX',
      'exchange': 'NSE',
      'lastPrice': '11.52',
      'prevClose': '11.39',
      'change': '+1.14%',
      'updated': '57 minutes ago',
      'status': 'Active',
    },
    {
      'index': 'NIFTY 10 YR BENCHMARK G-SEC',
      'exchange': 'NSE',
      'lastPrice': '2,680.16',
      'prevClose': '2,678.79',
      'change': '+0.05%',
      'updated': '57 minutes ago',
      'status': 'Active',
    },
    {
      'index': 'NIFTY 100',
      'exchange': 'NSE',
      'lastPrice': '25,212.45',
      'prevClose': '25,333.65',
      'change': '-0.48%',
      'updated': '57 minutes ago',
      'status': 'Active',
    },
    {
      'index': 'NIFTY 200',
      'exchange': 'NSE',
      'lastPrice': '14,060.30',
      'prevClose': '14,066.65',
      'change': '-0.43%',
      'updated': '57 minutes ago',
      'status': 'Active',
    },
    {
      'index': 'NIFTY 50',
      'exchange': 'NSE',
      'lastPrice': '24,054.40',
      'prevClose': '24,145.90',
      'change': '-0.45%',
      'updated': '57 minutes ago',
      'status': 'Active',
    },
    {
      'index': 'NIFTY 500',
      'exchange': 'NSE',
      'lastPrice': '23,368.40',
      'prevClose': '23,472.40',
      'change': '-0.44%',
      'updated': '57 minutes ago',
      'status': 'Active',
    },
    {
      'index': 'NIFTY ALPHA 50',
      'exchange': 'NSE',
      'lastPrice': '55,827.15',
      'prevClose': '56,454.35',
      'change': '-1.11%',
      'updated': '57 minutes ago',
      'status': 'Active',
    },
    {
      'index': 'NIFTY ALPHA LOW-VOLATILITY 3023',
      'exchange': 'NSE',
      'lastPrice': '27,136.15',
      'prevClose': '27,220.85',
      'change': '-0.31%',
      'updated': '57 minutes ago',
      'status': 'Active',
    },
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FA),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF17234B),
        foregroundColor: Colors.white,
        title: const Text(
          'Market Indices',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
        ),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              //search bar and Refresh
              Row(
                children: [
                  // Search
                  Expanded(
                    child: Container(
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFFE1E5EA)),
                      ),
                      child: TextField(
                        controller: searchController,
                        style: const TextStyle(fontSize: 12),
                        decoration: InputDecoration(
                          hintText: 'Search index name',
                          hintStyle: TextStyle(
                            color: Colors.grey.shade500,
                            fontSize: 12,
                          ),
                          prefixIcon: Icon(
                            Icons.search,
                            size: 19,
                            color: Colors.grey.shade500,
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 13,
                            horizontal: 10,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 12),

                  // Refresh button
                  SizedBox(
                    height: 44,
                    child: ElevatedButton.icon(
                      onPressed: () {
                        // API refresh will come here
                      },
                      icon: const Icon(Icons.refresh, size: 17),
                      label: const Text(
                        'Refresh',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1EA7D7),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              //table Container
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: const Color(0xFFE0E4E8)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.03),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: SingleChildScrollView(
                        child: DataTable(
                          headingRowHeight: 42,
                          dataRowMinHeight: 42,
                          dataRowMaxHeight: 42,

                          columnSpacing: 30,

                          horizontalMargin: 18,

                          headingRowColor: WidgetStateProperty.all(
                            const Color(0xFF17234B),
                          ),

                          columns: const [
                            DataColumn(
                              label: SizedBox(
                                width: 250,
                                child: Text(
                                  'INDEX',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.4,
                                  ),
                                ),
                              ),
                            ),

                            DataColumn(
                              label: SizedBox(
                                width: 80,
                                child: Text(
                                  'EXCHANGE',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.4,
                                  ),
                                ),
                              ),
                            ),

                            DataColumn(
                              label: SizedBox(
                                width: 100,
                                child: Text(
                                  'LAST PRICE',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.4,
                                  ),
                                ),
                              ),
                            ),

                            DataColumn(
                              label: SizedBox(
                                width: 100,
                                child: Text(
                                  'PREV CLOSE',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.4,
                                  ),
                                ),
                              ),
                            ),

                            DataColumn(
                              label: SizedBox(
                                width: 90,
                                child: Text(
                                  'CHANGE %',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.4,
                                  ),
                                ),
                              ),
                            ),

                            DataColumn(
                              label: SizedBox(
                                width: 120,
                                child: Text(
                                  'LAST UPDATED',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.4,
                                  ),
                                ),
                              ),
                            ),

                            DataColumn(
                              label: SizedBox(
                                width: 80,
                                child: Text(
                                  'STATUS',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.4,
                                  ),
                                ),
                              ),
                            ),
                          ],

                          rows: data.map((item) {
                            final bool positive = item['change']!.startsWith(
                              '+',
                            );

                            return DataRow(
                              cells: [
                                // INDEX
                                DataCell(
                                  SizedBox(
                                    width: 250,
                                    child: Text(
                                      item['index']!,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: const TextStyle(
                                        fontSize: 11,
                                        color: Color(0xFF30343B),
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                ),

                                // EXCHANGE
                                DataCell(
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFEAF3FF),
                                      borderRadius: BorderRadius.circular(4),
                                    ),
                                    child: Text(
                                      item['exchange']!,
                                      style: const TextStyle(
                                        color: Color(0xFF3478C9),
                                        fontSize: 9,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),

                                // LAST PRICE
                                DataCell(
                                  Text(
                                    item['lastPrice']!,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Color(0xFF4B5057),
                                    ),
                                  ),
                                ),

                                // PREV CLOSE
                                DataCell(
                                  Text(
                                    item['prevClose']!,
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Color(0xFF4B5057),
                                    ),
                                  ),
                                ),

                                // CHANGE
                                DataCell(
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        positive
                                            ? Icons.arrow_drop_up
                                            : Icons.arrow_drop_down,
                                        size: 18,
                                        color: positive
                                            ? const Color(0xFF159447)
                                            : const Color(0xFFD94343),
                                      ),

                                      Text(
                                        item['change']!,
                                        style: TextStyle(
                                          color: positive
                                              ? const Color(0xFF159447)
                                              : const Color(0xFFD94343),
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // LAST UPDATED
                                DataCell(
                                  Text(
                                    item['updated']!,
                                    style: TextStyle(
                                      color: Colors.grey.shade600,
                                      fontSize: 10,
                                    ),
                                  ),
                                ),

                                // STATUS
                                DataCell(
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Container(
                                        width: 7,
                                        height: 7,
                                        decoration: const BoxDecoration(
                                          color: Color(0xFF18A558),
                                          shape: BoxShape.circle,
                                        ),
                                      ),

                                      const SizedBox(width: 7),

                                      Text(
                                        item['status']!,
                                        style: const TextStyle(
                                          color: Color(0xFF555A61),
                                          fontSize: 10,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          }).toList(),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
