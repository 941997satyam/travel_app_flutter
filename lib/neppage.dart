//
// import 'package:flutter/material.dart';
// import 'package:flutter_map/flutter_map.dart';
// import 'package:latlong2/latlong.dart';
//
// /// ================= HOME SCREEN =================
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
//           /// ================= TOP BAR =================
//           Container(
//             height: 56,
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             color: Colors.green.shade800,
//             child: SafeArea(
//               bottom: false,
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   const Text(
//                     "GSM Partner",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                   Row(
//                     children: [
//                       const Text(
//                         "Online",
//                         style: TextStyle(color: Colors.white),
//                       ),
//                       Switch(
//                         value: true,
//                         onChanged: (_) {},
//                         activeColor: Colors.white,
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//           /// ================= MAP PREVIEW (FIXED) =================
//           SizedBox(
//             height: height * 0.40,
//             child: Container(
//               color: Colors.grey.shade300,
//               child: const Center(
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     Icon(Icons.map, size: 70, color: Colors.grey),
//                     SizedBox(height: 8),
//                     Text(
//                       "MAP PREVIEW (TEST MODE)",
//                       style: TextStyle(
//                         fontSize: 15,
//                         fontWeight: FontWeight.bold,
//                         color: Colors.black54,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//
//           /// ================= RIDE LIST =================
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
//
// /// ================= MODEL =================
// class RideModel {
//   final String type;
//   final String price;
//   final String pickup;
//   final String drop;
//   final String distance;
//   final String time;
//   final double lat;
//   final double lng;
//
//   RideModel({
//     required this.type,
//     required this.price,
//     required this.pickup,
//     required this.drop,
//     required this.distance,
//     required this.time,
//     required this.lat,
//     required this.lng,
//   });
// }
//
// /// ================= DEMO DATA (50 USERS) =================
// List<RideModel> getDemoRides() {
//   return List.generate(50, (index) {
//     return RideModel(
//       type: index % 2 == 0 ? "Logistics" : "Movers & Packers",
//       price: "₹${400 + index * 20}",
//       pickup: "Pickup Area ${index + 1}",
//       drop: "Drop Area ${index + 1}",
//       distance: "${5 + index} km",
//       time: "${15 + index} min",
//       lat: 28.4595 + index * 0.001,
//       lng: 77.0266 + index * 0.001,
//     );
//   });
// }
//
// /// ================= RIDE CARD =================
// class RideCard extends StatelessWidget {
//   final RideModel ride;
//
//   const RideCard({super.key, required this.ride});
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: const EdgeInsets.only(bottom: 12),
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       child: Padding(
//         padding: const EdgeInsets.all(12),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             /// TOP
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Chip(
//                   backgroundColor: Colors.green.shade100,
//                   label: Text(
//                     ride.type,
//                     style: TextStyle(
//                       color: Colors.green.shade800,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//                 Text(
//                   ride.price,
//                   style: const TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 8),
//             Text("Pickup: ${ride.pickup}"),
//             Text("Drop: ${ride.drop}"),
//             const SizedBox(height: 6),
//
//             /// ICON ROW
//             Row(
//               children: [
//                 const Icon(Icons.location_on, size: 18, color: Colors.green),
//                 const SizedBox(width: 4),
//                 GestureDetector(
//                   onTap: () {
//                     /// 👉 IN-APP MAP OPEN
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) => MapScreen(lat: ride.lat, lng: ride.lng),
//                       ),
//                     );
//                   },
//                   child: Text(
//                     ride.distance,
//                     style: const TextStyle(
//                       color: Colors.blue,
//                       decoration: TextDecoration.underline,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 16),
//                 const Icon(Icons.watch_later, size: 18, color: Colors.grey),
//                 const SizedBox(width: 4),
//                 Text(ride.time),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// /// ================= IN-APP MAP SCREEN =================
// class MapScreen extends StatelessWidget {
//   final double lat;
//   final double lng;
//
//   const MapScreen({super.key, required this.lat, required this.lng});
//
//   @override
//   Widget build(BuildContext context) {
//     final point = LatLng(lat, lng);
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Ride Location"),
//         backgroundColor: Colors.green.shade800,
//       ),
//       body: FlutterMap(
//         options: MapOptions(initialCenter: point, initialZoom: 15),
//         children: [
//           TileLayer(
//             urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
//             userAgentPackageName: 'com.gsm.partner',
//           ),
//           MarkerLayer(
//             markers: [
//               Marker(
//                 point: point,
//                 width: 40,
//                 height: 40,
//                 child: const Icon(
//                   Icons.location_pin,
//                   size: 40,
//                   color: Colors.red,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
