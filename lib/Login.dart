// import 'package:flutter/material.dart';
//
// import 'Otp.dart';
//
// class LoginScreen extends StatelessWidget {
//   const LoginScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: LayoutBuilder(
//           builder: (context, constraints) {
//             double width = constraints.maxWidth;
//             double height = constraints.maxHeight;
//
//             return SingleChildScrollView(
//               child: Padding(
//                 padding: EdgeInsets.symmetric(
//                   horizontal: width * 0.06,
//                   vertical: height * 0.04,
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     /// App Bar
//                     Container(
//                       height: height * 0.08,
//                       width: double.infinity,
//                       padding: const EdgeInsets.symmetric(horizontal: 16),
//                       decoration: BoxDecoration(
//                         color: const Color(0xFF0A5C3B),
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//
//                       child: Container(
//                         height:
//                             kToolbarHeight + MediaQuery.of(context).padding.top,
//                         width: double.infinity,
//                         color: const Color(0xFF0A5C3B),
//                         padding: EdgeInsets.only(
//                           top: MediaQuery.of(context).padding.top,
//                           left: 0,
//                           right: 0,
//                         ),
//                         child: Row(
//                           children: const [
//                             SizedBox(width: 12), // minimal safe spacing
//                             Icon(Icons.local_shipping, color: Colors.white),
//                             SizedBox(width: 10),
//                             Text(
//                               "GSM Partner",
//                               style: TextStyle(
//                                 color: Colors.white,
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//
//                     SizedBox(height: height * 0.08),
//
//                     /// Welcome Text
//                     Text(
//                       "Welcome, Partner!",
//                       style: TextStyle(
//                         fontSize: width * 0.07,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//                     Text(
//                       "Enter your mobile number to get started",
//                       style: TextStyle(
//                         fontSize: width * 0.045,
//                         color: Colors.grey[600],
//                       ),
//                     ),
//
//                     SizedBox(height: height * 0.05),
//
//                     /// Mobile Number Label
//                     Text(
//                       "Mobile Number",
//                       style: TextStyle(
//                         fontSize: width * 0.045,
//                         fontWeight: FontWeight.w500,
//                       ),
//                     ),
//                     const SizedBox(height: 10),
//
//                     /// Mobile Input
//                     Row(
//                       children: [
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 14,
//                             vertical: 14,
//                           ),
//                           decoration: BoxDecoration(
//                             color: Colors.grey.shade200,
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: Text(
//                             "+91",
//                             style: TextStyle(
//                               fontSize: width * 0.045,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ),
//                         ),
//                         const SizedBox(width: 10),
//                         Expanded(
//                           child: TextField(
//                             keyboardType: TextInputType.phone,
//                             maxLength: 10,
//                             decoration: InputDecoration(
//                               counterText: "",
//                               hintText: "Enter 10 digit mobile number",
//                               border: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                               ),
//                               focusedBorder: OutlineInputBorder(
//                                 borderRadius: BorderRadius.circular(12),
//                                 borderSide: const BorderSide(
//                                   color: Color(0xFF0A5C3B),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//
//                     SizedBox(height: height * 0.05),
//
//                     /// Continue Button
//                     SizedBox(
//                       width: double.infinity,
//                       height: height * 0.065,
//                       child: ElevatedButton(
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: const Color(0xFF8AB7A4),
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(14),
//                           ),
//                         ),
//                         onPressed: () {
//                           Navigator.pushReplacement(
//                             context,
//                             MaterialPageRoute(
//                               builder: (_) => VerifyOtpScreen(),
//                             ),
//                           );
//                         },
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Text(
//                               "Continue",
//                               style: TextStyle(
//                                 fontSize: width * 0.05,
//                                 color: Colors.white,
//                               ),
//                             ),
//                             const SizedBox(width: 8),
//                             const Icon(
//                               Icons.arrow_forward,
//                               color: Colors.white,
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//
//                     SizedBox(height: height * 0.03),
//
//                     /// Terms Text
//                     Center(
//                       child: Text(
//                         "By continuing, you agree to GSM Partner Terms of Service",
//                         textAlign: TextAlign.center,
//                         style: TextStyle(
//                           fontSize: width * 0.035,
//                           color: Colors.grey,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';

import 'Otp.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          /// 🔥 Top Green Header
          Container(
            height: 110,
            width: double.infinity,
            color: const Color(0xFF0A5C3B),
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: SafeArea(
              child: Row(
                children: const [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: Color(0xFF1B7A57),
                    child: Icon(
                      Icons.local_shipping_outlined,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(width: 12),
                  Text(
                    "GSM Partner",
                    style: TextStyle(
                      fontSize: 22,
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 60),

          /// Welcome Text
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Welcome, Partner!",
                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  "Enter your mobile number to get started",
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ],
            ),
          ),

          const SizedBox(height: 40),

          /// Mobile Number Input
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "Mobile Number",
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    /// Country Code
                    Container(
                      height: 55,
                      width: 70,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFFF2F2F2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text(
                        "+91",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    const SizedBox(width: 12),

                    /// Mobile Field
                    Expanded(
                      child: TextField(
                        keyboardType: TextInputType.number,
                        maxLength: 10,
                        decoration: InputDecoration(
                          counterText: "",
                          hintText: "Enter 10 digit mobile number",
                          filled: true,
                          fillColor: Colors.white,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 18,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(color: Colors.grey),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 40),

          /// Continue Button
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: SizedBox(
              width: double.infinity,
              height: 54,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF86B7A4),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => VerifyOtpScreen()),
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text(
                      "Continue",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),

          /// Terms Text
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30),
            child: Text(
              "By continuing, you agree to GSM Partner Terms of Service",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
            ),
          ),
        ],
      ),
    );
  }
}
