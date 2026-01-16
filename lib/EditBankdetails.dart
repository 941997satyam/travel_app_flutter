import 'package:flutter/material.dart';

class EditBankDetailsScreen extends StatelessWidget {
  const EditBankDetailsScreen({super.key});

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
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(w * 0.04),
        child: Column(
          children: [
            /// ================= VERIFIED BANNER =================
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFEAF8F0),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: const Color(0xFF8AD7A8)),
              ),
              child: Row(
                children: const [
                  Icon(Icons.check_circle, color: Colors.green),
                  SizedBox(width: 8),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Bank Account Verified",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            color: Colors.green,
                          ),
                        ),
                        SizedBox(height: 2),
                        Text(
                          "Your bank details are verified and active",
                          style: TextStyle(fontSize: 12, color: Colors.green),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            SizedBox(height: h * 0.02),

            /// ================= BANK FORM =================
            _sectionCard(
              icon: Icons.account_balance,
              iconColor: const Color(0xFF0A5C3B),
              bgColor: const Color(0xFFEAF5EF),
              title: "Bank Account Information",
              child: Column(
                children: [
                  _textField("Account Holder Name", "Rajesh Kumar"),
                  _textField("Account Number", "1234567890123456"),
                  _textField("IFSC Code", "HDFC0001234"),
                  Row(
                    children: [
                      Expanded(child: _textField("Bank Name", "HDFC Bank")),
                      const SizedBox(width: 10),
                      Expanded(child: _textField("Account Type", "Savings")),
                    ],
                  ),
                  _textField("Branch Name", "Koramangala, Bangalore"),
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
              child: _textField("UPI ID", "rajesh@paytm"),
            ),

            SizedBox(height: h * 0.02),

            /// ================= BUTTONS =================
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Cancel"),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0A5C3B),
                    ),
                    onPressed: () {},
                    child: const Text("Save Changes"),
                  ),
                ),
              ],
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

  /// ================= TEXT FIELD =================
  Widget _textField(String label, String initialValue) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextFormField(
        initialValue: initialValue,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 12,
          ),
        ),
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
