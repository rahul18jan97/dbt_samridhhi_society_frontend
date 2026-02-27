// import 'dart:convert';
// import 'package:dbt_samridhhi_society/core/api/api_service.dart';
// import 'package:dbt_samridhhi_society/core/utils/session_manager.dart';
// import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
// import 'package:dbt_samridhhi_society/features/auth/login/login_screen.dart';
// import 'package:dbt_samridhhi_society/features/auth/widgets/banner_carousel.dart';
// import 'package:dbt_samridhhi_society/features/auth/widgets/dashboard_card.dart';
// import 'package:dbt_samridhhi_society/features/auth/widgets/wallet_balance.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/model/dashboard_item.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/model/rank_model.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/create_new_user.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/create_update_product.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/history_screen.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/lead_create_screen.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/lead_list_screen.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/lead_status_screen.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/my_member_screen.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/notification_screen.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/purchese_history_screen.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/transfer_coins.dart';
// import 'package:fl_chart/fl_chart.dart';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> {
//   late Future<List<dynamic>> bannerFuture;

//   String fullName = "";
//   String mobile = "";
//   String role = "";
//   bool login_status = false;

//   Map user = {};

//   final List<RankModel> ranks = [
//     RankModel(
//       title: "Group Leader",
//       members: 10,
//       icon: Icons.groups,
//       color: Colors.green,
//     ),
//     RankModel(
//       title: "Cluster Leader",
//       members: 100,
//       icon: Icons.hub,
//       color: Colors.teal,
//     ),
//     RankModel(
//       title: "Block Coordinator",
//       members: 1000,
//       icon: Icons.account_tree,
//       color: Colors.blue,
//     ),
//     RankModel(
//       title: "District Coordinator",
//       members: 10000,
//       icon: Icons.location_city,
//       color: Colors.indigo,
//     ),
//     RankModel(
//       title: "State Coordinator",
//       members: 100000,
//       icon: Icons.map,
//       color: Colors.deepPurple,
//     ),
//     RankModel(
//       title: "Regional Director",
//       members: 1000000,
//       icon: Icons.public,
//       color: Colors.orange,
//     ),
//     RankModel(
//       title: "National Director",
//       members: 10000000,
//       icon: Icons.flag,
//       color: Colors.red,
//     ),
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _checkLogin();
//     bannerFuture = ApiService.banners();
//     loadUser();
//     fetchAndStoreUserDetails();
//     print(
//       "User name for test ${UserSession.user['mobile_number']?.toString() ?? 'User'} 👋 Wallet: ${UserSession.user['wallet_balance'] ?? 0}",
//     );
//   }

//   void _checkLogin() async {
//     final loggedIn = await SessionManager.isLoggedIn();
//     login_status = loggedIn;
//     setState(() {});
//     // await Future.delayed(const Duration(seconds: 2));

//     // Navigator.pushReplacement(
//     //   context,
//     //   MaterialPageRoute(
//     //     builder: (_) =>
//     //         loggedIn ? const DashboardScreen() : const LoginScreen(),
//     //   ),
//     // );
//   }

//   Future<void> fetchAndStoreUserDetails() async {
//     try {
//       final mobile = UserSession.user['mobile_number'];
//       final res = await ApiService.getUserDetails(mobile);

//       if (res['success'] == true) {
//         final prefs = await SharedPreferences.getInstance();
//         await prefs.setString("user_master_data", jsonEncode(res));
//         await UserSession.loadUserDetails();
//         setState(() {
//           user = UserSession.userdetails ?? {};
//         });
//       }
//     } catch (e) {
//       debugPrint("User details fetch error: $e");
//     }
//   }

//   Future<void> loadUser() async {
//     final prefs = await SharedPreferences.getInstance();
//     String? data = prefs.getString("user_data");

//     if (data != null) {
//       final decoded = jsonDecode(data);
//       setState(() {
//         fullName = decoded["full_name"] ?? "";
//         mobile = decoded["mobile_number"] ?? "";
//         role = decoded["role"] ?? "";
//         user = UserSession.userdetails ?? {};
//       });
//     }
//   }

//   List<DashboardItem> getDashboardItems(BuildContext context) {
//     return [
//       DashboardItem(
//         icon: Icons.person_add_alt_1_rounded,
//         label: 'Create Member\nसदस्य बनाएं',
//         onTap: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (_) => const CreateUserScreen()),
//           );
//         },
//       ),
//       DashboardItem(
//         icon: Icons.groups_rounded,
//         label: 'My Members\nमेरे सदस्य',
//         onTap: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (_) => MyMembersScreen(
//                 supervisorMobile: UserSession.user['mobile_number'],
//               ),
//             ),
//           );
//         },
//       ),

//       DashboardItem(
//         icon: Icons.card_travel,
//         label: 'My Purchese\nमेरे खरीदारी',
//         onTap: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (_) => PurchaseHistoryScreen(
//                 employeeMobile: UserSession.user['mobile_number'],
//               ),
//             ),
//           );
//         },
//       ),
//       DashboardItem(
//         icon: Icons.shopping_cart_rounded,
//         label: 'Purchese by Team\nटीम द्वारा खरीदारी',
//         onTap: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (_) => MyMembersScreen(
//                 supervisorMobile: UserSession.user['mobile_number'],
//               ),
//             ),
//           );
//         },
//       ),
//       DashboardItem(
//         icon: Icons.add_box_outlined,
//         label: 'Create/Update Product\nउत्पाद बनाएं/अपडेट करें',
//         onTap: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (_) => CreateProductScreen()),
//           );
//         },
//       ),
//       DashboardItem(
//         icon: Icons.money_sharp,
//         label: 'Transfer Coin\nकॉइन स्थानांतरित करें',
//         onTap: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (_) => TransferCoinScreen()),
//           );
//         },
//       ),
//       DashboardItem(
//         icon: Icons.history,
//         label: 'View History',
//         onTap: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(
//               builder: (_) => HistoryScreen(
//                 mobileNumber: UserSession.user['mobile_number'],
//               ),
//             ),
//           );
//         },
//       ),
//       DashboardItem(
//         icon: Icons.card_travel,
//         label: 'Create Leads\nमेरे नेतृत्व',
//         onTap: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (_) => LeadCreateScreen()),
//           );
//         },
//       ),
//       DashboardItem(
//         icon: Icons.card_travel,
//         label: 'My Leads\nमेरे नेतृत्व',
//         onTap: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (_) => LeadStatusScreen()),
//           );
//         },
//       ),
//     ];
//   }

//   @override
//   Widget build(BuildContext context) {
//     final dashboardItems = getDashboardItems(context);
//     final int teamCount =
//         int.tryParse(user['total_team_purchase']?.toString() ?? '0') ?? 0;
//     final int totalMemberCount =
//         int.tryParse(user['total_self_purchase']?.toString() ?? '0') ?? 0;
//     final double maxY =
//         (teamCount > totalMemberCount ? teamCount : totalMemberCount)
//             .toDouble()
//             .clamp(10, double.infinity);
//     RankModel currentRank = ranks.first;

//     for (var rank in ranks) {
//       if (teamCount >= rank.members) {
//         currentRank = rank;
//       } else {
//         break;
//       }
//     }

//     return login_status == false
//         ? Scaffold(
//             appBar: AppBar(title: const Text("Login Required")),
//             body: Padding(
//               padding: const EdgeInsets.all(20),
//               child: Container(
//                 padding: const EdgeInsets.all(24),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(24),
//                   gradient: const LinearGradient(
//                     colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
//                     begin: Alignment.topLeft,
//                     end: Alignment.bottomRight,
//                   ),
//                   boxShadow: [
//                     BoxShadow(
//                       color: Colors.black.withOpacity(0.2),
//                       blurRadius: 20,
//                       spreadRadius: 2,
//                     ),
//                   ],
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     /// 🔒 ICON + TITLE
//                     Row(
//                       children: const [
//                         CircleAvatar(
//                           radius: 26,
//                           backgroundColor: Colors.white,
//                           child: Icon(
//                             Icons.lock_outline,
//                             color: Colors.deepPurple,
//                             size: 28,
//                           ),
//                         ),
//                         SizedBox(width: 15),
//                         Expanded(
//                           child: Text(
//                             "Login Required",
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 20,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),

//                     const SizedBox(height: 20),

//                     /// MESSAGE
//                     const Text(
//                       "You have not logged in.\n\n"
//                       "To use all the features of DBT Samridhhi Society, "
//                       "you must login first to this platform.\n\n"
//                       "If you are a new user, connect to the DBT Supervisor Team "
//                       "to become a member.",
//                       style: TextStyle(
//                         color: Colors.white,
//                         fontSize: 14,
//                         height: 1.6,
//                       ),
//                     ),
//                     const SizedBox(height: 25),
//                     Text('If you have any query feel free to connect below:'),
//                     const SizedBox(height: 25),

//                     /// CONTACT BUTTONS
//                     Row(
//                       children: [
//                         /// 📞 CALL BUTTON
//                         Expanded(
//                           child: ElevatedButton.icon(
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.white,
//                               foregroundColor: Colors.deepPurple,
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(14),
//                               ),
//                             ),
//                             icon: const Icon(Icons.call),
//                             label: const Text("Call Us"),
//                             onPressed: () async {
//                               final Uri callUri = Uri(
//                                 scheme: 'tel',
//                                 path: '6388090688',
//                               );
//                               // await launchUrl(callUri);
//                             },
//                           ),
//                         ),

//                         const SizedBox(width: 12),

//                         /// 📧 EMAIL BUTTON
//                         Expanded(
//                           child: ElevatedButton.icon(
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.white,
//                               foregroundColor: Colors.deepPurple,
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(14),
//                               ),
//                             ),
//                             icon: const Icon(Icons.email),
//                             label: const Text("Email Us"),
//                             onPressed: () async {
//                               final Uri emailUri = Uri(
//                                 scheme: 'mailto',
//                                 path: 'societydbt@gmail.com',
//                                 queryParameters: {
//                                   'subject':
//                                       'Support: DBT Samridhhi Society Create Account',
//                                   'body': 'Write your query here...',
//                                 },
//                               );
//                               // await launchUrl(emailUri);
//                             },
//                           ),
//                         ),
//                       ],
//                     ),

//                     const SizedBox(height: 20),

//                     /// FOOTER NOTE
//                     const Center(
//                       child: Text(
//                         "We're here to help you grow 🚀",
//                         style: TextStyle(
//                           color: Colors.white70,
//                           fontStyle: FontStyle.italic,
//                         ),
//                       ),
//                     ),
//                     ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: Colors.white,
//                         foregroundColor: Colors.deepPurple,
//                       ),
//                       onPressed: () {
//                         Navigator.pushReplacement(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => const LoginScreen(),
//                           ),
//                         );
//                       },
//                       child: Text('Click here to Login'),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           )
//         : Scaffold(
//             body: SafeArea(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     /// 🔹 HEADER
//                     Row(
//                       children: [
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text(
//                               "Welcome! $fullName",
//                               style: const TextStyle(
//                                 fontSize: 18,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                             Text(
//                               "Have a nice day! ${role.isNotEmpty ? "($role)" : ""}",
//                               style: const TextStyle(
//                                 fontSize: 12,
//                                 color: Colors.grey,
//                               ),
//                             ),
//                           ],
//                         ),
//                         const Spacer(),
//                         WalletBalanceCard(
//                           balance: UserSession.user['wallet_balance'] ?? '0',
//                         ),
//                         IconButton(
//                           icon: const Icon(Icons.notifications),
//                           onPressed: () {
//                             Navigator.push(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (_) => const NotificationScreen(),
//                               ),
//                             );
//                           },
//                         ),
//                       ],
//                     ),

//                     const SizedBox(height: 20),

//                     /// 🔹 BANNER
//                     BannerCarousel(bannerFuture: bannerFuture),

//                     const SizedBox(height: 20),

//                     /// 🔹 CURRENT RANK
//                     buildRankCard(currentRank, teamCount),

//                     const SizedBox(height: 30),

//                     /// 🔹 DASHBOARD GRID (FIXED)
//                     GridView.builder(
//                       itemCount: dashboardItems.length,
//                       shrinkWrap: true,
//                       physics: const NeverScrollableScrollPhysics(),
//                       gridDelegate:
//                           const SliverGridDelegateWithMaxCrossAxisExtent(
//                             maxCrossAxisExtent: 120,
//                             mainAxisSpacing: 8,
//                             crossAxisSpacing: 8,
//                             childAspectRatio: 1.05,
//                           ),
//                       itemBuilder: (context, index) {
//                         final item = dashboardItems[index];
//                         return CompactDashboardCard(
//                           icon: item.icon,
//                           label: item.label,
//                           onTap: item.onTap,
//                         );
//                       },
//                     ),

//                     const SizedBox(height: 30),

//                     /// 🔹 GROWTH STRUCTURE CHART
//                     const Text(
//                       "Growth Structure Chart",
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),

//                     const SizedBox(height: 20),

//                     SizedBox(
//                       height: 260,
//                       child: BarChart(
//                         BarChartData(
//                           maxY: 1,
//                           borderData: FlBorderData(show: false),
//                           titlesData: FlTitlesData(
//                             leftTitles: AxisTitles(
//                               sideTitles: SideTitles(showTitles: true),
//                             ),
//                             bottomTitles: AxisTitles(
//                               sideTitles: SideTitles(
//                                 showTitles: true,
//                                 getTitlesWidget: (value, meta) {
//                                   const labels = [
//                                     "GL",
//                                     "CL",
//                                     "BC",
//                                     "DC",
//                                     "SC",
//                                     "RD",
//                                     "ND",
//                                   ];
//                                   return Padding(
//                                     padding: const EdgeInsets.only(top: 8),
//                                     child: Text(
//                                       labels[value.toInt()],
//                                       style: const TextStyle(fontSize: 10),
//                                     ),
//                                   );
//                                 },
//                               ),
//                             ),
//                           ),
//                           barGroups: ranks.asMap().entries.map((entry) {
//                             final rank = entry.value;
//                             final ratio = (teamCount / rank.members).clamp(
//                               0.0,
//                               1.0,
//                             );

//                             return BarChartGroupData(
//                               x: entry.key,
//                               barRods: [
//                                 BarChartRodData(
//                                   toY: ratio,
//                                   width: 16,
//                                   borderRadius: BorderRadius.circular(6),
//                                   color: teamCount >= rank.members
//                                       ? rank.color
//                                       : rank.color.withOpacity(0.3),
//                                 ),
//                               ],
//                             );
//                           }).toList(),
//                         ),
//                       ),
//                     ),

//                     const SizedBox(height: 30),

//                     /// 🔹 MY GROWTH PROGRESS
//                     const Text(
//                       "My Growth Progress",
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),

//                     const SizedBox(height: 30),

//                     /// 🔹 GROWTH ANALYTICS
//                     const Text(
//                       "Growth Analytics",
//                       style: TextStyle(
//                         fontSize: 18,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),

//                     const SizedBox(height: 20),

//                     SizedBox(
//                       height: 300,
//                       child: LineChart(
//                         LineChartData(
//                           minX: 0,
//                           maxX: 4,
//                           minY: 0,
//                           maxY: maxY * 1.2,
//                           gridData: FlGridData(show: true),
//                           borderData: FlBorderData(show: false),
//                           titlesData: FlTitlesData(
//                             leftTitles: AxisTitles(
//                               sideTitles: SideTitles(showTitles: true),
//                             ),
//                             bottomTitles: AxisTitles(
//                               sideTitles: SideTitles(
//                                 showTitles: true,
//                                 getTitlesWidget: (value, meta) {
//                                   const labels = [
//                                     "Start",
//                                     "Phase 1",
//                                     "Phase 2",
//                                     "Phase 3",
//                                     "Now",
//                                   ];
//                                   return Padding(
//                                     padding: const EdgeInsets.only(top: 8),
//                                     child: Text(
//                                       labels[value.toInt()],
//                                       style: const TextStyle(fontSize: 10),
//                                     ),
//                                   );
//                                 },
//                               ),
//                             ),
//                           ),
//                           lineBarsData: [
//                             /// 🔵 TEAM PURCHASE
//                             LineChartBarData(
//                               isCurved: true,
//                               curveSmoothness: 0.35,
//                               color: Colors.blue,
//                               barWidth: 4,
//                               dotData: FlDotData(show: true),
//                               belowBarData: BarAreaData(
//                                 show: true,
//                                 gradient: LinearGradient(
//                                   colors: [
//                                     Colors.blue.withOpacity(0.4),
//                                     Colors.blue.withOpacity(0.05),
//                                   ],
//                                   begin: Alignment.topCenter,
//                                   end: Alignment.bottomCenter,
//                                 ),
//                               ),
//                               spots: [
//                                 const FlSpot(0, 0),
//                                 FlSpot(1, teamCount * 0.3),
//                                 FlSpot(2, teamCount * 0.5),
//                                 FlSpot(3, teamCount * 0.8),
//                                 FlSpot(4, teamCount.toDouble()),
//                               ],
//                             ),

//                             /// 🟢 TOTAL MEMBERS
//                             LineChartBarData(
//                               isCurved: true,
//                               curveSmoothness: 0.35,
//                               color: Colors.green,
//                               barWidth: 4,
//                               dotData: FlDotData(show: true),
//                               belowBarData: BarAreaData(
//                                 show: true,
//                                 gradient: LinearGradient(
//                                   colors: [
//                                     Colors.green.withOpacity(0.4),
//                                     Colors.green.withOpacity(0.05),
//                                   ],
//                                   begin: Alignment.topCenter,
//                                   end: Alignment.bottomCenter,
//                                 ),
//                               ),
//                               spots: [
//                                 const FlSpot(0, 0),
//                                 FlSpot(1, totalMemberCount * 0.25),
//                                 FlSpot(2, totalMemberCount * 0.6),
//                                 FlSpot(3, totalMemberCount * 0.85),
//                                 FlSpot(4, totalMemberCount.toDouble()),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),

//                     const SizedBox(height: 30),
//                   ],
//                 ),
//               ),
//             ),
//           );

//   }

//   Widget buildRankCard(RankModel currentRank, int teamCount) {
//     return Card(
//       elevation: 6,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
//       child: Container(
//         padding: const EdgeInsets.all(16),
//         decoration: BoxDecoration(
//           borderRadius: BorderRadius.circular(18),
//           gradient: LinearGradient(
//             colors: [
//               currentRank.color.withOpacity(0.2),
//               currentRank.color.withOpacity(0.05),
//             ],
//           ),
//         ),
//         child: Row(
//           children: [
//             Container(
//               height: 60,
//               width: 60,
//               decoration: BoxDecoration(
//                 color: currentRank.color.withOpacity(0.2),
//                 borderRadius: BorderRadius.circular(16),
//               ),
//               child: Icon(currentRank.icon, color: currentRank.color, size: 32),
//             ),
//             const SizedBox(width: 16),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     currentRank.title,
//                     style: TextStyle(
//                       fontSize: 18,
//                       fontWeight: FontWeight.bold,
//                       color: currentRank.color,
//                     ),
//                   ),
//                   const SizedBox(height: 6),
//                   Text(
//                     "Team Members: $teamCount",
//                     style: const TextStyle(fontWeight: FontWeight.w500),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
