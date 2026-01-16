import 'package:flutter/material.dart';
import 'package:travel_app/helpandsupport.dart';

import 'AllServicesScreen.dart';
import 'Bankdetails.dart';
import 'Document.dart';
import 'Login.dart';
import 'Notification.dart';
import 'Personla.dart';
import 'Referral.dart';
import 'Termandcondistion.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;
    final double w = size.width;
    final double h = size.height;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF0A5C3B),
        title: const Text(
          "Profile",
          style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white),
        ),
      ),

      /// ================= BODY =================
      body: Column(
        children: [
          /// ================= FIXED TOP PROFILE CARD =================
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(w * 0.04),
            color: const Color(0xFF0A5C3B),
            child: Container(
              padding: EdgeInsets.all(w * 0.04),
              decoration: BoxDecoration(
                color: const Color(0xFF0E6B46),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Column(
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: w * 0.075,
                        backgroundColor: Colors.white24,
                        child: Icon(
                          Icons.person,
                          size: w * 0.08,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(width: w * 0.04),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            "Rajesh Kumar",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            "+91 1111111111",
                            style: TextStyle(color: Colors.white70),
                          ),
                          Text(
                            "rajesh@gmail.com",
                            style: TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: h * 0.02),
                  const Divider(color: Colors.white24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: const [
                      _StatItem(title: "215", sub: "Total Trips"),
                      _StatItem(title: "4.8★", sub: "Rating"),
                      _StatItem(title: "₹67.5k", sub: "This Month"),
                    ],
                  ),
                ],
              ),
            ),
          ),

          /// ================= SCROLLABLE CONTENT =================
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.only(bottom: h * 0.03),
              child: Column(
                children: [
                  _sectionTitle("Services"),

                  _tile(
                    context,
                    "Services Opt-in",
                    Icons.description_outlined,
                    () {
                      _onTap(context, "Services Opt-in");
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => AllServicesScreen(),
                        ),
                      );
                    },
                  ),

                  _sectionTitle("Account"),

                  _tile(
                    context,
                    "Personal Details",
                    Icons.description_outlined,
                    () {
                      _onTap(context, "Personal Details");
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => PersonalInfoScreen(),
                        ),
                      );
                    },
                  ),

                  _tile(context, "Documents", Icons.description_outlined, () {
                    _onTap(context, "Documents");
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => DocumentsScreen(),
                      ),
                    );
                  }),

                  _tile(
                    context,
                    "Bank Details",
                    Icons.account_balance_outlined,
                    () {
                      _onTap(context, "Bank Details");
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => BankDetailsScreen(),
                        ),
                      );
                    },
                  ),

                  _tile(context, "Notifications", Icons.notifications_none, () {
                    _onTap(context, "Notifications");
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => NotificationsScreen(),
                      ),
                    );
                  }),

                  _sectionTitle("Support"),
                  _tile(
                    context,
                    "Help & Support",
                    Icons.notifications_none,
                    () {
                      _onTap(context, "Help & Support");
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => HelpSupportScreen(),
                        ),
                      );
                    },
                  ),
                  // _tile(
                  //   context,
                  //   "Help & Support",
                  //   Icons.help_outline,
                  //   () => _onTap(context, "Help & Support"),
                  // ),
                  // _tile(
                  //   context,
                  //   "Referral Program",
                  //   Icons.share_outlined,
                  //   () => _onTap(context, "Referral Program"),
                  // ),
                  _tile(
                    context,
                    "Referral Program",
                    Icons.notifications_none,
                    () {
                      _onTap(context, "Referral Program");
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => ReferralScreen(),
                        ),
                      );
                    },
                  ),

                  // _tile(
                  //   context,
                  //   "Terms & Conditions",
                  //   Icons.description,
                  //   () => _onTap(context, "Terms & Conditions"),
                  // ),
                  _tile(
                    context,
                    "Terms & Conditions",
                    Icons.notifications_none,
                    () {
                      _onTap(context, "Terms & Conditions");
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => TermsOfServiceScreen(),
                        ),
                      );
                    },
                  ),

                  SizedBox(height: h * 0.02),

                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: w * 0.05),
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),

                      child: ListTile(
                        leading: const Icon(Icons.logout, color: Colors.red),
                        title: const Text(
                          "Logout",
                          style: TextStyle(color: Colors.red),
                        ),
                        onTap: () {
                          // First, perform logout logic
                          _onLogout(context);

                          // Then navigate to LoginScreen and remove previous screens from stack
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute(
                              builder: (context) => const LoginScreen(),
                            ),
                          );
                        },
                      ),

                      // child: ListTile(
                      //   leading: const Icon(Icons.logout, color: Colors.red),
                      //   title: const Text(
                      //     "Logout",
                      //     style: TextStyle(color: Colors.red),
                      //   ),
                      //   onTap: () => _onLogout(context),
                      // ),
                    ),
                  ),

                  // SizedBox(height: h * 0.015),
                  // const Text(
                  //   "Version 1.0.0",
                  //   style: TextStyle(color: Colors.grey, fontSize: 12),
                  // ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ================= COMMON TILE =================
  static Widget _tile(
    BuildContext context,
    String title,
    IconData icon,
    VoidCallback onTap,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: ListTile(
          leading: Icon(icon),
          title: Text(title),
          trailing: const Icon(Icons.chevron_right),
          onTap: onTap,
        ),
      ),
    );
  }

  /// ================= SECTION TITLE =================
  static Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 6),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.grey,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  /// ================= TAP HANDLER =================
  static void _onTap(BuildContext context, String title) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("$title clicked")));
  }

  /// ================= LOGOUT =================
  static void _onLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text("Logout"),
        content: const Text("Are you sure you want to logout?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text("Logged out")));
            },
            child: const Text("Logout"),
          ),
        ],
      ),
    );
  }
}

/// ================= STAT ITEM =================
class _StatItem extends StatelessWidget {
  final String title;
  final String sub;

  const _StatItem({required this.title, required this.sub});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        const SizedBox(height: 4),
        Text(sub, style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }
}

// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:http/http.dart' as http;
//
// import 'Document.dart';
// import 'Login.dart';
// import 'Notification.dart';
//
// /// ================= MODEL =================
// class ProfileStats {
//   final int totalTrips;
//   final double rating;
//   final double thisMonthEarning;
//
//   ProfileStats({
//     required this.totalTrips,
//     required this.rating,
//     required this.thisMonthEarning,
//   });
//
//   factory ProfileStats.fromJson(Map<String, dynamic> json) {
//     return ProfileStats(
//       totalTrips: json['total_trips'],
//       rating: (json['rating'] as num).toDouble(),
//       thisMonthEarning: (json['this_month_earning'] as num).toDouble(),
//     );
//   }
// }
//
// /// ================= API SERVICE =================
// class ProfileApi {
//   static Future<ProfileStats> fetchProfileStats() async {
//     final response = await http.get(
//       Uri.parse("http://192.168.1.5:3000/profile/stats"),
//       // headers: {"Authorization": "Bearer TOKEN"},
//     );
//
//     if (response.statusCode == 200) {
//       return ProfileStats.fromJson(json.decode(response.body));
//     } else {
//       throw Exception("Failed to load profile stats");
//     }
//   }
// }
//
// /// ================= PROFILE SCREEN =================
// class ProfileScreen extends StatefulWidget {
//   const ProfileScreen({super.key});
//
//   @override
//   State<ProfileScreen> createState() => _ProfileScreenState();
// }
//
// class _ProfileScreenState extends State<ProfileScreen> {
//   late Future<ProfileStats> statsFuture;
//
//   @override
//   void initState() {
//     super.initState();
//     statsFuture = ProfileApi.fetchProfileStats();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final Size size = MediaQuery.of(context).size;
//     final double w = size.width;
//     final double h = size.height;
//
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F6F8),
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: const Color(0xFF0A5C3B),
//         title: const Text(
//           "Profile",
//           style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white),
//         ),
//       ),
//       body: Column(
//         children: [
//           /// ================= TOP PROFILE CARD =================
//           Container(
//             width: double.infinity,
//             padding: EdgeInsets.all(w * 0.04),
//             color: const Color(0xFF0A5C3B),
//             child: Container(
//               padding: EdgeInsets.all(w * 0.04),
//               decoration: BoxDecoration(
//                 color: const Color(0xFF0E6B46),
//                 borderRadius: BorderRadius.circular(14),
//               ),
//               child: Column(
//                 children: [
//                   Row(
//                     children: [
//                       CircleAvatar(
//                         radius: w * 0.075,
//                         backgroundColor: Colors.white24,
//                         child: Icon(
//                           Icons.person,
//                           size: w * 0.08,
//                           color: Colors.white,
//                         ),
//                       ),
//                       SizedBox(width: w * 0.04),
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: const [
//                           Text(
//                             "Rajesh Kumar",
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 16,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                           SizedBox(height: 4),
//                           Text(
//                             "+91 1111111111",
//                             style: TextStyle(color: Colors.white70),
//                           ),
//                           Text(
//                             "rajesh@gmail.com",
//                             style: TextStyle(color: Colors.white70),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                   SizedBox(height: h * 0.02),
//                   const Divider(color: Colors.white24),
//
//                   /// ================= API STATS =================
//                   FutureBuilder<ProfileStats>(
//                     future: statsFuture,
//                     builder: (context, snapshot) {
//                       if (snapshot.connectionState == ConnectionState.waiting) {
//                         return const Padding(
//                           padding: EdgeInsets.symmetric(vertical: 12),
//                           child: CircularProgressIndicator(color: Colors.white),
//                         );
//                       }
//
//                       if (snapshot.hasError) {
//                         return const Text(
//                           "Failed to load stats",
//                           style: TextStyle(color: Colors.white70),
//                         );
//                       }
//
//                       final data = snapshot.data!;
//
//                       return Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceAround,
//                         children: [
//                           _StatItem(
//                             title: data.totalTrips.toString(),
//                             sub: "Total Trips",
//                           ),
//                           _StatItem(title: "${data.rating}★", sub: "Rating"),
//                           _StatItem(
//                             title:
//                                 "₹${(data.thisMonthEarning / 1000).toStringAsFixed(1)}k",
//                             sub: "This Month",
//                           ),
//                         ],
//                       );
//                     },
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//           /// ================= SCROLLABLE =================
//           Expanded(
//             child: SingleChildScrollView(
//               padding: EdgeInsets.only(bottom: h * 0.03),
//               child: Column(
//                 children: [
//                   _sectionTitle("Services"),
//                   _tile(
//                     context,
//                     "Services Opt-in",
//                     Icons.miscellaneous_services,
//                     () {},
//                   ),
//
//                   _sectionTitle("Account"),
//                   _tile(
//                     context,
//                     "Personal Details",
//                     Icons.person_outline,
//                     () {},
//                   ),
//                   _tile(context, "Documents", Icons.description_outlined, () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (_) => DocumentsScreen()),
//                     );
//                   }),
//                   _tile(
//                     context,
//                     "Bank Details",
//                     Icons.account_balance_outlined,
//                     () {},
//                   ),
//                   _tile(context, "Notifications", Icons.notifications_none, () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(builder: (_) => NotificationsScreen()),
//                     );
//                   }),
//
//                   _sectionTitle("Support"),
//                   _tile(context, "Help & Support", Icons.help_outline, () {}),
//                   _tile(
//                     context,
//                     "Referral Program",
//                     Icons.share_outlined,
//                     () {},
//                   ),
//                   _tile(
//                     context,
//                     "Terms & Conditions",
//                     Icons.description,
//                     () {},
//                   ),
//
//                   SizedBox(height: h * 0.02),
//
//                   Padding(
//                     padding: EdgeInsets.symmetric(horizontal: w * 0.05),
//                     child: Container(
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(12),
//                       ),
//                       child: ListTile(
//                         leading: const Icon(Icons.logout, color: Colors.red),
//                         title: const Text(
//                           "Logout",
//                           style: TextStyle(color: Colors.red),
//                         ),
//                         onTap: () {
//                           Navigator.pushReplacement(
//                             context,
//                             MaterialPageRoute(
//                               builder: (_) => const LoginScreen(),
//                             ),
//                           );
//                         },
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   /// ================= COMMON TILE =================
//   static Widget _tile(
//     BuildContext context,
//     String title,
//     IconData icon,
//     VoidCallback onTap,
//   ) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
//       child: Container(
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: ListTile(
//           leading: Icon(icon),
//           title: Text(title),
//           trailing: const Icon(Icons.chevron_right),
//           onTap: onTap,
//         ),
//       ),
//     );
//   }
//
//   /// ================= SECTION TITLE =================
//   static Widget _sectionTitle(String title) {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(16, 18, 16, 6),
//       child: Align(
//         alignment: Alignment.centerLeft,
//         child: Text(
//           title,
//           style: const TextStyle(
//             color: Colors.grey,
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//       ),
//     );
//   }
// }
//
// /// ================= STAT ITEM =================
// class _StatItem extends StatelessWidget {
//   final String title;
//   final String sub;
//
//   const _StatItem({required this.title, required this.sub});
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Text(
//           title,
//           style: const TextStyle(
//             color: Colors.white,
//             fontWeight: FontWeight.bold,
//             fontSize: 16,
//           ),
//         ),
//         const SizedBox(height: 4),
//         Text(sub, style: const TextStyle(color: Colors.white70, fontSize: 12)),
//       ],
//     );
//   }
// }
