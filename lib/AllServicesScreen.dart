import 'package:flutter/material.dart';

class AllServicesScreen extends StatelessWidget {
  const AllServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    final services = [
      {"title": "Parcel", "icon": Icons.inventory_2_outlined},
      {"title": "Auto", "icon": Icons.electric_rickshaw_outlined},
      {"title": "Cab Economy", "icon": Icons.directions_car_outlined},
      {"title": "Bike", "icon": Icons.two_wheeler_outlined},
      {"title": "Bike Lite", "icon": Icons.motorcycle_outlined},
      {"title": "Cab Premium", "icon": Icons.local_taxi_outlined},
      {"title": "Cab Daily", "icon": Icons.car_rental_outlined},
      {"title": "Travel", "icon": Icons.beach_access_outlined},
    ];

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF0A5C3B),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "All Services",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        // actions: [
        //   IconButton(
        //     onPressed: () {
        //       // Navigator.pushReplacement(
        //       //   context,
        //       //   MaterialPageRoute(builder: (_) => EditBankDetailsScreen()),
        //       // );
        //     },
        //     icon: const Icon(Icons.edit, color: Colors.white),
        //   ),
        // ],
      ),
      backgroundColor: Colors.white,
      // appBar: AppBar(
      //   elevation: 0,
      //   backgroundColor: Colors.white,
      //   title: const Text(
      //     "All Services",
      //     style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
      //   ),
      //   iconTheme: const IconThemeData(color: Colors.black),
      // ),
      body: Padding(
        padding: EdgeInsets.all(w * 0.04),
        child: GridView.builder(
          itemCount: services.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            mainAxisSpacing: 18,
            crossAxisSpacing: 18,
            childAspectRatio: 0.9,
          ),
          itemBuilder: (context, index) {
            final item = services[index];
            return Column(
              children: [
                Container(
                  height: w * 0.22,
                  width: w * 0.22,
                  decoration: BoxDecoration(
                    color: const Color(0xFFF7F7F7),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(
                    item["icon"] as IconData,
                    size: w * 0.1,
                    color: const Color(0xFF0A5C3B),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  item["title"] as String,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
