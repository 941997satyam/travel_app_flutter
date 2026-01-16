import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

/// ================= DEMO APIs =================
final List<String> earningApis = [
  "https://jsonplaceholder.typicode.com/posts",
  "https://jsonplaceholder.typicode.com/comments",
  "https://jsonplaceholder.typicode.com/albums",
];

class EarningsScreen extends StatefulWidget {
  const EarningsScreen({super.key});

  @override
  State<EarningsScreen> createState() => _EarningsScreenState();
}

class _EarningsScreenState extends State<EarningsScreen> {
  int selectedFilter = 0;
  late Future<List<Map<String, dynamic>>> futureTransactions;

  double selectedTotalEarnings = 0;
  int totalRides = 0;
  double withdrawTotalAmount = 0;

  @override
  void initState() {
    super.initState();
    futureTransactions = fetchTransactions(0);
    calculateWithdrawTotal();
  }

  /// ================= ALL APIs TOTAL =================
  Future<void> calculateWithdrawTotal() async {
    double total = 0;
    for (final api in earningApis) {
      final res = await http.get(Uri.parse(api));
      if (res.statusCode == 200) {
        final List list = jsonDecode(res.body);
        for (var i in list.take(10)) {
          total += ((i["id"] ?? 1) * 50).toDouble();
        }
      }
    }
    setState(() => withdrawTotalAmount = total);
  }

  /// ================= FILTER API =================
  Future<List<Map<String, dynamic>>> fetchTransactions(int index) async {
    final res = await http.get(Uri.parse(earningApis[index]));
    final List list = jsonDecode(res.body);
    double sum = 0;

    final data = list.take(10).map<Map<String, dynamic>>((e) {
      final amt = ((e["id"] ?? 1) * 50).toDouble();
      sum += amt;
      return {
        "title": e["title"] ?? e["name"] ?? "GSM123456",
        "time": "26 Nov, 10:45 AM",
        "amount": "+₹${amt.toInt()}",
        "status": "Completed",
      };
    }).toList();

    setState(() {
      selectedTotalEarnings = sum;
      totalRides = data.length;
    });

    return data;
  }

  void onFilterChange(int i) {
    setState(() {
      selectedFilter = i;
      futureTransactions = fetchTransactions(i);
    });
  }

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      body: Column(
        children: [
          /// ================= HEADER =================
          Container(
            padding: EdgeInsets.fromLTRB(
              w * 0.05,
              MediaQuery.of(context).padding.top + 18,
              w * 0.05,
              26,
            ),
            decoration: const BoxDecoration(
              color: Color(0xFF0A5C3B),
              borderRadius: BorderRadius.vertical(bottom: Radius.circular(0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Earnings",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 18),

                /// ================= WALLET CARD =================
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(.06),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        height: 46,
                        width: 46,
                        decoration: BoxDecoration(
                          color: const Color(0xFFDFF1E8),
                          borderRadius: BorderRadius.circular(23),
                        ),
                        child: const Icon(
                          Icons.account_balance_wallet,
                          color: Color(0xFF0A5C3B),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Wallet Balance",
                              style: TextStyle(color: Colors.grey),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              "₹${withdrawTotalAmount.toInt()}",
                              style: const TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text(
                              "+₹2,450 today",
                              style: TextStyle(color: Color(0xFF4CAF50)),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 22,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0A5C3B),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Text(
                          "Withdraw",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                /// ================= STATS =================
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: const [
                    _Stat("₹306", "Avg Ride"),
                    _Stat("8", "Total Rides"),
                    _Stat("4.8★", "Rating"),
                  ],
                ),

                const SizedBox(height: 10),

                /// ================= FILTER =================
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    _pill(
                      "This Week",
                      selectedFilter == 0,
                      () => onFilterChange(0),
                    ),
                    _pill(
                      "This Month",
                      selectedFilter == 1,
                      () => onFilterChange(1),
                    ),
                    _pill(
                      "Custom",
                      selectedFilter == 2,
                      () => onFilterChange(2),
                    ),
                  ],
                ),

                // Row(
                //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                //   children: [
                //     _pill(
                //       "This Week",
                //       selectedFilter == 0,
                //       () => onFilterChange(0),
                //     ),
                //     const SizedBox(width: 12), // 🔥 space
                //     _pill(
                //       "This Month",
                //       selectedFilter == 1,
                //       () => onFilterChange(1),
                //     ),
                //     const SizedBox(width: 12), // 🔥 space
                //     _pill(
                //       "Custom",
                //       selectedFilter == 2,
                //       () => onFilterChange(2),
                //     ),
                //   ],
                // ),
              ],
            ),
          ),

          /// ================= TOTAL EARNINGS =================
          Padding(
            padding: const EdgeInsets.all(0),
            child: Container(
              padding: const EdgeInsets.all(12), // 🔥 outer gap
              decoration: BoxDecoration(
                color: const Color(0xFF0F5C3B), // 🔥 background color (dark)
                borderRadius: BorderRadius.circular(4),
              ),
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF1A6E4A), // 🔥 tera original card color
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      "Total Earnings",
                      style: TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      "₹${selectedTotalEarnings.toInt()}",
                      style: const TextStyle(
                        fontSize: 30,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 1),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _Summary("Rides Completed", "$totalRides"),
                        const _Summary("Online Time", "6h 30m"),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),

          /// ================= TITLE =================
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  "Recent Transactions",
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                ),
                Text("Export", style: TextStyle(color: Color(0xFF0A5C3B))),
              ],
            ),
          ),

          const SizedBox(height: 8),

          /// ================= LIST =================
          Expanded(
            child: FutureBuilder<List<Map<String, dynamic>>>(
              future: futureTransactions,
              builder: (_, s) {
                if (s.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                final data = s.data ?? [];
                return ListView.builder(
                  itemCount: data.length,
                  itemBuilder: (_, i) => _transactionTile(data[i]),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _transactionTile(Map<String, dynamic> d) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(.05), blurRadius: 8),
          ],
        ),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: const Color(0xFFDFF1E8),
              child: const Icon(Icons.arrow_downward, color: Color(0xFF0A5C3B)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    d['title'],
                    style: const TextStyle(fontWeight: FontWeight.w500),
                  ),
                  Text(
                    d['time'],
                    style: const TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  d['amount'],
                  style: const TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  d['status'],
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// ================= STAT =================
class _Stat extends StatelessWidget {
  final String v, t;
  const _Stat(this.v, this.t);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: MediaQuery.of(context).size.width * .28,
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Text(
            v,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          const SizedBox(height: 6),
          Text(t, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}

/// ================= FILTER =================
Widget _pill(String t, bool a, VoidCallback c) {
  return GestureDetector(
    onTap: c,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 10),
      decoration: BoxDecoration(
        color: a ? Colors.white : const Color(0xFF1A6E4A),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        t,
        style: TextStyle(
          color: a ? const Color(0xFF0A5C3B) : Colors.white,
          fontWeight: FontWeight.w500,
        ),
      ),
    ),
  );
}

/// ================= SUMMARY =================
class _Summary extends StatelessWidget {
  final String t, v;
  const _Summary(this.t, this.v);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(t, style: const TextStyle(color: Colors.white70)),
        const SizedBox(height: 4),
        Text(
          v,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
