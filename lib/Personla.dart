// import 'package:flutter/material.dart';
//
// class PersonalInfoScreen extends StatelessWidget {
//   const PersonalInfoScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     final Size size = MediaQuery.of(context).size;
//
//     return Scaffold(
//       backgroundColor: const Color(0xFFF5F6F8),
//       appBar: AppBar(
//         elevation: 0,
//         backgroundColor: Colors.white,
//         centerTitle: true,
//         title: const Text(
//           "Personal Info",
//           style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
//         ),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back, color: Colors.black),
//           onPressed: () => Navigator.pop(context),
//         ),
//       ),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(20),
//         child: Column(
//           children: [
//             /// Profile Image
//             Stack(
//               children: [
//                 CircleAvatar(
//                   radius: 45,
//                   backgroundImage: NetworkImage("https://i.pravatar.cc/150"),
//                 ),
//                 Positioned(
//                   bottom: 0,
//                   right: 0,
//                   child: CircleAvatar(
//                     radius: 14,
//                     backgroundColor: Colors.green,
//                     child: const Icon(
//                       Icons.edit,
//                       size: 16,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//
//             const SizedBox(height: 30),
//
//             /// Full Name
//             _buildTextField(
//               label: "Full Name",
//               hint: "Danny Mota",
//               icon: Icons.person,
//             ),
//
//             /// Email
//             _buildTextField(
//               label: "Email",
//               hint: "example@gmail.com",
//               icon: Icons.email,
//             ),
//
//             /// Phone Number
//             _buildTextField(
//               label: "Phone Number",
//               hint: "+91 8404372279",
//               icon: Icons.phone,
//             ),
//
//             /// Date of Birth
//             _buildTextField(
//               label: "Date of Birth",
//               hint: "01/01/1998",
//               icon: Icons.calendar_today,
//             ),
//
//             const SizedBox(height: 20),
//
//             /// Gender
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Text(
//                 "Gender",
//                 style: TextStyle(
//                   fontWeight: FontWeight.w600,
//                   color: Colors.grey.shade700,
//                 ),
//               ),
//             ),
//             const SizedBox(height: 10),
//
//             Row(
//               children: [
//                 _genderOption("Male", true),
//                 const SizedBox(width: 20),
//                 _genderOption("Female", false),
//               ],
//             ),
//
//             const SizedBox(height: 40),
//
//             /// Save Button
//             SizedBox(
//               width: size.width,
//               height: 52,
//               child: ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.green,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                 ),
//                 onPressed: () {},
//                 child: const Text(
//                   "Save",
//                   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   /// TextField Widget
//   Widget _buildTextField({
//     required String label,
//     required String hint,
//     required IconData icon,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.only(bottom: 20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             label,
//             style: TextStyle(
//               fontWeight: FontWeight.w600,
//               color: Colors.grey.shade700,
//             ),
//           ),
//           const SizedBox(height: 8),
//           TextField(
//             decoration: InputDecoration(
//               hintText: hint,
//               prefixIcon: Icon(icon),
//               filled: true,
//               fillColor: Colors.white,
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(12),
//                 borderSide: BorderSide.none,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   /// Gender Option
//   Widget _genderOption(String title, bool selected) {
//     return Expanded(
//       child: Container(
//         padding: const EdgeInsets.symmetric(vertical: 14),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(
//             color: selected ? Colors.green : Colors.grey.shade300,
//             width: 2,
//           ),
//         ),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: [
//             Icon(
//               selected
//                   ? Icons.radio_button_checked
//                   : Icons.radio_button_unchecked,
//               color: selected ? Colors.green : Colors.grey,
//             ),
//             const SizedBox(width: 8),
//             Text(
//               title,
//               style: TextStyle(
//                 fontWeight: FontWeight.w600,
//                 color: selected ? Colors.green : Colors.grey,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

class PersonalInfoScreen extends StatefulWidget {
  const PersonalInfoScreen({super.key});

  @override
  State<PersonalInfoScreen> createState() => _PersonalInfoScreenState();
}

class _PersonalInfoScreenState extends State<PersonalInfoScreen> {
  String selectedGender = "Male";

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F6F8),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xFF0A5C3B),
        title: const Text(
          "Personal Info",
          style: TextStyle(fontWeight: FontWeight.w600, color: Colors.white),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      // appBar: AppBar(
      //   elevation: 0,
      //   backgroundColor: Colors.white,
      //   centerTitle: true,
      //   title: const Text(
      //     "Personal Info",
      //     style: TextStyle(color: Colors.black, fontWeight: FontWeight.w600),
      //   ),
      //   leading: IconButton(
      //     icon: const Icon(Icons.arrow_back, color: Colors.black),
      //     onPressed: () => Navigator.pop(context),
      //   ),
      // ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            /// 🔥 Profile Image with Green Background
            Stack(
              children: [
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black,
                  ),
                  child: const CircleAvatar(
                    radius: 46,
                    backgroundColor: Colors.white,
                    backgroundImage: NetworkImage(
                      "data:image/jpeg;base64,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",
                    ),
                  ),
                ),
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: CircleAvatar(
                    radius: 14,
                    backgroundColor: Colors.green,
                    child: const Icon(
                      Icons.edit,
                      size: 16,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 30),

            _buildTextField("Full Name", "Danny Mota", Icons.person),
            _buildTextField("Email", "example@gmail.com", Icons.email),
            _buildTextField("Phone Number", "+91 8404372279", Icons.phone),
            _buildTextField(
              "Date of Birth",
              "01/01/1998",
              Icons.calendar_today,
            ),

            const SizedBox(height: 20),

            /// Gender
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Gender",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: Colors.grey.shade700,
                ),
              ),
            ),
            const SizedBox(height: 10),

            Row(
              children: [
                _genderButton("Male"),
                const SizedBox(width: 16),
                _genderButton("Female"),
              ],
            ),

            const SizedBox(height: 40),

            /// Save Button
            SizedBox(
              width: size.width,
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  debugPrint("Selected Gender: $selectedGender");
                },
                child: const Text(
                  "Save",
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔥 TextField
  Widget _buildTextField(String label, String hint, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontWeight: FontWeight.w600,
              color: Colors.grey.shade700,
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            decoration: InputDecoration(
              hintText: hint,
              prefixIcon: Icon(icon),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// 🔥 Clickable Gender Button
  Widget _genderButton(String gender) {
    final bool isSelected = selectedGender == gender;

    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedGender = gender;
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? Colors.green : Colors.grey.shade300,
              width: 2,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                isSelected
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
                color: isSelected ? Colors.green : Colors.grey,
              ),
              const SizedBox(width: 8),
              Text(
                gender,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.green : Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
