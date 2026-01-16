// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';
// import 'package:travel_app/ride_model.dart';
// import 'package:travel_app/ride_service.dart';
//
// class PartnerHomeScreen extends StatelessWidget {
//   const PartnerHomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: LayoutBuilder(
//           builder: (context, constraints) {
//             final w = constraints.maxWidth;
//             final h = constraints.maxHeight;
//
//             return SingleChildScrollView(
//               child: Column(
//                 children: [
//                   /// HEADER
//                   Container(
//                     padding: EdgeInsets.all(w * 0.05),
//                     color: const Color(0xFF0A5C3B),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Row(
//                           children: [
//                             Text(
//                               "GSM Partner",
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: w * 0.055,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             const Spacer(),
//                             const Text(
//                               "Online",
//                               style: TextStyle(color: Colors.white),
//                             ),
//                             Switch(
//                               value: true,
//                               onChanged: (_) {},
//                               activeColor: Colors.greenAccent,
//                             ),
//                             const Icon(
//                               Icons.notifications,
//                               color: Colors.white,
//                             ),
//                           ],
//                         ),
//                         SizedBox(height: h * 0.02),
//                         _offerBanner(w),
//                       ],
//                     ),
//                   ),
//
//                   /// REAL MAP
//                   SizedBox(
//                     height: h * 0.35,
//                     child: GoogleMap(
//                       initialCameraPosition: const CameraPosition(
//                         target: LatLng(12.9716, 77.5946),
//                         zoom: 13,
//                       ),
//                       myLocationEnabled: true,
//                       // markers: const {
//                       //   Marker(
//                       //     markerId: MarkerId("pickup"),
//                       //     position: LatLng(12.9716, 77.5946),
//                       //   ),
//                       //   Marker(
//                       //     markerId: MarkerId("drop"),
//                       //     position: LatLng(12.9352, 77.6245),
//                       //   ),
//                       // },
//                       markers: {
//                         Marker(
//                           markerId: const MarkerId("pickup"),
//                           position: const LatLng(12.9716, 77.5946),
//                         ),
//                         Marker(
//                           markerId: const MarkerId("drop"),
//                           position: const LatLng(12.9352, 77.6245),
//                         ),
//                       },
//                     ),
//                   ),
//
//                   SizedBox(height: h * 0.02),
//
//                   Padding(
//                     padding: EdgeInsets.symmetric(horizontal: w * 0.05),
//                     child: Row(
//                       children: [
//                         Text(
//                           "Available Rides Nearby",
//                           style: TextStyle(
//                             fontSize: w * 0.05,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//
//                   /// API DATA
//                   FutureBuilder<List<RideModel>>(
//                     future: RideService.fetchNearbyRides(),
//                     builder: (context, snapshot) {
//                       if (snapshot.connectionState == ConnectionState.waiting) {
//                         return const Padding(
//                           padding: EdgeInsets.all(20),
//                           child: CircularProgressIndicator(),
//                         );
//                       }
//
//                       if (snapshot.hasError) {
//                         return Text("Error: ${snapshot.error}");
//                       }
//
//                       if (!snapshot.hasData || snapshot.data!.isEmpty) {
//                         return const Text("No rides available");
//                       }
//
//                       return Column(
//                         children: snapshot.data!
//                             .map((ride) => _rideCard(w, ride))
//                             .toList(),
//                       );
//                     },
//                   ),
//
//                   SizedBox(height: h * 0.04),
//                 ],
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
//
//   /// OFFER BANNER
//   Widget _offerBanner(double w) {
//     return Container(
//       width: double.infinity,
//       padding: EdgeInsets.all(w * 0.05),
//       decoration: BoxDecoration(
//         color: const Color(0xFF0F6D47),
//         borderRadius: BorderRadius.circular(16),
//       ),
//       child: Column(
//         children: [
//           const Icon(Icons.celebration, color: Colors.white),
//           Text(
//             "Get 50% OFF",
//             style: TextStyle(
//               color: Colors.white,
//               fontSize: w * 0.055,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//           const Text(
//             "on your first booking!",
//             style: TextStyle(color: Colors.white70),
//           ),
//         ],
//       ),
//     );
//   }
//
//   /// RIDE CARD
//   Widget _rideCard(double w, RideModel ride) {
//     return Container(
//       margin: EdgeInsets.all(w * 0.04),
//       padding: EdgeInsets.all(w * 0.04),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(16),
//         boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 6)],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Row(
//             children: [
//               const Text("Logistics", style: TextStyle(color: Colors.green)),
//               const Spacer(),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 children: [
//                   Text(
//                     ride.price,
//                     style: TextStyle(
//                       fontSize: w * 0.05,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.green,
//                     ),
//                   ),
//                   Text(
//                     ride.distance,
//                     style: const TextStyle(color: Colors.grey),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//           const Divider(),
//           _locationRow("Pickup", ride.pickup, Colors.green),
//           if (ride.stop != null) _locationRow("Stop", ride.stop!, Colors.blue),
//           _locationRow("Drop", ride.drop, Colors.red),
//         ],
//       ),
//     );
//   }
//
//   Widget _locationRow(String label, String text, Color color) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         children: [
//           CircleAvatar(radius: 5, backgroundColor: color),
//           const SizedBox(width: 8),
//           Text("$label  ", style: const TextStyle(color: Colors.grey)),
//           Expanded(child: Text(text)),
//         ],
//       ),
//     );
//   }
// }
