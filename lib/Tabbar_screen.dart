import 'dart:io';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:image_picker/image_picker.dart';

import 'Navigation.dart';

class PartnerPersonalScreen extends StatelessWidget {
  const PartnerPersonalScreen({super.key});

  Future<File?> pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(source: ImageSource.camera);
    if (picked != null) {
      return File(picked.path);
    }
    return null;
  }

  Future<void> uploadDocument(File file) async {
    final uri = Uri.parse(
      "https://jsonplaceholder.typicode.com/posts",
    ); // demo api
    var request = http.MultipartRequest("POST", uri);
    request.files.add(await http.MultipartFile.fromPath("file", file.path));

    var response = await request.send();
    if (response.statusCode == 201) {
      debugPrint("Upload Success");
    } else {
      debugPrint("Upload Failed");
    }
  }

  @override
  Widget build(BuildContext context) {
    final nameController = TextEditingController();

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final w = constraints.maxWidth;
              final h = constraints.maxHeight;

              return Column(
                children: [
                  /// APP BAR
                  Container(
                    height: h * 0.08,
                    width: double.infinity,
                    color: const Color(0xFF0A5C3B),
                    padding: EdgeInsets.symmetric(horizontal: w * 0.04),
                    child: Row(
                      children: const [
                        Icon(Icons.arrow_back, color: Colors.white),
                        SizedBox(width: 12),
                        Text(
                          "Partner Registration",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Spacer(),
                        Icon(Icons.help_outline, color: Colors.white),
                      ],
                    ),
                  ),

                  /// 🔥 TAB BAR (OVERFLOW 100% FIX)
                  PreferredSize(
                    preferredSize: const Size.fromHeight(60),
                    child: Container(
                      alignment: Alignment.center,
                      color: Colors.white,
                      child: TabBar(
                        indicatorColor: const Color(0xFF0A5C3B),
                        indicatorWeight: 2,
                        labelPadding: EdgeInsets.zero,
                        padding: EdgeInsets.zero,
                        labelColor: const Color(0xFF0A5C3B),
                        unselectedLabelColor: Colors.grey,
                        tabs: const [
                          Tab(
                            height: 56,
                            child: StepTab(no: "1", label: "Personal"),
                          ),
                          Tab(
                            height: 56,
                            child: StepTab(no: "2", label: "Vehicle"),
                          ),
                        ],
                      ),
                    ),
                  ),

                  /// TAB BAR VIEW
                  Expanded(
                    child: TabBarView(
                      children: [
                        /// PERSONAL TAB
                        SingleChildScrollView(
                          padding: EdgeInsets.all(w * 0.06),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 20),
                              const Text(
                                "Personal Details",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: h * 0.03),
                              const Text("Full Name *"),
                              TextField(
                                controller: nameController,
                                decoration: const InputDecoration(
                                  hintText: "Enter full name",
                                  prefixIcon: Icon(Icons.person),
                                  border: OutlineInputBorder(),
                                ),
                              ),
                              SizedBox(height: h * 0.03),
                              const Text("Aadhar Card *"),
                              Row(
                                children: [
                                  Expanded(child: _uploadBox("Front")),
                                  const SizedBox(width: 10),
                                  Expanded(child: _uploadBox("Back")),
                                ],
                              ),
                              SizedBox(height: h * 0.03),
                              const Text("PAN Card *"),
                              Row(
                                children: [
                                  Expanded(child: _uploadBox("Front")),
                                  const SizedBox(width: 10),
                                  Expanded(child: _uploadBox("Back")),
                                ],
                              ),
                              SizedBox(height: h * 0.03),
                              const Text("Selfie *"),

                              /// 🔥 SELFIE FULL WIDTH
                              SizedBox(
                                width: double.infinity,
                                child: _uploadBox("Upload Selfie", big: true),
                              ),

                              SizedBox(height: h * 0.05),
                              SizedBox(
                                width: double.infinity,
                                height: h * 0.065,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF0A5C3B),
                                  ),
                                  onPressed: () {
                                    DefaultTabController.of(
                                      context,
                                    )?.animateTo(1);
                                  },
                                  child: const Text(
                                    "Continue to Vehicle",
                                    style: TextStyle(fontSize: 18),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        /// VEHICLE TAB
                        SingleChildScrollView(
                          padding: EdgeInsets.all(w * 0.06),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const SizedBox(height: 20),
                              const Text(
                                "Vehicle Details",
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: h * 0.03),
                              const Text("Vehicle Type *"),
                              TextField(
                                decoration: const InputDecoration(
                                  hintText: "Bike / Auto / Car",
                                  prefixIcon: Icon(Icons.directions_car),
                                  border: OutlineInputBorder(),
                                ),
                              ),
                              SizedBox(height: h * 0.03),
                              const Text("Vehicle Number *"),
                              TextField(
                                decoration: const InputDecoration(
                                  hintText: "UP32 AB 1234",
                                  prefixIcon: Icon(Icons.numbers),
                                  border: OutlineInputBorder(),
                                ),
                              ),
                              SizedBox(height: h * 0.03),
                              const Text("RC Book *"),
                              Row(
                                children: [
                                  Expanded(child: _uploadBox("Front")),
                                  const SizedBox(width: 10),
                                  Expanded(child: _uploadBox("Back")),
                                ],
                              ),
                              SizedBox(height: h * 0.03),
                              const Text("Driving License *"),
                              Row(
                                children: [
                                  Expanded(child: _uploadBox("Front")),
                                  const SizedBox(width: 10),
                                  Expanded(child: _uploadBox("Back")),
                                ],
                              ),
                              SizedBox(height: h * 0.05),
                              SizedBox(
                                width: double.infinity,
                                height: h * 0.065,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFF0A5C3B),
                                  ),
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => TabBarPage(),
                                      ),
                                    );
                                  },
                                  child: const Text(
                                    "Submit",
                                    style: TextStyle(fontSize: 18),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  static Widget _uploadBox(String text, {bool big = false}) {
    return InkWell(
      onTap: () {},
      child: Container(
        height: big ? 160 : 120,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.upload, size: 30, color: Colors.grey),
            const SizedBox(height: 6),
            Text(text, style: const TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}

/// 🔥 STEP TAB (PERFECTLY SAFE)
class StepTab extends StatelessWidget {
  final String no;
  final String label;

  const StepTab({super.key, required this.no, required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        CircleAvatar(
          radius: 15,
          backgroundColor: Colors.grey.shade300,
          child: Text(
            no,
            style: const TextStyle(fontSize: 11, color: Colors.black),
          ),
        ),
        const SizedBox(height: 2),
        Text(label, style: const TextStyle(fontSize: 11)),
      ],
    );
  }
}
