// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
//
// import '../data/demo_ride.dart';
// import '../widgets/ride_card.dart';
//
// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final height = MediaQuery.of(context).size.height;
//     final rides = getDemoRides();
//
//     return Scaffold(
//       body: Column(
//         children: [
//           /// TOP BAR
//           SizedBox(height: 5),
//
//           Container(
//             height: 90,
//             decoration: const BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [Color(0xFF0A5C3B), Color(0xFF0E6B46)],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//               borderRadius: BorderRadius.only(
//                 bottomLeft: Radius.circular(16),
//                 bottomRight: Radius.circular(16),
//               ),
//             ),
//             child: SafeArea(
//               bottom: false,
//               child: Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 16),
//                 child: Row(
//                   children: [
//                     /// TITLE
//                     const Text(
//                       "GSM Partner",
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 18,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//
//                     const Spacer(),
//
//                     /// ONLINE TEXT
//                     const Text("Online", style: TextStyle(color: Colors.white)),
//                     const SizedBox(width: 6),
//
//                     /// SWITCH
//                     SizedBox(
//                       height: 20,
//                       child: FittedBox(
//                         fit: BoxFit.contain,
//                         child: Switch(
//                           value: true,
//                           onChanged: (_) {},
//                           activeColor: Colors.white,
//                           activeTrackColor: Colors.greenAccent,
//                         ),
//                       ),
//                     ),
//
//                     const SizedBox(width: 8),
//
//                     /// NOTIFICATION WITH DOT
//                     Stack(
//                       children: [
//                         const Icon(
//                           Icons.notifications_none,
//                           color: Colors.white,
//                           size: 26,
//                         ),
//                         Positioned(
//                           right: 2,
//                           top: 2,
//                           child: Container(
//                             width: 8,
//                             height: 8,
//                             decoration: const BoxDecoration(
//                               color: Colors.red,
//                               shape: BoxShape.circle,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//
//           /// MAP PREVIEW (REAL MAP)
//           SizedBox(
//             height: height * 0.40,
//             child: FlutterMap(
//               options: MapOptions(
//                 initialCenter: LatLng(28.4595, 77.0266),
//                 initialZoom: 13,
//               ),
//               children: [
//                 TileLayer(
//                   urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
//                   userAgentPackageName: 'com.gsm.partner',
//                 ),
//                 MarkerLayer(
//                   markers: rides.take(10).map((ride) {
//                     return Marker(
//                       point: LatLng(ride.lat, ride.lng),
//                       width: 40,
//                       height: 40,
//                       child: const Icon(
//                         Icons.location_pin,
//                         color: Colors.red,
//                         size: 36,
//                       ),
//                     );
//                   }).toList(),
//                 ),
//               ],
//             ),
//           ),
//
//           /// RIDE LIST
//           Expanded(
//             child: ListView.builder(
//               padding: const EdgeInsets.all(12),
//               itemCount: rides.length,
//               itemBuilder: (context, index) {
//                 return RideCard(ride: rides[index]);
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:http/http.dart' as http;
import 'package:latlong2/latlong.dart';

import '../data/demo_ride.dart';
import '../widgets/ride_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool hasNotification = false;
  List notifications = [];

  @override
  void initState() {
    super.initState();
    _loadNotifications();
  }

  /// 🔔 DEMO API CALL
  Future<void> _loadNotifications() async {
    try {
      final response = await http.get(
        Uri.parse("https://jsonplaceholder.typicode.com/posts?_limit=5"),
      );

      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        setState(() {
          notifications = data;
          hasNotification = data.isNotEmpty;
        });
      }
    } catch (e) {
      // demo ignore
    }
  }

  /// 📦 SHOW API DATA (PROOF)
  void _showNotifications() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: notifications.length,
          itemBuilder: (context, index) {
            return ListTile(
              leading: const Icon(Icons.notifications),
              title: Text(notifications[index]['title']),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final rides = getDemoRides();

    return Scaffold(
      body: Column(
        children: [
          const SizedBox(height: 5),

          /// 🔝 TOP BAR (UNCHANGED)
          Container(
            height: 90,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFF0A5C3B), Color(0xFF0E6B46)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
            ),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Row(
                  children: [
                    const Text(
                      "GSM Partner",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const Spacer(),

                    const Text("Online", style: TextStyle(color: Colors.white)),
                    const SizedBox(width: 6),

                    SizedBox(
                      height: 20,
                      child: FittedBox(
                        child: Switch(
                          value: true,
                          onChanged: (_) {},
                          activeColor: Colors.white,
                          activeTrackColor: Colors.greenAccent,
                        ),
                      ),
                    ),

                    const SizedBox(width: 8),

                    /// 🔔 NOTIFICATION ICON (API CONNECTED)
                    GestureDetector(
                      onTap: _showNotifications,
                      child: Stack(
                        children: [
                          const Icon(
                            Icons.notifications_none,
                            color: Colors.white,
                            size: 26,
                          ),
                          if (hasNotification)
                            Positioned(
                              right: 2,
                              top: 2,
                              child: Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          /// 🗺 MAP (UNCHANGED)
          SizedBox(
            height: height * 0.40,
            child: FlutterMap(
              options: MapOptions(
                initialCenter: LatLng(28.4595, 77.0266),
                initialZoom: 13,
              ),
              children: [
                TileLayer(
                  urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
                  userAgentPackageName: 'com.gsm.partner',
                ),
                MarkerLayer(
                  markers: rides.take(10).map((ride) {
                    return Marker(
                      point: LatLng(ride.lat, ride.lng),
                      width: 40,
                      height: 40,
                      child: const Icon(
                        Icons.location_pin,
                        color: Colors.red,
                        size: 36,
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),

          /// 🚗 RIDE LIST (UNCHANGED)
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: rides.length,
              itemBuilder: (context, index) {
                return RideCard(ride: rides[index]);
              },
            ),
          ),
        ],
      ),
    );
  }
}
