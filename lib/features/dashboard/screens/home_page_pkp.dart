// import 'dart:convert';
// import 'package:dbt_samridhhi_society/core/api/api_service.dart';
// import 'package:dbt_samridhhi_society/core/utils/session_manager.dart';
// import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
// import 'package:dbt_samridhhi_society/features/auth/login/login_screen.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/widgets/banner_carousel.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/widgets/wallet_balance.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/model/dashboard_item.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/model/rank_model.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/create_new_user.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/create_update_product.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/history_screen.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/lead_create_screen.dart';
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
//   bool get isDark => Theme.of(context).brightness == Brightness.dark;

//   Color get cardColor => isDark ? const Color(0xFF1E1E1E) : Colors.white;
//   Color get bgColor =>
//       isDark ? const Color(0xFF121212) : const Color(0xFFF5F6FA);
//   Color get primaryBlue => const Color(0xFF0D47A1);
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
//       /// ================= MEMBER SECTION =================
//       DashboardItem(
//         icon: Icons.person_add_alt_1_rounded,
//         label: 'Create Member\nसदस्य बनाएं',
//         category: "member",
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
//         category: "member",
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
//         icon: Icons.money_sharp,
//         category: "member",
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
//         category: "member",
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

//       /// ================= SHOP / PURCHASE SECTION =================
//       DashboardItem(
//         icon: Icons.card_travel,
//         label: 'My Purchase\nमेरे खरीदारी',
//         category: "shop",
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
//         label: 'Purchase by Team\nटीम द्वारा खरीदारी',
//         category: "shop",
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
//         category: "shop",
//         onTap: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (_) => CreateProductScreen()),
//           );
//         },
//       ),

//       /// ================= WALLET / COIN SECTION =================
//       DashboardItem(
//         icon: Icons.money_sharp,
//         label: 'Transfer Coin\nकॉइन स्थानांतरित करें',
//         category: "wallet",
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
//         category: "wallet",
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

//       /// ================= LEADS SECTION =================
//       DashboardItem(
//         icon: Icons.trending_up,
//         label: 'Create Leads\nनेतृत्व बनाएं',
//         category: "leads",
//         onTap: () {
//           Navigator.push(
//             context,
//             MaterialPageRoute(builder: (_) => LeadCreateScreen()),
//           );
//         },
//       ),

//       DashboardItem(
//         icon: Icons.list_alt,
//         label: 'My Leads\nमेरे नेतृत्व',
//         category: "leads",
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
//     final theme = Theme.of(context);
//     // final isDark = theme.brightness == Brightness.dark;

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
//             backgroundColor: theme.scaffoldBackgroundColor,
//             body: SafeArea(
//               child: SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     /// 🔵 BLUE HEADER SECTION (PAYTM STYLE)
//                     Container(
//                       width: double.infinity,
//                       padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
//                       decoration: BoxDecoration(
//                         color: Color.fromARGB(255, 0, 46, 110),
//                         borderRadius: const BorderRadius.only(
//                           bottomLeft: Radius.circular(25),
//                           bottomRight: Radius.circular(25),
//                         ),
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           /// HEADER ROW
//                           Row(
//                             children: [
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       "Welcome! $fullName",
//                                       style: theme.textTheme.titleMedium
//                                           ?.copyWith(
//                                             color: Colors.white,
//                                             fontWeight: FontWeight.bold,
//                                           ),
//                                     ),
//                                     if (role.isNotEmpty)
//                                       Text(
//                                         role,
//                                         style: theme.textTheme.bodySmall
//                                             ?.copyWith(color: Colors.white70),
//                                       ),
//                                   ],
//                                 ),
//                               ),

//                               WalletBalanceCard(
//                                 balance:
//                                     UserSession.user['wallet_balance'] ?? '0',
//                               ),

//                               IconButton(
//                                 icon: const Icon(
//                                   Icons.notifications,
//                                   color: Colors.white,
//                                 ),
//                                 onPressed: () {
//                                   Navigator.push(
//                                     context,
//                                     MaterialPageRoute(
//                                       builder: (_) =>
//                                           const NotificationScreen(),
//                                     ),
//                                   );
//                                 },
//                               ),
//                             ],
//                           ),

//                           const SizedBox(height: 20),

//                           /// 🔹 Banner inside blue
//                           BannerCarousel(bannerFuture: bannerFuture),

//                           const SizedBox(height: 20),

//                           /// 🔹 Rank card inside blue
//                           buildRankCard(currentRank, teamCount),
//                         ],
//                       ),
//                     ),

//                     const SizedBox(height: 20),

//                     /// 🟢 MEMBER SECTION
//                     _buildSection(
//                       context,
//                       title: "Members",
//                       items: dashboardItems
//                           .where((e) => e.category == "member")
//                           .toList(),
//                     ),

//                     /// 🟡 SHOP & PRODUCT SECTION
//                     _buildSection(
//                       context,
//                       title: "Shop & Products",
//                       items: dashboardItems
//                           .where((e) => e.category == "shop")
//                           .toList(),
//                     ),

//                     /// 🔴 LEADS SECTION
//                     _buildSection(
//                       context,
//                       title: "Leads",
//                       items: dashboardItems
//                           .where((e) => e.category == "leads")
//                           .toList(),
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

//                     Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: SizedBox(
//                         height: 260,
//                         child: BarChart(
//                           BarChartData(
//                             maxY: 1,
//                             borderData: FlBorderData(show: false),
//                             titlesData: FlTitlesData(
//                               leftTitles: AxisTitles(
//                                 sideTitles: SideTitles(showTitles: true),
//                               ),
//                               bottomTitles: AxisTitles(
//                                 sideTitles: SideTitles(
//                                   showTitles: true,
//                                   getTitlesWidget: (value, meta) {
//                                     const labels = [
//                                       "GL",
//                                       "CL",
//                                       "BC",
//                                       "DC",
//                                       "SC",
//                                       "RD",
//                                       "ND",
//                                     ];
//                                     return Padding(
//                                       padding: const EdgeInsets.only(top: 8),
//                                       child: Text(
//                                         labels[value.toInt()],
//                                         style: const TextStyle(fontSize: 10),
//                                       ),
//                                     );
//                                   },
//                                 ),
//                               ),
//                             ),
//                             barGroups: ranks.asMap().entries.map((entry) {
//                               final rank = entry.value;
//                               final ratio = (teamCount / rank.members).clamp(
//                                 0.0,
//                                 1.0,
//                               );

//                               return BarChartGroupData(
//                                 x: entry.key,
//                                 barRods: [
//                                   BarChartRodData(
//                                     toY: ratio,
//                                     width: 16,
//                                     borderRadius: BorderRadius.circular(6),
//                                     color: teamCount >= rank.members
//                                         ? rank.color
//                                         : rank.color.withOpacity(0.3),
//                                   ),
//                                 ],
//                               );
//                             }).toList(),
//                           ),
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

//                     Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: SizedBox(
//                         height: 300,
//                         child: LineChart(
//                           LineChartData(
//                             minX: 0,
//                             maxX: 4,
//                             minY: 0,
//                             maxY: maxY * 1.2,
//                             gridData: FlGridData(show: true),
//                             borderData: FlBorderData(show: false),
//                             titlesData: FlTitlesData(
//                               leftTitles: AxisTitles(
//                                 sideTitles: SideTitles(showTitles: true),
//                               ),
//                               bottomTitles: AxisTitles(
//                                 sideTitles: SideTitles(
//                                   showTitles: true,
//                                   getTitlesWidget: (value, meta) {
//                                     const labels = [
//                                       "Start",
//                                       "Phase 1",
//                                       "Phase 2",
//                                       "Phase 3",
//                                       "Now",
//                                     ];
//                                     return Padding(
//                                       padding: const EdgeInsets.only(top: 8),
//                                       child: Text(
//                                         labels[value.toInt()],
//                                         style: const TextStyle(fontSize: 10),
//                                       ),
//                                     );
//                                   },
//                                 ),
//                               ),
//                             ),
//                             lineBarsData: [
//                               /// 🔵 TEAM PURCHASE
//                               LineChartBarData(
//                                 isCurved: true,
//                                 curveSmoothness: 0.35,
//                                 color: Colors.blue,
//                                 barWidth: 4,
//                                 dotData: FlDotData(show: true),
//                                 belowBarData: BarAreaData(
//                                   show: true,
//                                   gradient: LinearGradient(
//                                     colors: [
//                                       Colors.blue.withOpacity(0.4),
//                                       Colors.blue.withOpacity(0.05),
//                                     ],
//                                     begin: Alignment.topCenter,
//                                     end: Alignment.bottomCenter,
//                                   ),
//                                 ),
//                                 spots: [
//                                   const FlSpot(0, 0),
//                                   FlSpot(1, teamCount * 0.3),
//                                   FlSpot(2, teamCount * 0.5),
//                                   FlSpot(3, teamCount * 0.8),
//                                   FlSpot(4, teamCount.toDouble()),
//                                 ],
//                               ),

//                               /// 🟢 TOTAL MEMBERS
//                               LineChartBarData(
//                                 isCurved: true,
//                                 curveSmoothness: 0.35,
//                                 color: Colors.green,
//                                 barWidth: 4,
//                                 dotData: FlDotData(show: true),
//                                 belowBarData: BarAreaData(
//                                   show: true,
//                                   gradient: LinearGradient(
//                                     colors: [
//                                       Colors.green.withOpacity(0.4),
//                                       Colors.green.withOpacity(0.05),
//                                     ],
//                                     begin: Alignment.topCenter,
//                                     end: Alignment.bottomCenter,
//                                   ),
//                                 ),
//                                 spots: [
//                                   const FlSpot(0, 0),
//                                   FlSpot(1, totalMemberCount * 0.25),
//                                   FlSpot(2, totalMemberCount * 0.6),
//                                   FlSpot(3, totalMemberCount * 0.85),
//                                   FlSpot(4, totalMemberCount.toDouble()),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     ),

//                     //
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

//   Widget _buildSection(
//     BuildContext context, {
//     required String title,
//     required List items,
//   }) {
//     final theme = Theme.of(context);

//     return Container(
//       margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//         color: theme.cardColor,
//         borderRadius: BorderRadius.circular(18),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 8,
//             offset: const Offset(0, 4),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(
//             title,
//             style: theme.textTheme.titleMedium?.copyWith(
//               fontWeight: FontWeight.bold,
//             ),
//           ),

//           const SizedBox(height: 12),

//           GridView.builder(
//             itemCount: items.length,
//             shrinkWrap: true,
//             physics: const NeverScrollableScrollPhysics(),
//             gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: 3,
//               mainAxisSpacing: 14,
//               crossAxisSpacing: 14,
//               childAspectRatio: 0.9,
//             ),
//             itemBuilder: (context, index) {
//               final item = items[index];

//               return Material(
//                 color: Colors.transparent,
//                 child: InkWell(
//                   borderRadius: BorderRadius.circular(12),
//                   onTap: item.onTap,
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: [
//                       Icon(
//                         item.icon,
//                         color: theme.colorScheme.primary,
//                         size: 28,
//                       ),
//                       const SizedBox(height: 8),
//                       Text(
//                         item.label,
//                         textAlign: TextAlign.center,
//                         maxLines: 2,
//                         overflow: TextOverflow.ellipsis,
//                         style: theme.textTheme.bodySmall,
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }

// ============================================================
// DBT Samridhhi Society - Redesigned HomePage
// Drop this file into: lib/features/dashboard/screens/home_page.dart
// ============================================================
// import 'dart:convert';
// import 'package:dbt_samridhhi_society/core/api/api_service.dart';
// import 'package:dbt_samridhhi_society/core/utils/session_manager.dart';
// import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
// import 'package:dbt_samridhhi_society/features/auth/login/login_screen.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/widgets/banner_carousel.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/model/dashboard_item.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/model/rank_model.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/create_new_user.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/create_update_product.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/history_screen.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/lead_create_screen.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/lead_status_screen.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/my_member_screen.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/notification_screen.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/purchese_history_screen.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/transfer_coins.dart';
// import 'package:fl_chart/fl_chart.dart';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// // ─── DESIGN TOKENS ───────────────────────────────────────────
// class AppColors {
//   static const Color navy = Color(0xFF0A1E3D);
//   static const Color navyLight = Color(0xFF132D5E);
//   static const Color navyMedium = Color(0xFF1A3A6E);
//   static const Color gold = Color(0xFFE5A817);
//   static const Color goldLight = Color(0xFFFFF3D0);
//   static const Color surface = Color(0xFFF5F7FA);
//   static const Color cardWhite = Colors.white;
//   static const Color textPrimary = Color(0xFF1A1F36);
//   static const Color textSecondary = Color(0xFF6B7394);
//   static const Color textMuted = Color(0xFF9CA3BF);
//   static const Color success = Color(0xFF22A06B);
//   static const Color successLight = Color(0xFFE3FCF0);
//   static const Color info = Color(0xFF2E7DD1);
//   static const Color infoLight = Color(0xFFE4F0FF);
//   static const Color danger = Color(0xFFE5493A);
//   static const Color dangerLight = Color(0xFFFEECEB);
//   static const Color border = Color(0xFFE8ECF2);
//   static const Color divider = Color(0xFFF0F2F5);
// }

// class AppStyles {
//   static const double radiusSm = 10;
//   static const double radiusMd = 14;
//   static const double radiusLg = 18;
//   static const double radiusXl = 24;
//   static BoxShadow get cardShadow => BoxShadow(
//     color: Colors.black.withOpacity(0.04),
//     blurRadius: 12,
//     offset: const Offset(0, 2),
//   );
//   static BoxShadow get elevatedShadow => BoxShadow(
//     color: Colors.black.withOpacity(0.08),
//     blurRadius: 20,
//     offset: const Offset(0, 4),
//   );
//   static const TextStyle heading1 = TextStyle(
//     fontSize: 22,
//     fontWeight: FontWeight.w800,
//     color: AppColors.textPrimary,
//     letterSpacing: -0.5,
//   );
//   static const TextStyle heading2 = TextStyle(
//     fontSize: 17,
//     fontWeight: FontWeight.w700,
//     color: AppColors.textPrimary,
//     letterSpacing: -0.3,
//   );
//   static const TextStyle heading3 = TextStyle(
//     fontSize: 15,
//     fontWeight: FontWeight.w600,
//     color: AppColors.textPrimary,
//   );
//   static const TextStyle body = TextStyle(
//     fontSize: 14,
//     fontWeight: FontWeight.w400,
//     color: AppColors.textSecondary,
//   );
//   static const TextStyle caption = TextStyle(
//     fontSize: 12,
//     fontWeight: FontWeight.w500,
//     color: AppColors.textMuted,
//   );
//   static const TextStyle stat = TextStyle(
//     fontSize: 24,
//     fontWeight: FontWeight.w800,
//     color: AppColors.textPrimary,
//     letterSpacing: -0.5,
//   );
// }

// // ─── MAIN HOMEPAGE ───────────────────────────────────────────
// class HomePage extends StatefulWidget {
//   const HomePage({super.key});
//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
//   late Future<List<dynamic>> bannerFuture;
//   late AnimationController _fadeController;
//   late Animation<double> _fadeAnimation;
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
//       color: const Color(0xFF22A06B),
//     ),
//     RankModel(
//       title: "Cluster Leader",
//       members: 100,
//       icon: Icons.hub,
//       color: const Color(0xFF00897B),
//     ),
//     RankModel(
//       title: "Block Coordinator",
//       members: 1000,
//       icon: Icons.account_tree,
//       color: const Color(0xFF2E7DD1),
//     ),
//     RankModel(
//       title: "District Coordinator",
//       members: 10000,
//       icon: Icons.location_city,
//       color: const Color(0xFF5C6BC0),
//     ),
//     RankModel(
//       title: "State Coordinator",
//       members: 100000,
//       icon: Icons.map,
//       color: const Color(0xFF7E57C2),
//     ),
//     RankModel(
//       title: "Regional Director",
//       members: 1000000,
//       icon: Icons.public,
//       color: const Color(0xFFE5A817),
//     ),
//     RankModel(
//       title: "National Director",
//       members: 10000000,
//       icon: Icons.flag,
//       color: const Color(0xFFE5493A),
//     ),
//   ];
//   @override
//   void initState() {
//     super.initState();
//     _fadeController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 600),
//     );
//     _fadeAnimation = CurvedAnimation(
//       parent: _fadeController,
//       curve: Curves.easeOut,
//     );
//     _fadeController.forward();
//     _checkLogin();
//     bannerFuture = ApiService.banners();
//     loadUser();
//     fetchAndStoreUserDetails();
//   }

//   @override
//   void dispose() {
//     _fadeController.dispose();
//     super.dispose();
//   }

//   void _checkLogin() async {
//     final loggedIn = await SessionManager.isLoggedIn();
//     login_status = loggedIn;
//     setState(() {});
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
//       // MEMBER
//       DashboardItem(
//         icon: Icons.person_add_alt_1_rounded,
//         label: 'Create Member\nसदस्य बनाएं',
//         category: "member",
//         onTap: () => Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => const CreateUserScreen()),
//         ),
//       ),
//       DashboardItem(
//         icon: Icons.groups_rounded,
//         label: 'My Members\nमेरे सदस्य',
//         category: "member",
//         onTap: () => Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) => MyMembersScreen(
//               supervisorMobile: UserSession.user['mobile_number'],
//             ),
//           ),
//         ),
//       ),
//       DashboardItem(
//         icon: Icons.monetization_on_rounded,
//         label: 'Transfer Coin\nकॉइन ट्रांसफर',
//         category: "member",
//         onTap: () => Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => TransferCoinScreen()),
//         ),
//       ),
//       DashboardItem(
//         icon: Icons.history_rounded,
//         label: 'View History\nइतिहास देखें',
//         category: "member",
//         onTap: () => Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) =>
//                 HistoryScreen(mobileNumber: UserSession.user['mobile_number']),
//           ),
//         ),
//       ),
//       // SHOP
//       DashboardItem(
//         icon: Icons.shopping_bag_rounded,
//         label: 'My Purchase\nमेरी खरीदारी',
//         category: "shop",
//         onTap: () => Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) => PurchaseHistoryScreen(
//               employeeMobile: UserSession.user['mobile_number'],
//             ),
//           ),
//         ),
//       ),
//       DashboardItem(
//         icon: Icons.shopping_cart_rounded,
//         label: 'Team Purchase\nटीम की खरीदारी',
//         category: "shop",
//         onTap: () => Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) => MyMembersScreen(
//               supervisorMobile: UserSession.user['mobile_number'],
//             ),
//           ),
//         ),
//       ),
//       DashboardItem(
//         icon: Icons.add_box_rounded,
//         label: 'Create Product\nउत्पाद बनाएं',
//         category: "shop",
//         onTap: () => Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => CreateProductScreen()),
//         ),
//       ),
//       // LEADS
//       DashboardItem(
//         icon: Icons.trending_up_rounded,
//         label: 'Create Leads\nलीड बनाएं',
//         category: "leads",
//         onTap: () => Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => LeadCreateScreen()),
//         ),
//       ),
//       DashboardItem(
//         icon: Icons.checklist_rounded,
//         label: 'My Leads\nमेरे लीड',
//         category: "leads",
//         onTap: () => Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => LeadStatusScreen()),
//         ),
//       ),
//     ];
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (!login_status) return _buildLoginScreen(context);
//     return _buildDashboard(context);
//   }

//   // ─── LOGIN REQUIRED SCREEN ─────────────────────────────────
//   Widget _buildLoginScreen(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.surface,
//       body: SafeArea(
//         child: Center(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.all(24),
//             child: FadeTransition(
//               opacity: _fadeAnimation,
//               child: Container(
//                 padding: const EdgeInsets.all(28),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(AppStyles.radiusXl),
//                   color: AppColors.cardWhite,
//                   boxShadow: [AppStyles.elevatedShadow],
//                 ),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     // Icon
//                     Container(
//                       height: 72,
//                       width: 72,
//                       decoration: BoxDecoration(
//                         color: AppColors.navy.withOpacity(0.08),
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                       child: const Icon(
//                         Icons.lock_outline_rounded,
//                         color: AppColors.navy,
//                         size: 34,
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//                     const Text("Login Required", style: AppStyles.heading1),
//                     const SizedBox(height: 10),
//                     Text(
//                       "To use all features of DBT Samridhhi Society, please login first. If you're new, contact the DBT Supervisor Team to become a member.",
//                       style: AppStyles.body.copyWith(height: 1.6),
//                       textAlign: TextAlign.center,
//                     ),
//                     const SizedBox(height: 28),
//                     // Login Button
//                     SizedBox(
//                       width: double.infinity,
//                       height: 52,
//                       child: ElevatedButton(
//                         onPressed: () => Navigator.pushReplacement(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => const LoginScreen(),
//                           ),
//                         ),
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: AppColors.navy,
//                           foregroundColor: Colors.white,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(
//                               AppStyles.radiusMd,
//                             ),
//                           ),
//                           elevation: 0,
//                         ),
//                         child: const Text(
//                           "Login to Continue",
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 16),
//                     // Contact row
//                     Row(
//                       children: [
//                         Expanded(
//                           child: OutlinedButton.icon(
//                             onPressed: () {},
//                             icon: const Icon(Icons.call_rounded, size: 18),
//                             label: const Text("Call Us"),
//                             style: OutlinedButton.styleFrom(
//                               foregroundColor: AppColors.navy,
//                               side: const BorderSide(color: AppColors.border),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(
//                                   AppStyles.radiusSm,
//                                 ),
//                               ),
//                               padding: const EdgeInsets.symmetric(vertical: 12),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(width: 12),
//                         Expanded(
//                           child: OutlinedButton.icon(
//                             onPressed: () {},
//                             icon: const Icon(Icons.email_rounded, size: 18),
//                             label: const Text("Email Us"),
//                             style: OutlinedButton.styleFrom(
//                               foregroundColor: AppColors.navy,
//                               side: const BorderSide(color: AppColors.border),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(
//                                   AppStyles.radiusSm,
//                                 ),
//                               ),
//                               padding: const EdgeInsets.symmetric(vertical: 12),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 20),
//                     Text(
//                       "We're here to help you grow 🚀",
//                       style: AppStyles.caption.copyWith(
//                         fontStyle: FontStyle.italic,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   // ─── MAIN DASHBOARD ────────────────────────────────────────
//   Widget _buildDashboard(BuildContext context) {
//     final dashboardItems = getDashboardItems(context);
//     final int teamCount =
//         int.tryParse(user['total_team_purchase']?.toString() ?? '0') ?? 0;
//     final int selfPurchase =
//         int.tryParse(user['total_self_purchase']?.toString() ?? '0') ?? 0;
//     final double maxY = (teamCount > selfPurchase ? teamCount : selfPurchase)
//         .toDouble()
//         .clamp(10, double.infinity);
//     RankModel currentRank = ranks.first;
//     RankModel? nextRank;
//     for (int i = 0; i < ranks.length; i++) {
//       if (teamCount >= ranks[i].members) {
//         currentRank = ranks[i];
//         nextRank = (i + 1 < ranks.length) ? ranks[i + 1] : null;
//       } else {
//         nextRank ??= ranks[i];
//         break;
//       }
//     }
//     return Scaffold(
//       backgroundColor: AppColors.surface,
//       body: SafeArea(
//         child: FadeTransition(
//           opacity: _fadeAnimation,
//           child: CustomScrollView(
//             physics: const BouncingScrollPhysics(),
//             slivers: [
//               // ─── HEADER ──────────────────────────
//               SliverToBoxAdapter(child: _buildHeader(context)),
//               // ─── CONTENT ─────────────────────────
//               SliverPadding(
//                 padding: const EdgeInsets.fromLTRB(16, 0, 16, 30),
//                 sliver: SliverList(
//                   delegate: SliverChildListDelegate([
//                     const SizedBox(height: 20),
//                     // Stats Row
//                     _buildStatsRow(teamCount, selfPurchase),
//                     const SizedBox(height: 20),
//                     // Rank Card
//                     _buildRankCard(currentRank, nextRank, teamCount),
//                     const SizedBox(height: 20),
//                     // Banner
//                     BannerCarousel(bannerFuture: bannerFuture),
//                     const SizedBox(height: 24),
//                     // Members Section
//                     _buildSectionCard(
//                       title: "Members",
//                       subtitle: "सदस्य प्रबंधन",
//                       icon: Icons.groups_rounded,
//                       color: AppColors.info,
//                       items: dashboardItems
//                           .where((e) => e.category == "member")
//                           .toList(),
//                     ),
//                     const SizedBox(height: 16),
//                     // Shop Section
//                     _buildSectionCard(
//                       title: "Shop & Products",
//                       subtitle: "खरीदारी और उत्पाद",
//                       icon: Icons.storefront_rounded,
//                       color: AppColors.gold,
//                       items: dashboardItems
//                           .where((e) => e.category == "shop")
//                           .toList(),
//                     ),
//                     const SizedBox(height: 16),
//                     // Leads Section
//                     _buildSectionCard(
//                       title: "Leads",
//                       subtitle: "लीड प्रबंधन",
//                       icon: Icons.trending_up_rounded,
//                       color: AppColors.success,
//                       items: dashboardItems
//                           .where((e) => e.category == "leads")
//                           .toList(),
//                     ),
//                     const SizedBox(height: 24),
//                     // Growth Structure Chart
//                     _buildChartCard(
//                       title: "Growth Structure",
//                       child: _buildBarChart(teamCount),
//                     ),
//                     const SizedBox(height: 16),
//                     // Growth Analytics Chart
//                     _buildChartCard(
//                       title: "Growth Analytics",
//                       child: _buildLineChart(teamCount, selfPurchase, maxY),
//                     ),
//                   ]),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // ─── HEADER WIDGET ─────────────────────────────────────────
//   Widget _buildHeader(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           colors: [AppColors.navy, AppColors.navyMedium],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.only(
//           bottomLeft: Radius.circular(28),
//           bottomRight: Radius.circular(28),
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Top row
//           Row(
//             children: [
//               // Avatar
//               Container(
//                 height: 46,
//                 width: 46,
//                 decoration: BoxDecoration(
//                   color: AppColors.gold.withOpacity(0.2),
//                   borderRadius: BorderRadius.circular(14),
//                 ),
//                 child: Center(
//                   child: Text(
//                     fullName.isNotEmpty ? fullName[0].toUpperCase() : "U",
//                     style: const TextStyle(
//                       color: AppColors.gold,
//                       fontSize: 20,
//                       fontWeight: FontWeight.w800,
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 12),
//               // Name & Role
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "Welcome, $fullName 👋",
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 16,
//                         fontWeight: FontWeight.w700,
//                         letterSpacing: -0.3,
//                       ),
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                     if (role.isNotEmpty)
//                       Text(
//                         role,
//                         style: TextStyle(
//                           color: Colors.white.withOpacity(0.65),
//                           fontSize: 13,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                   ],
//                 ),
//               ),
//               // Notification
//               _buildHeaderIcon(Icons.notifications_rounded, () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (_) => const NotificationScreen()),
//                 );
//               }, badgeCount: 3),
//             ],
//           ),
//           const SizedBox(height: 18),
//           // Wallet Card
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.1),
//               borderRadius: BorderRadius.circular(AppStyles.radiusMd),
//               border: Border.all(color: Colors.white.withOpacity(0.12)),
//             ),
//             child: Row(
//               children: [
//                 Container(
//                   height: 40,
//                   width: 40,
//                   decoration: BoxDecoration(
//                     color: AppColors.gold.withOpacity(0.2),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: const Icon(
//                     Icons.account_balance_wallet_rounded,
//                     color: AppColors.gold,
//                     size: 22,
//                   ),
//                 ),
//                 const SizedBox(width: 12),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "Wallet Balance",
//                       style: TextStyle(
//                         color: Colors.white.withOpacity(0.6),
//                         fontSize: 11,
//                         fontWeight: FontWeight.w600,
//                         letterSpacing: 0.5,
//                       ),
//                     ),
//                     const SizedBox(height: 2),
//                     Text(
//                       "₹${UserSession.user['wallet_balance'] ?? '0'}",
//                       style: const TextStyle(
//                         color: AppColors.gold,
//                         fontSize: 22,
//                         fontWeight: FontWeight.w800,
//                         letterSpacing: -0.5,
//                       ),
//                     ),
//                   ],
//                 ),
//                 const Spacer(),
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 14,
//                     vertical: 8,
//                   ),
//                   decoration: BoxDecoration(
//                     color: AppColors.gold,
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: const Text(
//                     "Top Up",
//                     style: TextStyle(
//                       color: AppColors.navy,
//                       fontSize: 13,
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildHeaderIcon(
//     IconData icon,
//     VoidCallback onTap, {
//     int badgeCount = 0,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Stack(
//         children: [
//           Container(
//             height: 42,
//             width: 42,
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.1),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Icon(icon, color: Colors.white, size: 22),
//           ),
//           if (badgeCount > 0)
//             Positioned(
//               right: 0,
//               top: 0,
//               child: Container(
//                 height: 18,
//                 width: 18,
//                 decoration: BoxDecoration(
//                   color: AppColors.danger,
//                   borderRadius: BorderRadius.circular(9),
//                   border: Border.all(color: AppColors.navy, width: 1.5),
//                 ),
//                 child: Center(
//                   child: Text(
//                     "$badgeCount",
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 10,
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//         ],
//       ),
//     );
//   }

//   // ─── STATS ROW ─────────────────────────────────────────────
//   Widget _buildStatsRow(int teamCount, int selfPurchase) {
//     return Row(
//       children: [
//         Expanded(
//           child: _buildStatChip(
//             "Team Members",
//             teamCount.toString(),
//             Icons.groups_rounded,
//             AppColors.info,
//             AppColors.infoLight,
//           ),
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: _buildStatChip(
//             "Self Purchase",
//             "₹$selfPurchase",
//             Icons.shopping_bag_rounded,
//             AppColors.success,
//             AppColors.successLight,
//           ),
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: _buildStatChip(
//             "Team Purchase",
//             "₹$teamCount",
//             Icons.shopping_cart_rounded,
//             AppColors.gold,
//             AppColors.goldLight,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildStatChip(
//     String label,
//     String value,
//     IconData icon,
//     Color color,
//     Color bgColor,
//   ) {
//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: AppColors.cardWhite,
//         borderRadius: BorderRadius.circular(AppStyles.radiusMd),
//         boxShadow: [AppStyles.cardShadow],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             height: 34,
//             width: 34,
//             decoration: BoxDecoration(
//               color: bgColor,
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Icon(icon, color: color, size: 18),
//           ),
//           const SizedBox(height: 10),
//           Text(
//             value,
//             style: TextStyle(
//               fontSize: 17,
//               fontWeight: FontWeight.w800,
//               color: AppColors.textPrimary,
//               letterSpacing: -0.3,
//             ),
//           ),
//           const SizedBox(height: 2),
//           Text(
//             label,
//             style: AppStyles.caption.copyWith(fontSize: 11),
//             maxLines: 1,
//             overflow: TextOverflow.ellipsis,
//           ),
//         ],
//       ),
//     );
//   }

//   // ─── RANK CARD ─────────────────────────────────────────────
//   Widget _buildRankCard(
//     RankModel currentRank,
//     RankModel? nextRank,
//     int teamCount,
//   ) {
//     double progress = 0;
//     if (nextRank != null) {
//       progress =
//           ((teamCount - currentRank.members) /
//                   (nextRank.members - currentRank.members))
//               .clamp(0.0, 1.0);
//     } else {
//       progress = 1.0;
//     }
//     return Container(
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         color: AppColors.cardWhite,
//         borderRadius: BorderRadius.circular(AppStyles.radiusLg),
//         boxShadow: [AppStyles.cardShadow],
//         border: Border.all(color: currentRank.color.withOpacity(0.2)),
//       ),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               Container(
//                 height: 56,
//                 width: 56,
//                 decoration: BoxDecoration(
//                   color: currentRank.color.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//                 child: Icon(
//                   currentRank.icon,
//                   color: currentRank.color,
//                   size: 28,
//                 ),
//               ),
//               const SizedBox(width: 14),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "CURRENT RANK",
//                       style: AppStyles.caption.copyWith(
//                         fontSize: 10,
//                         letterSpacing: 1.2,
//                         fontWeight: FontWeight.w700,
//                       ),
//                     ),
//                     const SizedBox(height: 2),
//                     Text(
//                       currentRank.title,
//                       style: TextStyle(
//                         fontSize: 19,
//                         fontWeight: FontWeight.w800,
//                         color: currentRank.color,
//                         letterSpacing: -0.3,
//                       ),
//                     ),
//                     Text(
//                       "$teamCount team members",
//                       style: AppStyles.body.copyWith(fontSize: 13),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           if (nextRank != null) ...[
//             const SizedBox(height: 16),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text("Progress to ${nextRank.title}", style: AppStyles.caption),
//                 Text(
//                   "${(progress * 100).toStringAsFixed(0)}%",
//                   style: AppStyles.caption.copyWith(
//                     fontWeight: FontWeight.w700,
//                     color: currentRank.color,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 8),
//             ClipRRect(
//               borderRadius: BorderRadius.circular(6),
//               child: LinearProgressIndicator(
//                 value: progress,
//                 minHeight: 8,
//                 backgroundColor: currentRank.color.withOpacity(0.1),
//                 valueColor: AlwaysStoppedAnimation(currentRank.color),
//               ),
//             ),
//             const SizedBox(height: 6),
//             Text(
//               "${(nextRank.members - teamCount)} more members needed",
//               style: AppStyles.caption.copyWith(fontSize: 11),
//             ),
//           ],
//         ],
//       ),
//     );
//   }

//   // ─── SECTION CARD ──────────────────────────────────────────
//   Widget _buildSectionCard({
//     required String title,
//     required String subtitle,
//     required IconData icon,
//     required Color color,
//     required List items,
//   }) {
//     return Container(
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         color: AppColors.cardWhite,
//         borderRadius: BorderRadius.circular(AppStyles.radiusLg),
//         boxShadow: [AppStyles.cardShadow],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Section header
//           Row(
//             children: [
//               Container(
//                 height: 36,
//                 width: 36,
//                 decoration: BoxDecoration(
//                   color: color.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: Icon(icon, color: color, size: 20),
//               ),
//               const SizedBox(width: 12),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(title, style: AppStyles.heading2),
//                   Text(
//                     subtitle,
//                     style: AppStyles.caption.copyWith(fontSize: 11),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//           const SizedBox(height: 16),
//           // Grid
//           GridView.builder(
//             itemCount: items.length,
//             shrinkWrap: true,
//             physics: const NeverScrollableScrollPhysics(),
//             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: items.length <= 2 ? 2 : 3,
//               mainAxisSpacing: 12,
//               crossAxisSpacing: 12,
//               childAspectRatio: 0.95,
//             ),
//             itemBuilder: (context, index) {
//               final item = items[index];
//               return Material(
//                 color: Colors.transparent,
//                 child: InkWell(
//                   borderRadius: BorderRadius.circular(AppStyles.radiusMd),
//                   onTap: item.onTap,
//                   child: Container(
//                     decoration: BoxDecoration(
//                       color: AppColors.surface,
//                       borderRadius: BorderRadius.circular(AppStyles.radiusMd),
//                       border: Border.all(color: AppColors.border),
//                     ),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Container(
//                           height: 42,
//                           width: 42,
//                           decoration: BoxDecoration(
//                             color: color.withOpacity(0.1),
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: Icon(item.icon, color: color, size: 22),
//                         ),
//                         const SizedBox(height: 8),
//                         Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 4),
//                           child: Text(
//                             item.label,
//                             textAlign: TextAlign.center,
//                             maxLines: 2,
//                             overflow: TextOverflow.ellipsis,
//                             style: const TextStyle(
//                               fontSize: 11,
//                               fontWeight: FontWeight.w600,
//                               color: AppColors.textPrimary,
//                               height: 1.3,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }

//   // ─── CHART CARD ────────────────────────────────────────────
//   Widget _buildChartCard({required String title, required Widget child}) {
//     return Container(
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         color: AppColors.cardWhite,
//         borderRadius: BorderRadius.circular(AppStyles.radiusLg),
//         boxShadow: [AppStyles.cardShadow],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(title, style: AppStyles.heading2),
//           const SizedBox(height: 16),
//           SizedBox(height: 240, child: child),
//         ],
//       ),
//     );
//   }

//   // ─── BAR CHART ─────────────────────────────────────────────
//   Widget _buildBarChart(int teamCount) {
//     return BarChart(
//       BarChartData(
//         maxY: 1,
//         borderData: FlBorderData(show: false),
//         gridData: FlGridData(
//           show: true,
//           drawVerticalLine: false,
//           getDrawingHorizontalLine: (value) =>
//               FlLine(color: AppColors.divider, strokeWidth: 1),
//         ),
//         titlesData: FlTitlesData(
//           leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
//           rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
//           topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
//           bottomTitles: AxisTitles(
//             sideTitles: SideTitles(
//               showTitles: true,
//               getTitlesWidget: (value, meta) {
//                 const labels = ["GL", "CL", "BC", "DC", "SC", "RD", "ND"];
//                 if (value.toInt() >= labels.length) return const SizedBox();
//                 return Padding(
//                   padding: const EdgeInsets.only(top: 8),
//                   child: Text(
//                     labels[value.toInt()],
//                     style: AppStyles.caption.copyWith(fontSize: 10),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ),
//         barGroups: ranks.asMap().entries.map((entry) {
//           final rank = entry.value;
//           final ratio = (teamCount / rank.members).clamp(0.0, 1.0);
//           final achieved = teamCount >= rank.members;
//           return BarChartGroupData(
//             x: entry.key,
//             barRods: [
//               BarChartRodData(
//                 toY: ratio < 0.02 ? 0.02 : ratio,
//                 width: 22,
//                 borderRadius: const BorderRadius.vertical(
//                   top: Radius.circular(8),
//                 ),
//                 gradient: achieved
//                     ? LinearGradient(
//                         colors: [rank.color, rank.color.withOpacity(0.7)],
//                         begin: Alignment.bottomCenter,
//                         end: Alignment.topCenter,
//                       )
//                     : null,
//                 color: achieved ? null : rank.color.withOpacity(0.15),
//               ),
//             ],
//           );
//         }).toList(),
//       ),
//     );
//   }

//   // ─── LINE CHART ────────────────────────────────────────────
//   Widget _buildLineChart(int teamCount, int selfPurchase, double maxY) {
//     return LineChart(
//       LineChartData(
//         minX: 0,
//         maxX: 4,
//         minY: 0,
//         maxY: maxY * 1.2,
//         gridData: FlGridData(
//           show: true,
//           drawVerticalLine: false,
//           getDrawingHorizontalLine: (value) =>
//               FlLine(color: AppColors.divider, strokeWidth: 1),
//         ),
//         borderData: FlBorderData(show: false),
//         titlesData: FlTitlesData(
//           leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
//           rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
//           topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
//           bottomTitles: AxisTitles(
//             sideTitles: SideTitles(
//               showTitles: true,
//               getTitlesWidget: (value, meta) {
//                 const labels = [
//                   "Start",
//                   "Phase 1",
//                   "Phase 2",
//                   "Phase 3",
//                   "Now",
//                 ];
//                 if (value.toInt() >= labels.length) return const SizedBox();
//                 return Padding(
//                   padding: const EdgeInsets.only(top: 8),
//                   child: Text(
//                     labels[value.toInt()],
//                     style: AppStyles.caption.copyWith(fontSize: 10),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ),
//         lineBarsData: [
//           // Team Purchase
//           LineChartBarData(
//             isCurved: true,
//             curveSmoothness: 0.35,
//             color: AppColors.info,
//             barWidth: 3,
//             isStrokeCapRound: true,
//             dotData: FlDotData(
//               show: true,
//               getDotPainter: (spot, __, ___, ____) => FlDotCirclePainter(
//                 radius: 4,
//                 color: AppColors.info,
//                 strokeWidth: 2,
//                 strokeColor: Colors.white,
//               ),
//             ),
//             belowBarData: BarAreaData(
//               show: true,
//               gradient: LinearGradient(
//                 colors: [
//                   AppColors.info.withOpacity(0.25),
//                   AppColors.info.withOpacity(0.0),
//                 ],
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//               ),
//             ),
//             spots: [
//               const FlSpot(0, 0),
//               FlSpot(1, teamCount * 0.3),
//               FlSpot(2, teamCount * 0.5),
//               FlSpot(3, teamCount * 0.8),
//               FlSpot(4, teamCount.toDouble()),
//             ],
//           ),
//           // Self Purchase
//           LineChartBarData(
//             isCurved: true,
//             curveSmoothness: 0.35,
//             color: AppColors.success,
//             barWidth: 3,
//             isStrokeCapRound: true,
//             dotData: FlDotData(
//               show: true,
//               getDotPainter: (spot, __, ___, ____) => FlDotCirclePainter(
//                 radius: 4,
//                 color: AppColors.success,
//                 strokeWidth: 2,
//                 strokeColor: Colors.white,
//               ),
//             ),
//             belowBarData: BarAreaData(
//               show: true,
//               gradient: LinearGradient(
//                 colors: [
//                   AppColors.success.withOpacity(0.25),
//                   AppColors.success.withOpacity(0.0),
//                 ],
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//               ),
//             ),
//             spots: [
//               const FlSpot(0, 0),
//               FlSpot(1, selfPurchase * 0.25),
//               FlSpot(2, selfPurchase * 0.6),
//               FlSpot(3, selfPurchase * 0.85),
//               FlSpot(4, selfPurchase.toDouble()),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
// import 'dart:convert';
// import 'package:dbt_samridhhi_society/core/api/api_service.dart';
// import 'package:dbt_samridhhi_society/core/utils/session_manager.dart';
// import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
// import 'package:dbt_samridhhi_society/features/auth/login/login_screen.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/widgets/banner_carousel.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/model/dashboard_item.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/model/rank_model.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/create_new_user.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/create_update_product.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/history_screen.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/lead_create_screen.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/lead_status_screen.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/my_member_screen.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/notification_screen.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/purchese_history_screen.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/transfer_coins.dart';
// import 'package:fl_chart/fl_chart.dart';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// // ═══════════════════════════════════════════════════════════════
// // DESIGN TOKENS
// // ═══════════════════════════════════════════════════════════════
// class AppColors {
//   static const Color navy = Color(0xFF0A1E3D);
//   static const Color navyLight = Color(0xFF132D5E);
//   static const Color navyMedium = Color(0xFF1A3A6E);
//   static const Color gold = Color(0xFFE5A817);
//   static const Color goldLight = Color(0xFFFFF3D0);
//   static const Color surface = Color(0xFFF5F7FA);
//   static const Color cardWhite = Colors.white;
//   static const Color textPrimary = Color(0xFF1A1F36);
//   static const Color textSecondary = Color(0xFF6B7394);
//   static const Color textMuted = Color(0xFF9CA3BF);
//   static const Color success = Color(0xFF22A06B);
//   static const Color successLight = Color(0xFFE3FCF0);
//   static const Color info = Color(0xFF2E7DD1);
//   static const Color infoLight = Color(0xFFE4F0FF);
//   static const Color danger = Color(0xFFE5493A);
//   static const Color dangerLight = Color(0xFFFEECEB);
//   static const Color border = Color(0xFFE8ECF2);
//   static const Color divider = Color(0xFFF0F2F5);
// }

// class AppStyles {
//   static const double radiusSm = 10;
//   static const double radiusMd = 14;
//   static const double radiusLg = 18;
//   static const double radiusXl = 24;

//   static BoxShadow get cardShadow => BoxShadow(
//     color: Colors.black.withOpacity(0.04),
//     blurRadius: 12,
//     offset: const Offset(0, 2),
//   );

//   static BoxShadow get elevatedShadow => BoxShadow(
//     color: Colors.black.withOpacity(0.08),
//     blurRadius: 20,
//     offset: const Offset(0, 4),
//   );

//   static const TextStyle heading1 = TextStyle(
//     fontSize: 22,
//     fontWeight: FontWeight.w800,
//     color: AppColors.textPrimary,
//     letterSpacing: -0.5,
//   );

//   static const TextStyle heading2 = TextStyle(
//     fontSize: 17,
//     fontWeight: FontWeight.w700,
//     color: AppColors.textPrimary,
//     letterSpacing: -0.3,
//   );

//   static const TextStyle heading3 = TextStyle(
//     fontSize: 15,
//     fontWeight: FontWeight.w600,
//     color: AppColors.textPrimary,
//   );

//   static const TextStyle body = TextStyle(
//     fontSize: 14,
//     fontWeight: FontWeight.w400,
//     color: AppColors.textSecondary,
//   );

//   static const TextStyle caption = TextStyle(
//     fontSize: 12,
//     fontWeight: FontWeight.w500,
//     color: AppColors.textMuted,
//   );

//   static const TextStyle stat = TextStyle(
//     fontSize: 24,
//     fontWeight: FontWeight.w800,
//     color: AppColors.textPrimary,
//     letterSpacing: -0.5,
//   );
// }

// // ═══════════════════════════════════════════════════════════════
// // COIN ICON WIDGET (replaces rupee with coin)
// // ═══════════════════════════════════════════════════════════════
// class CoinBadge extends StatelessWidget {
//   final double size;
//   const CoinBadge({super.key, this.size = 28});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: size,
//       height: size,
//       decoration: BoxDecoration(
//         shape: BoxShape.circle,
//         gradient: const LinearGradient(
//           colors: [AppColors.gold, Color(0xFFA67A20)],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: AppColors.gold.withOpacity(0.3),
//             blurRadius: 8,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: Icon(
//         Icons.monetization_on_rounded,
//         size: size * 0.6,
//         color: Colors.white,
//       ),
//     );
//   }
// }

// // ═══════════════════════════════════════════════════════════════
// // MAIN HOMEPAGE
// // ═══════════════════════════════════════════════════════════════
// class HomePage extends StatefulWidget {
//   const HomePage({super.key});

//   @override
//   State<HomePage> createState() => _HomePageState();
// }

// class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
//   late Future<List<dynamic>> bannerFuture;
//   late AnimationController _fadeController;
//   late Animation<double> _fadeAnimation;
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
//       color: const Color(0xFF22A06B),
//     ),
//     RankModel(
//       title: "Cluster Leader",
//       members: 100,
//       icon: Icons.hub,
//       color: const Color(0xFF00897B),
//     ),
//     RankModel(
//       title: "Block Coordinator",
//       members: 1000,
//       icon: Icons.account_tree,
//       color: const Color(0xFF2E7DD1),
//     ),
//     RankModel(
//       title: "District Coordinator",
//       members: 10000,
//       icon: Icons.location_city,
//       color: const Color(0xFF5C6BC0),
//     ),
//     RankModel(
//       title: "State Coordinator",
//       members: 100000,
//       icon: Icons.map,
//       color: const Color(0xFF7E57C2),
//     ),
//     RankModel(
//       title: "Regional Director",
//       members: 1000000,
//       icon: Icons.public,
//       color: const Color(0xFFE5A817),
//     ),
//     RankModel(
//       title: "National Director",
//       members: 10000000,
//       icon: Icons.flag,
//       color: const Color(0xFFE5493A),
//     ),
//   ];

//   @override
//   void initState() {
//     super.initState();
//     _fadeController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 600),
//     );
//     _fadeAnimation = CurvedAnimation(
//       parent: _fadeController,
//       curve: Curves.easeOut,
//     );
//     _fadeController.forward();
//     _checkLogin();
//     bannerFuture = ApiService.banners();
//     loadUser();
//     fetchAndStoreUserDetails();
//   }

//   @override
//   void dispose() {
//     _fadeController.dispose();
//     super.dispose();
//   }

//   void _checkLogin() async {
//     final loggedIn = await SessionManager.isLoggedIn();
//     login_status = loggedIn;
//     setState(() {});
//   }

//   Future<void> fetchAndStoreUserDetails() async {
//     try {
//       final mobile = UserSession.user['mobile_number'];
//       print("Fetching details for mobile: $mobile");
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
//       // MEMBER
//       DashboardItem(
//         icon: Icons.person_add_alt_1_rounded,
//         label: 'Create Member\nसदस्य बनाएं',
//         category: "member",
//         onTap: () => Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => const CreateUserScreen()),
//         ),
//       ),
//       DashboardItem(
//         icon: Icons.groups_rounded,
//         label: 'My Members\nमेरे सदस्य',
//         category: "member",
//         onTap: () => Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) => MyMembersScreen(
//               supervisorMobile: UserSession.user['mobile_number'],
//             ),
//           ),
//         ),
//       ),
//       DashboardItem(
//         icon: Icons.monetization_on_rounded,
//         label: 'Transfer Coin\nकॉइन ट्रांसफर',
//         category: "member",
//         onTap: () => Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => TransferCoinScreen()),
//         ),
//       ),
//       DashboardItem(
//         icon: Icons.history_rounded,
//         label: 'View History\nइतिहास देखें',
//         category: "member",
//         onTap: () => Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) =>
//                 HistoryScreen(mobileNumber: UserSession.user['mobile_number']),
//           ),
//         ),
//       ),
//       // SHOP
//       DashboardItem(
//         icon: Icons.shopping_bag_rounded,
//         label: 'My Purchase\nमेरी खरीदारी',
//         category: "shop",
//         onTap: () => Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) => PurchaseHistoryScreen(
//               employeeMobile: UserSession.user['mobile_number'],
//             ),
//           ),
//         ),
//       ),
//       DashboardItem(
//         icon: Icons.shopping_cart_rounded,
//         label: 'Team Purchase\nटीम की खरीदारी',
//         category: "shop",
//         onTap: () => Navigator.push(
//           context,
//           MaterialPageRoute(
//             builder: (_) => MyMembersScreen(
//               supervisorMobile: UserSession.user['mobile_number'],
//             ),
//           ),
//         ),
//       ),
//       DashboardItem(
//         icon: Icons.add_box_rounded,
//         label: 'Create Product\nउत्पाद बनाएं',
//         category: "shop",
//         onTap: () => Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => CreateProductScreen()),
//         ),
//       ),
//       // LEADS
//       DashboardItem(
//         icon: Icons.trending_up_rounded,
//         label: 'Create Leads\nलीड बनाएं',
//         category: "leads",
//         onTap: () => Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => LeadCreateScreen()),
//         ),
//       ),
//       DashboardItem(
//         icon: Icons.checklist_rounded,
//         label: 'My Leads\nमेरे लीड',
//         category: "leads",
//         onTap: () => Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => LeadStatusScreen()),
//         ),
//       ),
//     ];
//   }

//   // ═══════════════════════════════════════════════════════════
//   // BUILD
//   // ═══════════════════════════════════════════════════════════
//   @override
//   Widget build(BuildContext context) {
//     if (!login_status) return _buildLoginScreen(context);
//     return _buildDashboard(context);
//   }

//   // ─── LOGIN REQUIRED SCREEN ─────────────────────────────────
//   Widget _buildLoginScreen(BuildContext context) {
//     return Scaffold(
//       backgroundColor: AppColors.surface,
//       body: SafeArea(
//         child: Center(
//           child: SingleChildScrollView(
//             padding: const EdgeInsets.all(24),
//             child: FadeTransition(
//               opacity: _fadeAnimation,
//               child: Container(
//                 padding: const EdgeInsets.all(28),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(AppStyles.radiusXl),
//                   color: AppColors.cardWhite,
//                   boxShadow: [AppStyles.elevatedShadow],
//                 ),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     // Lock Icon
//                     Container(
//                       height: 72,
//                       width: 72,
//                       decoration: BoxDecoration(
//                         color: AppColors.navy.withOpacity(0.08),
//                         borderRadius: BorderRadius.circular(20),
//                       ),
//                       child: const Icon(
//                         Icons.lock_outline_rounded,
//                         color: AppColors.navy,
//                         size: 34,
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//                     const Text("Login Required", style: AppStyles.heading1),
//                     const SizedBox(height: 10),
//                     Text(
//                       "To use all features of DBT Samridhhi Society, please login first. "
//                       "If you're new, contact the DBT Supervisor Team to become a member.",
//                       style: AppStyles.body.copyWith(height: 1.6),
//                       textAlign: TextAlign.center,
//                     ),
//                     const SizedBox(height: 28),
//                     // Login Button
//                     SizedBox(
//                       width: double.infinity,
//                       height: 52,
//                       child: ElevatedButton(
//                         onPressed: () => Navigator.pushReplacement(
//                           context,
//                           MaterialPageRoute(
//                             builder: (_) => const LoginScreen(),
//                           ),
//                         ),
//                         style: ElevatedButton.styleFrom(
//                           backgroundColor: AppColors.navy,
//                           foregroundColor: Colors.white,
//                           shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(
//                               AppStyles.radiusMd,
//                             ),
//                           ),
//                           elevation: 0,
//                         ),
//                         child: const Text(
//                           "Login to Continue",
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 16),
//                     // Contact Row
//                     Row(
//                       children: [
//                         Expanded(
//                           child: OutlinedButton.icon(
//                             onPressed: () {
//                               // await launchUrl(Uri(scheme: 'tel', path: '6388090688'));
//                             },
//                             icon: const Icon(Icons.call_rounded, size: 18),
//                             label: const Text("Call Us"),
//                             style: OutlinedButton.styleFrom(
//                               foregroundColor: AppColors.navy,
//                               side: const BorderSide(color: AppColors.border),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(
//                                   AppStyles.radiusSm,
//                                 ),
//                               ),
//                               padding: const EdgeInsets.symmetric(vertical: 12),
//                             ),
//                           ),
//                         ),
//                         const SizedBox(width: 12),
//                         Expanded(
//                           child: OutlinedButton.icon(
//                             onPressed: () {
//                               // await launchUrl(Uri(scheme: 'mailto', path: 'societydbt@gmail.com', ...));
//                             },
//                             icon: const Icon(Icons.email_rounded, size: 18),
//                             label: const Text("Email Us"),
//                             style: OutlinedButton.styleFrom(
//                               foregroundColor: AppColors.navy,
//                               side: const BorderSide(color: AppColors.border),
//                               shape: RoundedRectangleBorder(
//                                 borderRadius: BorderRadius.circular(
//                                   AppStyles.radiusSm,
//                                 ),
//                               ),
//                               padding: const EdgeInsets.symmetric(vertical: 12),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                     const SizedBox(height: 20),
//                     Text(
//                       "We're here to help you grow 🚀",
//                       style: AppStyles.caption.copyWith(
//                         fontStyle: FontStyle.italic,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   // ─── MAIN DASHBOARD ────────────────────────────────────────
//   Widget _buildDashboard(BuildContext context) {
//     final dashboardItems = getDashboardItems(context);
//     final int teamCount =
//         int.tryParse(user['total_team_purchase']?.toString() ?? '0') ?? 0;
//     final int selfPurchase =
//         int.tryParse(user['total_self_purchase']?.toString() ?? '0') ?? 0;
//     final double maxY = (teamCount > selfPurchase ? teamCount : selfPurchase)
//         .toDouble()
//         .clamp(10, double.infinity);

//     RankModel currentRank = ranks.first;
//     RankModel? nextRank;
//     for (int i = 0; i < ranks.length; i++) {
//       if (teamCount >= ranks[i].members) {
//         currentRank = ranks[i];
//         nextRank = (i + 1 < ranks.length) ? ranks[i + 1] : null;
//       } else {
//         nextRank ??= ranks[i];
//         break;
//       }
//     }

//     return Scaffold(
//       backgroundColor: AppColors.surface,
//       body: SafeArea(
//         child: FadeTransition(
//           opacity: _fadeAnimation,
//           child: CustomScrollView(
//             physics: const BouncingScrollPhysics(),
//             slivers: [
//               // ─── HEADER ──────────────────────────
//               SliverToBoxAdapter(child: _buildHeader(context)),
//               // ─── CONTENT ─────────────────────────
//               SliverPadding(
//                 padding: const EdgeInsets.fromLTRB(16, 0, 16, 30),
//                 sliver: SliverList(
//                   delegate: SliverChildListDelegate([
//                     const SizedBox(height: 20),
//                     // Stats Row
//                     _buildStatsRow(teamCount, selfPurchase),
//                     const SizedBox(height: 20),
//                     // Rank Card
//                     _buildRankCard(currentRank, nextRank, teamCount),
//                     const SizedBox(height: 20),
//                     // Banner
//                     BannerCarousel(bannerFuture: bannerFuture),
//                     const SizedBox(height: 24),
//                     // Members Section
//                     _buildSectionCard(
//                       title: "Members",
//                       subtitle: "सदस्य प्रबंधन",
//                       icon: Icons.groups_rounded,
//                       color: AppColors.info,
//                       items: dashboardItems
//                           .where((e) => e.category == "member")
//                           .toList(),
//                     ),
//                     const SizedBox(height: 16),
//                     // Shop Section
//                     _buildSectionCard(
//                       title: "Shop & Products",
//                       subtitle: "खरीदारी और उत्पाद",
//                       icon: Icons.storefront_rounded,
//                       color: AppColors.gold,
//                       items: dashboardItems
//                           .where((e) => e.category == "shop")
//                           .toList(),
//                     ),
//                     const SizedBox(height: 16),
//                     // Leads Section
//                     _buildSectionCard(
//                       title: "Leads",
//                       subtitle: "लीड प्रबंधन",
//                       icon: Icons.trending_up_rounded,
//                       color: AppColors.success,
//                       items: dashboardItems
//                           .where((e) => e.category == "leads")
//                           .toList(),
//                     ),
//                     const SizedBox(height: 24),
//                     // Growth Structure Chart
//                     _buildChartCard(
//                       title: "Growth Structure",
//                       child: _buildBarChart(teamCount),
//                     ),
//                     const SizedBox(height: 16),
//                     // Growth Analytics Chart
//                     _buildChartCard(
//                       title: "Growth Analytics",
//                       child: _buildLineChart(teamCount, selfPurchase, maxY),
//                     ),
//                   ]),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   // ─── HEADER WIDGET ─────────────────────────────────────────
//   Widget _buildHeader(BuildContext context) {
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
//       decoration: const BoxDecoration(
//         gradient: LinearGradient(
//           colors: [AppColors.navy, AppColors.navyMedium],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.only(
//           bottomLeft: Radius.circular(28),
//           bottomRight: Radius.circular(28),
//         ),
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Top row
//           Row(
//             children: [
//               // Avatar
//               Container(
//                 height: 46,
//                 width: 46,
//                 decoration: BoxDecoration(
//                   color: AppColors.gold.withOpacity(0.2),
//                   borderRadius: BorderRadius.circular(14),
//                 ),
//                 child: Center(
//                   child: Text(
//                     fullName.isNotEmpty ? fullName[0].toUpperCase() : "U",
//                     style: const TextStyle(
//                       color: AppColors.gold,
//                       fontSize: 20,
//                       fontWeight: FontWeight.w800,
//                     ),
//                   ),
//                 ),
//               ),
//               const SizedBox(width: 12),
//               // Name & Role
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "Welcome, $fullName 👋",
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 16,
//                         fontWeight: FontWeight.w700,
//                         letterSpacing: -0.3,
//                       ),
//                       maxLines: 1,
//                       overflow: TextOverflow.ellipsis,
//                     ),
//                     if (role.isNotEmpty)
//                       Text(
//                         role,
//                         style: TextStyle(
//                           color: Colors.white.withOpacity(0.65),
//                           fontSize: 13,
//                           fontWeight: FontWeight.w500,
//                         ),
//                       ),
//                   ],
//                 ),
//               ),
//               // Notification
//               _buildHeaderIcon(Icons.notifications_rounded, () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(builder: (_) => const NotificationScreen()),
//                 );
//               }, badgeCount: 3),
//             ],
//           ),
//           const SizedBox(height: 18),
//           // Wallet Card — COIN instead of ₹
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.1),
//               borderRadius: BorderRadius.circular(AppStyles.radiusMd),
//               border: Border.all(color: Colors.white.withOpacity(0.12)),
//             ),
//             child: Row(
//               children: [
//                 // Coin icon instead of wallet icon
//                 const CoinBadge(size: 40),
//                 const SizedBox(width: 12),
//                 Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "WALLET BALANCE",
//                       style: TextStyle(
//                         color: Colors.white.withOpacity(0.6),
//                         fontSize: 11,
//                         fontWeight: FontWeight.w600,
//                         letterSpacing: 0.5,
//                       ),
//                     ),
//                     const SizedBox(height: 2),
//                     Row(
//                       children: [
//                         Text(
//                           "${UserSession.user['wallet_balance'] ?? '0'}",
//                           style: const TextStyle(
//                             color: AppColors.gold,
//                             fontSize: 22,
//                             fontWeight: FontWeight.w800,
//                             letterSpacing: -0.5,
//                           ),
//                         ),
//                         const SizedBox(width: 6),
//                         Text(
//                           "coins",
//                           style: TextStyle(
//                             color: AppColors.gold.withOpacity(0.7),
//                             fontSize: 14,
//                             fontWeight: FontWeight.w600,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//                 const Spacer(),
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                     horizontal: 14,
//                     vertical: 8,
//                   ),
//                   decoration: BoxDecoration(
//                     color: AppColors.gold,
//                     borderRadius: BorderRadius.circular(10),
//                   ),
//                   child: const Text(
//                     "Top Up",
//                     style: TextStyle(
//                       color: AppColors.navy,
//                       fontSize: 13,
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildHeaderIcon(
//     IconData icon,
//     VoidCallback onTap, {
//     int badgeCount = 0,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Stack(
//         children: [
//           Container(
//             height: 42,
//             width: 42,
//             decoration: BoxDecoration(
//               color: Colors.white.withOpacity(0.1),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Icon(icon, color: Colors.white, size: 22),
//           ),
//           if (badgeCount > 0)
//             Positioned(
//               right: 0,
//               top: 0,
//               child: Container(
//                 height: 18,
//                 width: 18,
//                 decoration: BoxDecoration(
//                   color: AppColors.danger,
//                   borderRadius: BorderRadius.circular(9),
//                   border: Border.all(color: AppColors.navy, width: 1.5),
//                 ),
//                 child: Center(
//                   child: Text(
//                     "$badgeCount",
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontSize: 10,
//                       fontWeight: FontWeight.w700,
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//         ],
//       ),
//     );
//   }

//   // ─── STATS ROW (coin instead of ₹) ────────────────────────
//   Widget _buildStatsRow(int teamCount, int selfPurchase) {
//     return Row(
//       children: [
//         Expanded(
//           child: _buildStatChip(
//             "Team Members",
//             teamCount.toString(),
//             Icons.groups_rounded,
//             AppColors.info,
//             AppColors.infoLight,
//             isCoin: false,
//           ),
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: _buildStatChip(
//             "Self Purchase",
//             "$selfPurchase",
//             Icons.shopping_bag_rounded,
//             AppColors.success,
//             AppColors.successLight,
//             isCoin: true,
//           ),
//         ),
//         const SizedBox(width: 12),
//         Expanded(
//           child: _buildStatChip(
//             "Team Purchase",
//             "$teamCount",
//             Icons.shopping_cart_rounded,
//             AppColors.gold,
//             AppColors.goldLight,
//             isCoin: true,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _buildStatChip(
//     String label,
//     String value,
//     IconData icon,
//     Color color,
//     Color bgColor, {
//     bool isCoin = false,
//   }) {
//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: AppColors.cardWhite,
//         borderRadius: BorderRadius.circular(AppStyles.radiusMd),
//         boxShadow: [AppStyles.cardShadow],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             height: 34,
//             width: 34,
//             decoration: BoxDecoration(
//               color: bgColor,
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Icon(icon, color: color, size: 18),
//           ),
//           const SizedBox(height: 10),
//           Row(
//             children: [
//               if (isCoin) ...[
//                 const CoinBadge(size: 18),
//                 const SizedBox(width: 4),
//               ],
//               Flexible(
//                 child: Text(
//                   value,
//                   style: const TextStyle(
//                     fontSize: 17,
//                     fontWeight: FontWeight.w800,
//                     color: AppColors.textPrimary,
//                     letterSpacing: -0.3,
//                   ),
//                   maxLines: 1,
//                   overflow: TextOverflow.ellipsis,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 2),
//           Text(
//             label,
//             style: AppStyles.caption.copyWith(fontSize: 11),
//             maxLines: 1,
//             overflow: TextOverflow.ellipsis,
//           ),
//         ],
//       ),
//     );
//   }

//   // ─── RANK CARD ─────────────────────────────────────────────
//   Widget _buildRankCard(
//     RankModel currentRank,
//     RankModel? nextRank,
//     int teamCount,
//   ) {
//     double progress = 0;
//     if (nextRank != null) {
//       progress =
//           ((teamCount - currentRank.members) /
//                   (nextRank.members - currentRank.members))
//               .clamp(0.0, 1.0);
//     } else {
//       progress = 1.0;
//     }

//     return Container(
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         color: AppColors.cardWhite,
//         borderRadius: BorderRadius.circular(AppStyles.radiusLg),
//         boxShadow: [AppStyles.cardShadow],
//         border: Border.all(color: currentRank.color.withOpacity(0.2)),
//       ),
//       child: Column(
//         children: [
//           Row(
//             children: [
//               Container(
//                 height: 56,
//                 width: 56,
//                 decoration: BoxDecoration(
//                   color: currentRank.color.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//                 child: Icon(
//                   currentRank.icon,
//                   color: currentRank.color,
//                   size: 28,
//                 ),
//               ),
//               const SizedBox(width: 14),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       "CURRENT RANK",
//                       style: AppStyles.caption.copyWith(
//                         fontSize: 10,
//                         letterSpacing: 1.2,
//                         fontWeight: FontWeight.w700,
//                       ),
//                     ),
//                     const SizedBox(height: 2),
//                     Text(
//                       currentRank.title,
//                       style: TextStyle(
//                         fontSize: 19,
//                         fontWeight: FontWeight.w800,
//                         color: currentRank.color,
//                         letterSpacing: -0.3,
//                       ),
//                     ),
//                     Text(
//                       "$teamCount team members",
//                       style: AppStyles.body.copyWith(fontSize: 13),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           if (nextRank != null) ...[
//             const SizedBox(height: 16),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text("Progress to ${nextRank.title}", style: AppStyles.caption),
//                 Text(
//                   "${(progress * 100).toStringAsFixed(0)}%",
//                   style: AppStyles.caption.copyWith(
//                     fontWeight: FontWeight.w700,
//                     color: currentRank.color,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 8),
//             ClipRRect(
//               borderRadius: BorderRadius.circular(6),
//               child: LinearProgressIndicator(
//                 value: progress,
//                 minHeight: 8,
//                 backgroundColor: currentRank.color.withOpacity(0.1),
//                 valueColor: AlwaysStoppedAnimation(currentRank.color),
//               ),
//             ),
//             const SizedBox(height: 6),
//             Text(
//               "${(nextRank.members - teamCount)} more members needed",
//               style: AppStyles.caption.copyWith(fontSize: 11),
//             ),
//           ],
//         ],
//       ),
//     );
//   }

//   // ─── SECTION CARD ──────────────────────────────────────────
//   Widget _buildSectionCard({
//     required String title,
//     required String subtitle,
//     required IconData icon,
//     required Color color,
//     required List items,
//   }) {
//     return Container(
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         color: AppColors.cardWhite,
//         borderRadius: BorderRadius.circular(AppStyles.radiusLg),
//         boxShadow: [AppStyles.cardShadow],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Section header
//           Row(
//             children: [
//               Container(
//                 height: 36,
//                 width: 36,
//                 decoration: BoxDecoration(
//                   color: color.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(10),
//                 ),
//                 child: Icon(icon, color: color, size: 20),
//               ),
//               const SizedBox(width: 12),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(title, style: AppStyles.heading2),
//                   Text(
//                     subtitle,
//                     style: AppStyles.caption.copyWith(fontSize: 11),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//           const SizedBox(height: 16),
//           // Grid
//           GridView.builder(
//             itemCount: items.length,
//             shrinkWrap: true,
//             physics: const NeverScrollableScrollPhysics(),
//             gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: items.length <= 2 ? 2 : 3,
//               mainAxisSpacing: 12,
//               crossAxisSpacing: 12,
//               childAspectRatio: 0.95,
//             ),
//             itemBuilder: (context, index) {
//               final item = items[index];
//               return Material(
//                 color: Colors.transparent,
//                 child: InkWell(
//                   borderRadius: BorderRadius.circular(AppStyles.radiusMd),
//                   onTap: item.onTap,
//                   child: Container(
//                     decoration: BoxDecoration(
//                       color: AppColors.surface,
//                       borderRadius: BorderRadius.circular(AppStyles.radiusMd),
//                       border: Border.all(color: AppColors.border),
//                     ),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Container(
//                           height: 42,
//                           width: 42,
//                           decoration: BoxDecoration(
//                             color: color.withOpacity(0.1),
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child: Icon(item.icon, color: color, size: 22),
//                         ),
//                         const SizedBox(height: 8),
//                         Padding(
//                           padding: const EdgeInsets.symmetric(horizontal: 4),
//                           child: Text(
//                             item.label,
//                             textAlign: TextAlign.center,
//                             maxLines: 2,
//                             overflow: TextOverflow.ellipsis,
//                             style: const TextStyle(
//                               fontSize: 11,
//                               fontWeight: FontWeight.w600,
//                               color: AppColors.textPrimary,
//                               height: 1.3,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }

//   // ─── CHART CARD ────────────────────────────────────────────
//   Widget _buildChartCard({required String title, required Widget child}) {
//     return Container(
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         color: AppColors.cardWhite,
//         borderRadius: BorderRadius.circular(AppStyles.radiusLg),
//         boxShadow: [AppStyles.cardShadow],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text(title, style: AppStyles.heading2),
//           const SizedBox(height: 16),
//           SizedBox(height: 240, child: child),
//         ],
//       ),
//     );
//   }

//   // ─── BAR CHART ─────────────────────────────────────────────
//   Widget _buildBarChart(int teamCount) {
//     return BarChart(
//       BarChartData(
//         maxY: 1,
//         borderData: FlBorderData(show: false),
//         gridData: FlGridData(
//           show: true,
//           drawVerticalLine: false,
//           getDrawingHorizontalLine: (value) =>
//               FlLine(color: AppColors.divider, strokeWidth: 1),
//         ),
//         titlesData: FlTitlesData(
//           leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
//           rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
//           topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
//           bottomTitles: AxisTitles(
//             sideTitles: SideTitles(
//               showTitles: true,
//               getTitlesWidget: (value, meta) {
//                 const labels = ["GL", "CL", "BC", "DC", "SC", "RD", "ND"];
//                 if (value.toInt() >= labels.length) return const SizedBox();
//                 return Padding(
//                   padding: const EdgeInsets.only(top: 8),
//                   child: Text(
//                     labels[value.toInt()],
//                     style: AppStyles.caption.copyWith(fontSize: 10),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ),
//         barGroups: ranks.asMap().entries.map((entry) {
//           final rank = entry.value;
//           final ratio = (teamCount / rank.members).clamp(0.0, 1.0);
//           final achieved = teamCount >= rank.members;
//           return BarChartGroupData(
//             x: entry.key,
//             barRods: [
//               BarChartRodData(
//                 toY: ratio < 0.02 ? 0.02 : ratio,
//                 width: 22,
//                 borderRadius: const BorderRadius.vertical(
//                   top: Radius.circular(8),
//                 ),
//                 gradient: achieved
//                     ? LinearGradient(
//                         colors: [rank.color, rank.color.withOpacity(0.7)],
//                         begin: Alignment.bottomCenter,
//                         end: Alignment.topCenter,
//                       )
//                     : null,
//                 color: achieved ? null : rank.color.withOpacity(0.15),
//               ),
//             ],
//           );
//         }).toList(),
//       ),
//     );
//   }

//   // ─── LINE CHART ────────────────────────────────────────────
//   Widget _buildLineChart(int teamCount, int selfPurchase, double maxY) {
//     return LineChart(
//       LineChartData(
//         minX: 0,
//         maxX: 4,
//         minY: 0,
//         maxY: maxY * 1.2,
//         gridData: FlGridData(
//           show: true,
//           drawVerticalLine: false,
//           getDrawingHorizontalLine: (value) =>
//               FlLine(color: AppColors.divider, strokeWidth: 1),
//         ),
//         borderData: FlBorderData(show: false),
//         titlesData: FlTitlesData(
//           leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
//           rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
//           topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
//           bottomTitles: AxisTitles(
//             sideTitles: SideTitles(
//               showTitles: true,
//               getTitlesWidget: (value, meta) {
//                 const labels = [
//                   "Start",
//                   "Phase 1",
//                   "Phase 2",
//                   "Phase 3",
//                   "Now",
//                 ];
//                 if (value.toInt() >= labels.length) return const SizedBox();
//                 return Padding(
//                   padding: const EdgeInsets.only(top: 8),
//                   child: Text(
//                     labels[value.toInt()],
//                     style: AppStyles.caption.copyWith(fontSize: 10),
//                   ),
//                 );
//               },
//             ),
//           ),
//         ),
//         lineBarsData: [
//           // Team Purchase line
//           LineChartBarData(
//             isCurved: true,
//             curveSmoothness: 0.35,
//             color: AppColors.info,
//             barWidth: 3,
//             isStrokeCapRound: true,
//             dotData: FlDotData(
//               show: true,
//               getDotPainter: (spot, __, ___, ____) => FlDotCirclePainter(
//                 radius: 4,
//                 color: AppColors.info,
//                 strokeWidth: 2,
//                 strokeColor: Colors.white,
//               ),
//             ),
//             belowBarData: BarAreaData(
//               show: true,
//               gradient: LinearGradient(
//                 colors: [
//                   AppColors.info.withOpacity(0.25),
//                   AppColors.info.withOpacity(0.0),
//                 ],
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//               ),
//             ),
//             spots: [
//               const FlSpot(0, 0),
//               FlSpot(1, teamCount * 0.3),
//               FlSpot(2, teamCount * 0.5),
//               FlSpot(3, teamCount * 0.8),
//               FlSpot(4, teamCount.toDouble()),
//             ],
//           ),
//           // Self Purchase line
//           LineChartBarData(
//             isCurved: true,
//             curveSmoothness: 0.35,
//             color: AppColors.success,
//             barWidth: 3,
//             isStrokeCapRound: true,
//             dotData: FlDotData(
//               show: true,
//               getDotPainter: (spot, __, ___, ____) => FlDotCirclePainter(
//                 radius: 4,
//                 color: AppColors.success,
//                 strokeWidth: 2,
//                 strokeColor: Colors.white,
//               ),
//             ),
//             belowBarData: BarAreaData(
//               show: true,
//               gradient: LinearGradient(
//                 colors: [
//                   AppColors.success.withOpacity(0.25),
//                   AppColors.success.withOpacity(0.0),
//                 ],
//                 begin: Alignment.topCenter,
//                 end: Alignment.bottomCenter,
//               ),
//             ),
//             spots: [
//               const FlSpot(0, 0),
//               FlSpot(1, selfPurchase * 0.25),
//               FlSpot(2, selfPurchase * 0.6),
//               FlSpot(3, selfPurchase * 0.85),
//               FlSpot(4, selfPurchase.toDouble()),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
