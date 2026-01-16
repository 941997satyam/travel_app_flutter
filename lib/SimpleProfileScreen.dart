import 'package:flutter/material.dart';

class SimpleProfileScreen extends StatelessWidget {
  const SimpleProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F7F7),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Color(0xFF0E6B46),
        title: const Text(
          "Profile",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            /// 👤 TOP PROFILE CARD
            Padding(
              padding: EdgeInsets.all(w * 0.04),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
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
              ),
            ),

            /// 📋 OPTIONS LIST
            _menuTile(Icons.help_outline, "Help"),
            _menuTile(Icons.account_balance_wallet_outlined, "Payment"),
            _menuTile(Icons.history, "My Rides"),
            _menuTile(Icons.security_outlined, "Safety"),
            _menuTile(
              Icons.card_giftcard_outlined,
              "Refer and Earn",
              subtitle: "Get ₹50",
            ),
            _menuTile(Icons.workspace_premium_outlined, "My Rewards"),
            _menuTile(Icons.confirmation_num_outlined, "Power Pass"),
          ],
        ),
      ),
    );
  }

  /// 🔹 PROFILE TILE
  Widget _profileTile({
    required IconData icon,
    required String title,
    String? subtitle,
    bool showArrow = false,
    Color iconColor = const Color(0xFF4A5A6A),
  }) {
    return ListTile(
      leading: CircleAvatar(
        radius: 22,
        backgroundColor: const Color(0xFFEFF3F6),
        child: Icon(icon, color: iconColor),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
      subtitle: subtitle != null ? Text(subtitle) : null,
      trailing: showArrow ? const Icon(Icons.chevron_right) : null,
    );
  }

  /// 🔹 MENU TILE
  Widget _menuTile(IconData icon, String title, {String? subtitle}) {
    return Column(
      children: [
        ListTile(
          leading: Icon(icon, color: const Color(0xFF5A6772)),
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
          subtitle: subtitle != null ? Text(subtitle) : null,
          trailing: const Icon(Icons.chevron_right),
        ),
        const Divider(height: 1),
      ],
    );
  }
}
