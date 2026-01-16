//
// import 'package:flutter/material.dart';
//
// class PartnerTabsPage extends StatelessWidget {
//   const PartnerTabsPage({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final h = MediaQuery.of(context).size.height;
//     final w = MediaQuery.of(context).size.width;
//
//     return DefaultTabController(
//       length: 2,
//       child: Scaffold(
//         appBar: AppBar(
//           backgroundColor: const Color(0xFF0A5C3B),
//           title: const Text("Partner Registration"),
//           bottom: const TabBar(
//             indicatorColor: Colors.white,
//             tabs: [
//               Tab(text: "Personal"),
//               Tab(text: "Vehicle"),
//             ],
//           ),
//         ),
//
//         body: TabBarView(
//           children: [
//             /// ---------------- TAB 1 : PERSONAL ----------------
//             SingleChildScrollView(
//               padding: EdgeInsets.all(w * 0.06),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     "Personal Details",
//                     style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//                   ),
//                   SizedBox(height: h * 0.03),
//                   const Text("Full Name *"),
//                   const TextField(
//                     decoration: InputDecoration(
//                       hintText: "Enter full name",
//                       border: OutlineInputBorder(),
//                       prefixIcon: Icon(Icons.person),
//                     ),
//                   ),
//                   SizedBox(height: h * 0.03),
//                   const Text("Aadhar Card *"),
//                   Row(
//                     children: const [
//                       Expanded(child: UploadBox("Front")),
//                       SizedBox(width: 10),
//                       Expanded(child: UploadBox("Back")),
//                     ],
//                   ),
//                   SizedBox(height: h * 0.03),
//                   const Text("PAN Card *"),
//                   Row(
//                     children: const [
//                       Expanded(child: UploadBox("Front")),
//                       SizedBox(width: 10),
//                       Expanded(child: UploadBox("Back")),
//                     ],
//                   ),
//                   SizedBox(height: h * 0.03),
//                   const Text("Selfie *"),
//                   const UploadBox("Upload Selfie", height: 120),
//                   SizedBox(height: h * 0.05),
//                   SizedBox(
//                     width: double.infinity,
//                     height: h * 0.065,
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: const Color(0xFF0A5C3B),
//                       ),
//                       onPressed: () {
//                         DefaultTabController.of(context)?.animateTo(1);
//                       },
//                       child: const Text("Continue"),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//
//             /// ---------------- TAB 2 : VEHICLE (MAP + RIDES) ----------------
//             Column(
//               children: [
//                 /// HEADER
//                 Container(
//                   padding: const EdgeInsets.all(16),
//                   color: const Color(0xFF0A5C3B),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: const [
//                       Text(
//                         "GSM Partner",
//                         style: TextStyle(color: Colors.white, fontSize: 18),
//                       ),
//                       Row(
//                         children: [
//                           Text("Online", style: TextStyle(color: Colors.white)),
//                           SizedBox(width: 6),
//                           Icon(Icons.toggle_on, color: Colors.greenAccent),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//
//                 /// OFFER CARD
//                 Container(
//                   margin: const EdgeInsets.all(12),
//                   padding: const EdgeInsets.all(16),
//                   decoration: BoxDecoration(
//                     color: Colors.green.shade700,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: const Center(
//                     child: Text(
//                       "Get 50% OFF\non your first booking!",
//                       textAlign: TextAlign.center,
//                       style: TextStyle(color: Colors.white),
//                     ),
//                   ),
//                 ),
//
//                 /// FAKE MAP
//                 Container(
//                   height: h * 0.28,
//                   margin: const EdgeInsets.symmetric(horizontal: 12),
//                   decoration: BoxDecoration(
//                     color: Colors.green.shade50,
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: const Center(
//                     child: Icon(
//                       Icons.navigation,
//                       size: 50,
//                       color: Colors.green,
//                     ),
//                   ),
//                 ),
//
//                 const SizedBox(height: 10),
//
//                 /// AVAILABLE RIDES
//                 Expanded(
//                   child: ListView(
//                     padding: const EdgeInsets.all(12),
//                     children: const [
//                       Text(
//                         "Available Rides Nearby",
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                       SizedBox(height: 10),
//                       RideCard(
//                         price: "₹449",
//                         pickup: "MG Road, Bangalore",
//                         drop: "Whitefield, Bangalore",
//                         distance: "18 km",
//                       ),
//                       RideCard(
//                         price: "₹599",
//                         pickup: "Indiranagar",
//                         drop: "Electronic City",
//                         distance: "22 km",
//                       ),
//                       RideCard(
//                         price: "₹1350",
//                         pickup: "BTM Layout",
//                         drop: "Airport",
//                         distance: "40 km",
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// /// ---------------- UPLOAD BOX ----------------
// class UploadBox extends StatelessWidget {
//   final String label;
//   final double? height;
//
//   const UploadBox(this.label, {super.key, this.height});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       height: height ?? 80,
//       decoration: BoxDecoration(
//         border: Border.all(color: Colors.grey),
//         borderRadius: BorderRadius.circular(8),
//       ),
//       child: Center(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             const Icon(Icons.upload_file, color: Colors.grey),
//             Text(label),
//           ],
//         ),
//       ),
//     );
//   }
// }
//
// /// ---------------- RIDE CARD ----------------
// class RideCard extends StatelessWidget {
//   final String price;
//   final String pickup;
//   final String drop;
//   final String distance;
//
//   const RideCard({
//     super.key,
//     required this.price,
//     required this.pickup,
//     required this.drop,
//     required this.distance,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Card(
//       margin: const EdgeInsets.only(bottom: 12),
//       child: Padding(
//         padding: const EdgeInsets.all(12),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               price,
//               style: const TextStyle(
//                 fontSize: 18,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.green,
//               ),
//             ),
//             const SizedBox(height: 6),
//             Text("Pickup: $pickup"),
//             Text("Drop: $drop"),
//             const SizedBox(height: 6),
//             Text("Distance: $distance"),
//           ],
//         ),
//       ),
//     );
//   }
// }
