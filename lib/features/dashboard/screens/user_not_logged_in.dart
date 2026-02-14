// import 'package:flutter/material.dart';

// class MyWidget extends StatelessWidget {
//   const MyWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: const EdgeInsets.all(20),
//       child: Container(
//         padding: const EdgeInsets.all(24),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(24),
//           gradient: const LinearGradient(
//             colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: Colors.black.withOpacity(0.2),
//               blurRadius: 20,
//               spreadRadius: 2,
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             /// 🔒 ICON + TITLE
//             Row(
//               children: const [
//                 CircleAvatar(
//                   radius: 26,
//                   backgroundColor: Colors.white,
//                   child: Icon(
//                     Icons.lock_outline,
//                     color: Colors.deepPurple,
//                     size: 28,
//                   ),
//                 ),
//                 SizedBox(width: 15),
//                 Expanded(
//                   child: Text(
//                     "Login Required",
//                     style: TextStyle(
//                       color: Colors.white,
//                       fontSize: 20,
//                       fontWeight: FontWeight.bold,
//                     ),
//                   ),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 20),

//             /// MESSAGE
//             const Text(
//               "You have not logged in.\n\n"
//               "To use all the features of DBT Samridhhi Society, "
//               "you must login first to this platform.\n\n"
//               "If you are a new user, connect to the DBT Supervisor Team "
//               "to become a member.",
//               style: TextStyle(color: Colors.white, fontSize: 14, height: 1.6),
//             ),

//             const SizedBox(height: 25),

//             /// CONTACT BUTTONS
//             Row(
//               children: [
//                 /// 📞 CALL BUTTON
//                 Expanded(
//                   child: ElevatedButton.icon(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.white,
//                       foregroundColor: Colors.deepPurple,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(14),
//                       ),
//                     ),
//                     icon: const Icon(Icons.call),
//                     label: const Text("Call Us"),
//                     onPressed: () async {
//                       final Uri callUri = Uri(
//                         scheme: 'tel',
//                         path: '6388090688',
//                       );
//                       // await launchUrl(callUri);
//                     },
//                   ),
//                 ),

//                 const SizedBox(width: 12),

//                 /// 📧 EMAIL BUTTON
//                 Expanded(
//                   child: ElevatedButton.icon(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: Colors.white,
//                       foregroundColor: Colors.deepPurple,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(14),
//                       ),
//                     ),
//                     icon: const Icon(Icons.email),
//                     label: const Text("Email Us"),
//                     onPressed: () async {
//                       final Uri emailUri = Uri(
//                         scheme: 'mailto',
//                         path: 'societydbt@gmail.com',
//                         queryParameters: {
//                           'subject':
//                               'Support: DBT Samridhhi Society Create Account',
//                           'body': 'Write your query here...',
//                         },
//                       );
//                       // await launchUrl(emailUri);
//                     },
//                   ),
//                 ),
//               ],
//             ),

//             const SizedBox(height: 20),

//             /// FOOTER NOTE
//             const Center(
//               child: Text(
//                 "We're here to help you grow 🚀",
//                 style: TextStyle(
//                   color: Colors.white70,
//                   fontStyle: FontStyle.italic,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
