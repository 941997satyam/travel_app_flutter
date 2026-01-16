import 'package:flutter/material.dart';

import 'EditBankdetails.dart';

class BankDetailsScreen extends StatelessWidget {
  const BankDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final h = MediaQuery.of(context).size.height;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF0A5C3B),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Bank Details",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (_) => EditBankDetailsScreen()),
              );
            },
            icon: const Icon(Icons.edit, color: Colors.white),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(w * 0.04),
        child: Column(
          children: [
            /// ================= BANK ACCOUNT INFO =================
            _sectionCard(
              icon: Icons.account_balance,
              iconColor: const Color(0xFF0A5C3B),
              bgColor: const Color(0xFFEAF5EF),
              title: "Bank Account Information",
              child: Column(
                children: const [
                  _InfoRow("Account Holder Name", "Rajesh Kumar"),
                  _InfoRow("Account Number", "1234567890123456", copy: true),
                  _InfoRow("IFSC Code", "HDFC0001234", copy: true),
                  _DoubleInfoRow(
                    leftTitle: "Bank Name",
                    leftValue: "HDFC Bank",
                    rightTitle: "Account Type",
                    rightValue: "Savings",
                  ),
                  _InfoRow("Branch Name", "Koramangala, Bangalore"),
                ],
              ),
            ),

            SizedBox(height: h * 0.02),

            /// ================= UPI INFO =================
            _sectionCard(
              icon: Icons.account_balance_wallet,
              iconColor: Colors.purple,
              bgColor: const Color(0xFFF7F0FF),
              title: "UPI Information",
              child: const _InfoRow("UPI ID", "rajesh@paytm", copy: true),
            ),

            SizedBox(height: h * 0.02),

            /// ================= IMPORTANT INFO =================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF4FF),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFFB6CCFF)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Row(
                    children: [
                      Icon(Icons.info, color: Colors.blue),
                      SizedBox(width: 6),
                      Text(
                        "Important Information",
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Colors.blue,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  _BulletText(
                    "Earnings will be automatically transferred to this account",
                  ),
                  _BulletText("Ensure all details match your bank records"),
                  _BulletText("Contact support for any verification issues"),
                  _BulletText("Changes may take 24–48 hours to verify"),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// ================= SECTION CARD =================
  Widget _sectionCard({
    required IconData icon,
    required Color iconColor,
    required Color bgColor,
    required String title,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                Icon(icon, color: iconColor),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}

/// ================= INFO ROW =================
class _InfoRow extends StatelessWidget {
  final String title;
  final String value;
  final bool copy;

  const _InfoRow(this.title, this.value, {this.copy = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          if (copy)
            IconButton(
              icon: const Icon(Icons.copy, size: 18),
              onPressed: () {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(const SnackBar(content: Text("Copied")));
              },
            ),
        ],
      ),
    );
  }
}

/// ================= DOUBLE INFO =================
class _DoubleInfoRow extends StatelessWidget {
  final String leftTitle;
  final String leftValue;
  final String rightTitle;
  final String rightValue;

  const _DoubleInfoRow({
    required this.leftTitle,
    required this.leftValue,
    required this.rightTitle,
    required this.rightValue,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(child: _InfoRow(leftTitle, leftValue)),
          const SizedBox(width: 10),
          Expanded(child: _InfoRow(rightTitle, rightValue)),
        ],
      ),
    );
  }
}

/// ================= BULLET TEXT =================
class _BulletText extends StatelessWidget {
  final String text;

  const _BulletText(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("• ", style: TextStyle(fontSize: 16)),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 13))),
        ],
      ),
    );
  }
}
