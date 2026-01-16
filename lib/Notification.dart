import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  int selectedIndex = 0;
  late Future<List<Map<String, dynamic>>> futureData;

  final List<String> tabs = ["All", "Rides", "Earnings", "System"];

  @override
  void initState() {
    super.initState();
    futureData = fetchApiData(selectedIndex); // initial load for first tab
  }

  /// 🔹 Replace these URLs with your real APIs

  final List<String> apiUrls = [
    "https://jsonplaceholder.typicode.com/posts", // All (100 items)
    "https://jsonplaceholder.typicode.com/comments", // Rides (500 items)
    "https://jsonplaceholder.typicode.com/albums", // Earnings (100 items)
    "https://jsonplaceholder.typicode.com/todos", // System (200 items)
  ];

  /// 🔹 Fetch data from API for a given tab
  Future<List<Map<String, dynamic>>> fetchApiData(int tabIndex) async {
    final url = apiUrls[tabIndex];
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      // Assume your API returns JSON list like [{ "title": "...", "subtitle": "...", "time": "..." }, ...]
      final List<dynamic> jsonData = json.decode(response.body);

      // Convert JSON to List<Map<String, dynamic>> and add dummy color/icon
      return jsonData.map<Map<String, dynamic>>((item) {
        return {
          "title": item["title"] ?? "No Title",
          "subtitle": item["subtitle"] ?? "",
          "time": item["time"] ?? "",
          "color": Colors.green, // you can customize based on type
          "icon": Icons.notifications,
        };
      }).toList();
    } else {
      throw Exception("Failed to load data from ${url}");
    }
  }

  void onTabSelected(int index) {
    setState(() {
      selectedIndex = index;
      futureData = fetchApiData(index); // trigger API call for selected tab
    });
  }

  @override
  Widget build(BuildContext context) {
    final double w = MediaQuery.of(context).size.width;
    final double h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      body: Column(
        children: [
          /// 🔹 CUSTOM APPBAR WITH TABS
          Container(
            width: double.infinity,
            padding: EdgeInsets.only(
              top: MediaQuery.of(context).padding.top + 14,
              left: 16,
              right: 16,
              bottom: 14,
            ),
            color: const Color(0xFF0A5C3B),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Icon(
                        Icons.arrow_back,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      "Notifications",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      height: 18,
                      width: 18,
                      alignment: Alignment.center,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      child: const Text(
                        "3",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const Spacer(),
                    GestureDetector(
                      onTap: () {},
                      child: const Icon(
                        Icons.settings,
                        color: Colors.white,
                        size: 22,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                const Text(
                  "Stay updated with your ride activity",
                  style: TextStyle(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 14),
                Row(
                  children: List.generate(tabs.length, (index) {
                    final bool isActive = selectedIndex == index;
                    return GestureDetector(
                      onTap: () => onTabSelected(index),
                      child: Container(
                        margin: const EdgeInsets.only(right: 10),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: isActive
                              ? Colors.white
                              : const Color(0xFF0E6A45),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: Text(
                          tabs[index],
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: isActive
                                ? const Color(0xFF0A5C3B)
                                : Colors.white,
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),

          /// 🔹 BODY - FutureBuilder for API data
          Expanded(
            child: FutureBuilder<List<Map<String, dynamic>>>(
              future: futureData,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text("Error: ${snapshot.error}"));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return Center(
                    child: Text(
                      "No notifications in ${tabs[selectedIndex]}",
                      style: TextStyle(fontSize: w * 0.04, color: Colors.grey),
                    ),
                  );
                }

                final data = snapshot.data!;
                return ListView.builder(
                  padding: EdgeInsets.all(w * 0.04),
                  itemCount: data.length,
                  itemBuilder: (context, index) {
                    final item = data[index];
                    return Card(
                      margin: EdgeInsets.symmetric(vertical: h * 0.01),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: item['color'],
                          child: Icon(
                            item['icon'],
                            color: Colors.white,
                            size: w * 0.06,
                          ),
                        ),
                        title: Text(
                          item['title'],
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: w * 0.04,
                          ),
                        ),
                        subtitle: Text(
                          item['subtitle'],
                          style: TextStyle(fontSize: w * 0.035),
                        ),
                        trailing: Text(
                          item['time'],
                          style: TextStyle(
                            fontSize: w * 0.03,
                            color: Colors.grey,
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
