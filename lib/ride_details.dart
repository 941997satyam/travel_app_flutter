// import 'package:flutter/material.dart';
//
// import '../models/ride_model.dart';
// import 'Ridedetailsnext.dart';
//
// class RideDetailsScreen extends StatelessWidget {
//   final RideModel ride;
//
//   const RideDetailsScreen({super.key, required this.ride});
//
//   @override
//   Widget build(BuildContext context) {
//     final double w = MediaQuery.of(context).size.width;
//
//     return Scaffold(
//       backgroundColor: const Color(0xFFF4F6F8),
//       appBar: AppBar(
//         backgroundColor: const Color(0xFF0A5C3B),
//         elevation: 0,
//         title: const Text(
//           "Ride Details",
//           style: TextStyle(color: Colors.white),
//         ),
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(w * 0.05),
//         child: Column(
//           children: [
//             /// ================= FARE CARD =================
//             _card(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       _info("Fare Amount", ride.price, true),
//                       _info("Distance", ride.distance, false),
//                     ],
//                   ),
//                   const SizedBox(height: 12),
//                   Row(
//                     children: [
//                       const Icon(Icons.access_time, size: 18),
//                       const SizedBox(width: 6),
//                       Text(ride.time),
//                       const Spacer(),
//                       _chip(ride.type),
//                       const SizedBox(width: 8),
//                       _chip("Tata Ace"),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//
//             const SizedBox(height: 20),
//
//             /// ================= ROUTE DETAILS =================
//             _card(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   const Text(
//                     "Route Details",
//                     style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 16),
//
//                   _locationTile(
//                     color: Colors.green,
//                     title: "Pickup Location",
//                     address: ride.pickup,
//                     sub: "Floor 1 • Lift Available",
//                   ),
//
//                   const SizedBox(height: 16),
//
//                   _locationTile(
//                     color: Colors.red,
//                     title: "Drop Location",
//                     address: ride.drop,
//                     sub: "Floor 2 • Lift Not Available",
//                   ),
//
//                   const Divider(height: 30),
//
//                   Text("Items: ${ride.items ?? '-'}"),
//                   Text("Weight: ${ride.weight ?? '-'}"),
//                   const SizedBox(height: 6),
//                   Text(
//                     "Scheduled for: ${ride.schedule ?? '-'}",
//                     style: const TextStyle(fontWeight: FontWeight.w600),
//                   ),
//                 ],
//               ),
//             ),
//
//             const SizedBox(height: 30),
//
//             /// ================= ACTION BUTTONS =================
//             Row(
//               children: [
//                 Expanded(
//                   child: OutlinedButton(
//                     onPressed: () {},
//                     style: OutlinedButton.styleFrom(
//                       side: const BorderSide(color: Colors.red),
//                       padding: const EdgeInsets.symmetric(vertical: 14),
//                     ),
//                     child: const Text(
//                       "Reject",
//                       style: TextStyle(color: Colors.red),
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 16),
//                 Expanded(
//                   child: ElevatedButton(
//                     onPressed: () {
//                       Navigator.pushReplacement(
//                         context,
//                         MaterialPageRoute(builder: (_) => StartRideScreen()),
//                       );
//                     },
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: const Color(0xFF0A5C3B),
//                       padding: const EdgeInsets.symmetric(vertical: 14),
//                     ),
//                     child: const Text("Accept Ride"),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   /// ================= HELPERS =================
//
//   Widget _card({required Widget child}) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(14),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 8,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: child,
//     );
//   }
//
//   Widget _info(String title, String value, bool highlight) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(title, style: const TextStyle(color: Colors.grey)),
//         const SizedBox(height: 4),
//         Text(
//           value,
//           style: TextStyle(
//             fontSize: 18,
//             fontWeight: FontWeight.bold,
//             color: highlight ? Colors.green : Colors.black,
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _chip(String text) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//       decoration: BoxDecoration(
//         color: const Color(0xFFE8F2EE),
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Text(text, style: const TextStyle(fontSize: 12)),
//     );
//   }
//
//   Widget _locationTile({
//     required Color color,
//     required String title,
//     required String address,
//     required String sub,
//   }) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Container(
//           width: 10,
//           height: 10,
//           margin: const EdgeInsets.only(top: 4),
//           decoration: BoxDecoration(color: color, shape: BoxShape.circle),
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
//               const SizedBox(height: 4),
//               Text(address),
//               const SizedBox(height: 2),
//               Text(
//                 sub,
//                 style: const TextStyle(fontSize: 12, color: Colors.grey),
//               ),
//             ],
//           ),
//         ),
//       ],
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:travel_app/screens/home_screen.dart';

import '../models/ride_model.dart';
import 'Ridedetailsnext.dart';

class RideDetailsScreen extends StatelessWidget {
  final RideModel ride;

  const RideDetailsScreen({super.key, required this.ride});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFF4F6F8),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A5C3B),
        title: const Text("Ride Details"),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(w * 0.05),
        child: Column(
          children: [
            /// ===== FARE CARD =====
            _card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _info("Fare", ride.price, true),
                      _info("Distance", ride.distance, false),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.access_time, size: 18),
                      const SizedBox(width: 6),
                      Text(ride.time),
                      const Spacer(),
                      _chip(ride.type),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// ===== ROUTE DETAILS =====
            _card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Route Details",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 14),

                  _locationTile(
                    color: Colors.green,
                    title: "Pickup",
                    address: ride.pickup,
                  ),

                  const SizedBox(height: 12),

                  _locationTile(
                    color: Colors.red,
                    title: "Drop",
                    address: ride.drop,
                  ),

                  const Divider(height: 30),

                  Text("Items: ${ride.items ?? '-'}"),
                  Text("Weight: ${ride.weight ?? '-'}"),
                  Text("Schedule: ${ride.schedule ?? '-'}"),
                ],
              ),
            ),

            const SizedBox(height: 30),

            /// ===== ACTION BUTTONS =====
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => _onReject(context),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.red),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text(
                      "Reject",
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => StartRideScreen(ride: ride),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0A5C3B),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text("Accept Ride"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// ===== REJECT HANDLER =====
  void _onReject(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Ride Cancelled"),
        content: const Text("You have rejected this ride."),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const HomeScreen()),
                (route) => false,
              );
            },
            child: const Text("OK"),
          ),
        ],
      ),
    );
  }

  /// ===== UI HELPERS =====

  Widget _card({required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 8),
        ],
      ),
      child: child,
    );
  }

  Widget _info(String title, String value, bool highlight) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(color: Colors.grey)),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: highlight ? Colors.green : Colors.black,
          ),
        ),
      ],
    );
  }

  Widget _chip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F2EE),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text, style: const TextStyle(fontSize: 12)),
    );
  }

  Widget _locationTile({
    required Color color,
    required String title,
    required String address,
  }) {
    return Row(
      children: [
        Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
              Text(address),
            ],
          ),
        ),
      ],
    );
  }
}
