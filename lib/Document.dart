import 'package:flutter/material.dart';

class DocumentsScreen extends StatelessWidget {
  const DocumentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF0A5C3B),
        title: const Text("Documents", style: TextStyle(color: Colors.white)),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          DocumentCard(
            title: "Driving License",
            subtitle: "DL1234567890",
            fileName: "driving_license.pdf",
            status: DocumentStatus.approved,
            showEdit: true,
          ),
          DocumentCard(
            title: "Aadhaar Card",
            subtitle: "XXXX XXXX 1234",
            fileName: "aadhaar.pdf",
            status: DocumentStatus.approved,
          ),
          DocumentCard(
            title: "PAN Card",
            subtitle: "ABCDE1234F",
            fileName: "pan_card.pdf",
            status: DocumentStatus.approved,
          ),
          DocumentCard(
            title: "Vehicle Insurance",
            subtitle: "INS123456789",
            fileName: "insurance.pdf",
            status: DocumentStatus.approved,
            showEdit: true,
          ),
          DocumentCard(
            title: "Pollution Certificate",
            subtitle: "PUC987654321",
            fileName: "pollution_cert.pdf",
            status: DocumentStatus.underReview,
            showEdit: true,
          ),
        ],
      ),
    );
  }
}

/// ================= ENUM =================
enum DocumentStatus { approved, underReview }

/// ================= CARD WIDGET =================
class DocumentCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String fileName;
  final DocumentStatus status;
  final bool showEdit;

  const DocumentCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.fileName,
    required this.status,
    this.showEdit = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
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
        children: [
          /// HEADER
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 44,
                width: 44,
                decoration: BoxDecoration(
                  color: const Color(0xFFE6F4EC),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.insert_drive_file,
                  color: Color(0xFF0A5C3B),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      fileName,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ],
                ),
              ),
              StatusBadge(status: status),
            ],
          ),

          const SizedBox(height: 14),

          /// ACTION BUTTONS
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.remove_red_eye, size: 18),
                  label: const Text("View"),
                ),
              ),
              if (showEdit) ...[
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.edit, size: 18),
                    label: const Text("Edit"),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }
}

/// ================= STATUS BADGE =================
class StatusBadge extends StatelessWidget {
  final DocumentStatus status;

  const StatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final bool approved = status == DocumentStatus.approved;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: approved ? const Color(0xFFE6F4EC) : const Color(0xFFFFF4E5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        approved ? "Approved" : "Under Review",
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: approved ? const Color(0xFF0A5C3B) : const Color(0xFFB26A00),
        ),
      ),
    );
  }
}
