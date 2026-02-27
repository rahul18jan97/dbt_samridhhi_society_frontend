// import 'package:dbt_samridhhi_society/core/utils/session_manager.dart';
// import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
// import 'package:dbt_samridhhi_society/features/auth/login/login_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';

// import 'package:dbt_samridhhi_society/core/api/api_service.dart';
// import 'package:dbt_samridhhi_society/core/theme/theme_controller.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/widgets/horizontal_card.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/widgets/summary_tile.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/widgets/target_widget.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class SelfPage extends StatefulWidget {
//   final String mobile;

//   const SelfPage({super.key, required this.mobile});

//   @override
//   State<SelfPage> createState() => _SelfPageState();
// }

// class _SelfPageState extends State<SelfPage>
//     with AutomaticKeepAliveClientMixin {
//   Map<String, dynamic>? _walletData;
//   bool _loading = true;
//   bool login_status = false;

//   @override
//   bool get wantKeepAlive => true;

//   @override
//   void initState() {
//     super.initState();
//     _checkLogin();
//     _refreshWallet();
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

//   Future<void> _refreshWallet() async {
//     setState(() => _loading = true);

//     try {
//       final data = await ApiService.employeeWallet(widget.mobile);

//       setState(() {
//         _walletData = data;
//         _loading = false;
//       });
//     } catch (e) {
//       setState(() => _loading = false);
//       print("Error fetching wallet: $e");
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     super.build(context); // IMPORTANT for keep alive

//     final isDark = context.watch<ThemeController>().isDark;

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
//             backgroundColor: isDark
//                 ? const Color(0xFF0F0F0F)
//                 : const Color(0xFFF6F7FB),
//             body: SafeArea(
//               child: _loading
//                   ? const Center(child: CircularProgressIndicator())
//                   : _walletData == null || _walletData!.isEmpty
//                   ? const Center(child: Text("No data available"))
//                   : RefreshIndicator(
//                       onRefresh: _refreshWallet,
//                       child: SingleChildScrollView(
//                         physics: const AlwaysScrollableScrollPhysics(),
//                         padding: const EdgeInsets.all(16),
//                         child: _buildContent(context, _walletData!),
//                       ),
//                     ),
//             ),
//           );
//   }

//   Widget _buildContent(BuildContext context, Map<String, dynamic> data) {
//     final monthlySpend =
//         double.tryParse(data['monthly_spend']?.toString() ?? '0') ?? 0;
//     final achieved = monthlySpend >= 500;

//     final prefs = SharedPreferences.getInstance();
//     prefs.then((value) {
//       value.setString("wallet_balance", data['main_balance'].toString());
//     });
//     UserSession.loadUser();

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         /// 👤 NAME
//         Text(
//           '${UserSession.user['full_name']?.toString() ?? 'User'} 👋 Wallet',
//           style: Theme.of(
//             context,
//           ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
//         ),
//         Text(
//           '${UserSession.user['mobile_number']?.toString() ?? ''} 📱',
//           style: Theme.of(
//             context,
//           ).textTheme.bodyMedium?.copyWith(color: Colors.grey),
//         ),

//         const SizedBox(height: 24),

//         /// 🎯 TARGET
//         TargetProgress(value: monthlySpend, achieved: achieved),

//         const SizedBox(height: 28),

//         /// 💳 WALLET CARDS
//         GridView(
//           shrinkWrap: true,
//           physics: const NeverScrollableScrollPhysics(),
//           gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//             crossAxisCount: 3, // Always 3 cards in row
//             crossAxisSpacing: 12,
//             mainAxisSpacing: 12,
//             childAspectRatio: 1.1,
//           ),
//           children: [
//             StatCard(
//               title: 'Wallet Balance\nवॉलेट बैलेंस',
//               value: data['main_balance'] ?? 0,
//               icon: Icons.account_balance_wallet_rounded,
//             ),
//             StatCard(
//               title: 'Cashback on Shopping\nखरीदारी पर कैशबैक',
//               value: (double.parse(data['purchase_cashback'])) / 2,
//               icon: Icons.stars_rounded,
//             ),
//             StatCard(
//               title: 'Others Cashbacks\nअन्य कैशबैक',
//               value: (double.parse(data['other_cashback'])) / 2,
//               icon: Icons.card_giftcard_rounded,
//             ),
//           ],
//         ),

//         const SizedBox(height: 32),

//         SummaryTile(
//           label: 'This month Spend\nइस महीने खरीदा गया',
//           value: (data['monthly_spend'] ?? 0).toString(),
//         ),

//         const SizedBox(height: 32),

//         /// 📊 SUMMARY
//         Text(
//           'Summary',
//           style: Theme.of(
//             context,
//           ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
//         ),

//         const SizedBox(height: 12),

//         SummaryTile(
//           label: 'Team Cashback (Last Month)\nटीम कैशबैक (पिछले महीने)',
//           value: (data['team_cashback_last_month'] ?? 0).toString(),
//         ),
//         SummaryTile(
//           label: 'Team Cashback (Total)\nटीम कैशबैक (कुल)',
//           value: (data['team_cashback_total'] ?? 0).toString(),
//         ),
//         SummaryTile(
//           label:
//               'Purchase Cashback (Last Month)\nखरीदारी पर कैशबैक (पिछले महीने)',
//           value: (data['purchase_cashback_last_month'] ?? 0).toString(),
//         ),
//         SummaryTile(
//           label:
//               'Purchase Cashback (Total)\nखरीदारी पर मिलने वाली कुल राशि (कुल)',
//           value: (data['purchase_cashback_total'] ?? 0).toString(),
//         ),
//         SummaryTile(
//           label: 'Others Cashback (Total)\nअन्य कैशबैक (कुल)',
//           value: (data['other_cashback_total'] ?? 0).toString(),
//         ),
//       ],
//     );
//   }
// }
// ===== lib/features/dashboard/self_page.dart =====

// import 'package:dbt_samridhhi_society/core/api/api_service.dart';
// import 'package:dbt_samridhhi_society/core/utils/session_manager.dart';
// import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
// import 'package:dbt_samridhhi_society/features/auth/login/login_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'dart:math';

// // ========== COLOR TOKENS ==========
// class WalletColors {
//   static const background = Color(0xFF12141C);
//   static const card = Color(0xFF1A1D28);
//   static const cardBorder = Color(0xFF2A2D3A);
//   static const foreground = Color(0xFFF5F0E8);
//   static const mutedForeground = Color(0xFF6B6F80);
//   static const secondary = Color(0xFF22253A);
//   static const coinGold = Color(0xFFE5A832);
//   static const coinGoldLight = Color(0xFFF5D280);
//   static const coinGoldDark = Color(0xFFA67A20);
//   static const gradientGoldStart = Color(0xFFE5A832);
//   static const gradientGoldEnd = Color(0xFFA67A20);
//   static const gradientPurpleStart = Color(0xFF7C3AED);
//   static const gradientPurpleEnd = Color(0xFF3B82F6);
//   static const green = Color(0xFF4ADE80);
// }

// // ========== COIN ICON WIDGET ==========
// class CoinIcon extends StatelessWidget {
//   final double size;
//   const CoinIcon({super.key, this.size = 24});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       width: size + 8,
//       height: size + 8,
//       decoration: const BoxDecoration(
//         shape: BoxShape.circle,
//         gradient: LinearGradient(
//           colors: [
//             WalletColors.gradientGoldStart,
//             WalletColors.gradientGoldEnd,
//           ],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//       ),
//       child: Icon(
//         Icons.monetization_on_rounded,
//         size: size * 0.7,
//         color: WalletColors.background,
//       ),
//     );
//   }
// }

// // ========== GLASS CARD DECORATION ==========
// BoxDecoration glassCard({double borderRadius = 20}) {
//   return BoxDecoration(
//     borderRadius: BorderRadius.circular(borderRadius),
//     color: WalletColors.card,
//     border: Border.all(color: WalletColors.cardBorder, width: 1),
//     boxShadow: [
//       BoxShadow(
//         color: Colors.black.withOpacity(0.3),
//         blurRadius: 16,
//         offset: const Offset(0, 6),
//       ),
//     ],
//   );
// }

// BoxDecoration goldGlowCard({double borderRadius = 20}) {
//   return BoxDecoration(
//     borderRadius: BorderRadius.circular(borderRadius),
//     color: WalletColors.card,
//     border: Border.all(color: WalletColors.cardBorder, width: 1),
//     boxShadow: [
//       BoxShadow(
//         color: WalletColors.coinGold.withOpacity(0.2),
//         blurRadius: 20,
//         offset: const Offset(0, 4),
//       ),
//     ],
//   );
// }

// // ========== WALLET HEADER CARD ==========
// class WalletHeaderCard extends StatelessWidget {
//   final String balance;
//   final String name;
//   final String mobile;

//   const WalletHeaderCard({
//     super.key,
//     required this.balance,
//     required this.name,
//     required this.mobile,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final numBalance = double.tryParse(balance) ?? 0;
//     return Container(
//       width: double.infinity,
//       padding: const EdgeInsets.all(24),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(20),
//         gradient: const LinearGradient(
//           colors: [
//             WalletColors.gradientGoldStart,
//             WalletColors.gradientGoldEnd,
//           ],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         boxShadow: [
//           BoxShadow(
//             color: WalletColors.coinGold.withOpacity(0.3),
//             blurRadius: 24,
//             offset: const Offset(0, 8),
//           ),
//         ],
//       ),
//       child: Stack(
//         children: [
//           // Decorative circles
//           Positioned(
//             right: -30,
//             top: -30,
//             child: Container(
//               width: 100,
//               height: 100,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Colors.black.withOpacity(0.05),
//               ),
//             ),
//           ),
//           Positioned(
//             right: -10,
//             bottom: -40,
//             child: Container(
//               width: 80,
//               height: 80,
//               decoration: BoxDecoration(
//                 shape: BoxShape.circle,
//                 color: Colors.black.withOpacity(0.05),
//               ),
//             ),
//           ),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Row(
//                     children: [
//                       Icon(
//                         Icons.credit_card_rounded,
//                         size: 20,
//                         color: WalletColors.background.withOpacity(0.7),
//                       ),
//                       const SizedBox(width: 8),
//                       Text(
//                         "My Wallet",
//                         style: TextStyle(
//                           fontSize: 14,
//                           fontWeight: FontWeight.w500,
//                           color: WalletColors.background.withOpacity(0.7),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const CoinIcon(size: 28),
//                 ],
//               ),
//               const SizedBox(height: 16),
//               RichText(
//                 text: TextSpan(
//                   children: [
//                     TextSpan(
//                       text: numBalance.toStringAsFixed(2),
//                       style: const TextStyle(
//                         fontSize: 30,
//                         fontWeight: FontWeight.bold,
//                         color: WalletColors.background,
//                       ),
//                     ),
//                     const TextSpan(
//                       text: " coins",
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w500,
//                         color: WalletColors.background,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(height: 12),
//               Divider(color: WalletColors.background.withOpacity(0.2)),
//               const SizedBox(height: 8),
//               Text(
//                 "$name 👋",
//                 style: const TextStyle(
//                   fontWeight: FontWeight.w600,
//                   fontSize: 16,
//                   color: WalletColors.background,
//                 ),
//               ),
//               const SizedBox(height: 2),
//               Text(
//                 "$mobile 📱",
//                 style: TextStyle(
//                   fontSize: 14,
//                   color: WalletColors.background.withOpacity(0.6),
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ========== STAT CARD ==========
// class StatCard extends StatelessWidget {
//   final String title;
//   final dynamic value;
//   final IconData icon;

//   const StatCard({
//     super.key,
//     required this.title,
//     required this.value,
//     required this.icon,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final numValue = (value is String)
//         ? (double.tryParse(value) ?? 0)
//         : (value as num).toDouble();
//     return Container(
//       decoration: goldGlowCard(borderRadius: 16),
//       padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Container(
//             padding: const EdgeInsets.all(8),
//             decoration: BoxDecoration(
//               color: WalletColors.secondary,
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Icon(icon, size: 22, color: WalletColors.coinGold),
//           ),
//           const SizedBox(height: 8),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const CoinIcon(size: 14),
//               const SizedBox(width: 4),
//               Text(
//                 numValue.toStringAsFixed(1),
//                 style: const TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.bold,
//                   color: WalletColors.foreground,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 6),
//           Text(
//             title,
//             textAlign: TextAlign.center,
//             style: const TextStyle(
//               fontSize: 10,
//               color: WalletColors.mutedForeground,
//               height: 1.3,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ========== TARGET PROGRESS ==========
// class TargetProgressWidget extends StatelessWidget {
//   final double value;
//   final double target;
//   final bool achieved;

//   const TargetProgressWidget({
//     super.key,
//     required this.value,
//     this.target = 500,
//     required this.achieved,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final progress = (value / target).clamp(0.0, 1.0);

//     return Container(
//       decoration: goldGlowCard(),
//       padding: const EdgeInsets.all(20),
//       child: Column(
//         children: [
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             children: [
//               Row(
//                 children: [
//                   const Icon(
//                     Icons.track_changes_rounded,
//                     size: 20,
//                     color: WalletColors.coinGold,
//                   ),
//                   const SizedBox(width: 8),
//                   const Text(
//                     "Monthly Target",
//                     style: TextStyle(
//                       fontWeight: FontWeight.w600,
//                       fontSize: 15,
//                       color: WalletColors.foreground,
//                     ),
//                   ),
//                 ],
//               ),
//               Container(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 12,
//                   vertical: 4,
//                 ),
//                 decoration: BoxDecoration(
//                   color: achieved
//                       ? WalletColors.green.withOpacity(0.1)
//                       : WalletColors.secondary,
//                   borderRadius: BorderRadius.circular(20),
//                 ),
//                 child: Row(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     if (achieved)
//                       const Icon(
//                         Icons.check_circle,
//                         size: 14,
//                         color: WalletColors.green,
//                       ),
//                     if (achieved) const SizedBox(width: 4),
//                     Text(
//                       achieved ? "Achieved" : "In Progress",
//                       style: TextStyle(
//                         fontSize: 11,
//                         fontWeight: FontWeight.w500,
//                         color: achieved
//                             ? WalletColors.green
//                             : WalletColors.mutedForeground,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 14),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//             crossAxisAlignment: CrossAxisAlignment.end,
//             children: [
//               RichText(
//                 text: TextSpan(
//                   children: [
//                     TextSpan(
//                       text: value.toStringAsFixed(0),
//                       style: const TextStyle(
//                         fontSize: 24,
//                         fontWeight: FontWeight.bold,
//                         color: WalletColors.coinGold,
//                       ),
//                     ),
//                     const TextSpan(
//                       text: " coins",
//                       style: TextStyle(
//                         fontSize: 13,
//                         color: WalletColors.mutedForeground,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               Text(
//                 "/ ${target.toStringAsFixed(0)} coins",
//                 style: const TextStyle(
//                   fontSize: 13,
//                   color: WalletColors.mutedForeground,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 10),
//           ClipRRect(
//             borderRadius: BorderRadius.circular(8),
//             child: SizedBox(
//               height: 10,
//               child: TweenAnimationBuilder<double>(
//                 tween: Tween(begin: 0, end: progress),
//                 duration: const Duration(milliseconds: 1000),
//                 curve: Curves.easeOut,
//                 builder: (context, val, _) {
//                   return LinearProgressIndicator(
//                     value: val,
//                     backgroundColor: WalletColors.secondary,
//                     valueColor: AlwaysStoppedAnimation(
//                       achieved ? WalletColors.green : WalletColors.coinGold,
//                     ),
//                   );
//                 },
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ========== SUMMARY TILE ==========
// class SummaryTile extends StatelessWidget {
//   final String label;
//   final String value;

//   const SummaryTile({super.key, required this.label, required this.value});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       decoration: glassCard(borderRadius: 14),
//       padding: const EdgeInsets.all(16),
//       child: Row(
//         children: [
//           Expanded(
//             child: Text(
//               label,
//               style: const TextStyle(
//                 fontSize: 13,
//                 color: WalletColors.mutedForeground,
//                 height: 1.4,
//               ),
//             ),
//           ),
//           const SizedBox(width: 12),
//           Row(
//             children: [
//               const CoinIcon(size: 16),
//               const SizedBox(width: 6),
//               Text(
//                 value,
//                 style: const TextStyle(
//                   fontSize: 17,
//                   fontWeight: FontWeight.bold,
//                   color: WalletColors.foreground,
//                 ),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ========== LOGIN REQUIRED SCREEN ==========
// class LoginRequiredWidget extends StatelessWidget {
//   const LoginRequiredWidget({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: WalletColors.background,
//       body: Center(
//         child: SingleChildScrollView(
//           padding: const EdgeInsets.all(20),
//           child: Container(
//             padding: const EdgeInsets.all(28),
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(28),
//               gradient: const LinearGradient(
//                 colors: [
//                   WalletColors.gradientPurpleStart,
//                   WalletColors.gradientPurpleEnd,
//                 ],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//               boxShadow: [
//                 BoxShadow(
//                   color: WalletColors.gradientPurpleStart.withOpacity(0.3),
//                   blurRadius: 30,
//                   offset: const Offset(0, 10),
//                 ),
//               ],
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               mainAxisSize: MainAxisSize.min,
//               children: [
//                 /// ICON + TITLE
//                 Row(
//                   children: [
//                     Container(
//                       width: 56,
//                       height: 56,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.white.withOpacity(0.1),
//                       ),
//                       child: const Icon(
//                         Icons.lock_outline,
//                         color: Colors.white,
//                         size: 28,
//                       ),
//                     ),
//                     const SizedBox(width: 16),
//                     const Expanded(
//                       child: Text(
//                         "Login Required",
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: 22,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 24),

//                 /// MESSAGE
//                 Text(
//                   "You have not logged in.\n\n"
//                   "To use all the features of DBT Samridhhi Society, "
//                   "you must login first to this platform.\n\n"
//                   "If you are a new user, connect to the DBT Supervisor Team "
//                   "to become a member.",
//                   style: TextStyle(
//                     color: Colors.white.withOpacity(0.8),
//                     fontSize: 14,
//                     height: 1.6,
//                   ),
//                 ),
//                 const SizedBox(height: 20),
//                 Text(
//                   'If you have any query, feel free to connect below:',
//                   style: TextStyle(
//                     color: Colors.white.withOpacity(0.7),
//                     fontSize: 14,
//                   ),
//                 ),
//                 const SizedBox(height: 20),

//                 /// CONTACT BUTTONS
//                 Row(
//                   children: [
//                     Expanded(
//                       child: _ContactButton(
//                         icon: Icons.call,
//                         label: "Call Us",
//                         onPressed: () async {
//                           // await launchUrl(Uri(scheme: 'tel', path: '6388090688'));
//                         },
//                       ),
//                     ),
//                     const SizedBox(width: 12),
//                     Expanded(
//                       child: _ContactButton(
//                         icon: Icons.email,
//                         label: "Email Us",
//                         onPressed: () async {
//                           // await launchUrl(Uri(scheme: 'mailto', path: 'societydbt@gmail.com', ...));
//                         },
//                       ),
//                     ),
//                   ],
//                 ),

//                 const SizedBox(height: 20),

//                 Center(
//                   child: Text(
//                     "We're here to help you grow 🚀",
//                     style: TextStyle(
//                       color: Colors.white.withOpacity(0.5),
//                       fontStyle: FontStyle.italic,
//                       fontSize: 14,
//                     ),
//                   ),
//                 ),

//                 const SizedBox(height: 20),

//                 /// LOGIN BUTTON
//                 SizedBox(
//                   width: double.infinity,
//                   height: 52,
//                   child: ElevatedButton.icon(
//                     style: ElevatedButton.styleFrom(
//                       backgroundColor: WalletColors.coinGold,
//                       foregroundColor: WalletColors.background,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(14),
//                       ),
//                       elevation: 8,
//                       shadowColor: WalletColors.coinGold.withOpacity(0.4),
//                     ),
//                     icon: const Icon(Icons.login_rounded),
//                     label: const Text(
//                       "Click here to Login",
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w600,
//                       ),
//                     ),
//                     onPressed: () {
//                       Navigator.pushReplacement(
//                         context,
//                         MaterialPageRoute(builder: (_) => const LoginScreen()),
//                       );
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _ContactButton extends StatelessWidget {
//   final IconData icon;
//   final String label;
//   final VoidCallback onPressed;

//   const _ContactButton({
//     required this.icon,
//     required this.label,
//     required this.onPressed,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return ElevatedButton.icon(
//       style: ElevatedButton.styleFrom(
//         backgroundColor: Colors.white.withOpacity(0.1),
//         foregroundColor: Colors.white,
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
//         padding: const EdgeInsets.symmetric(vertical: 12),
//         elevation: 0,
//       ),
//       icon: Icon(icon, size: 18),
//       label: Text(label, style: const TextStyle(fontSize: 14)),
//       onPressed: onPressed,
//     );
//   }
// }

// // ========== MAIN SELF PAGE ==========
// class SelfPage extends StatefulWidget {
//   final String mobile;
//   const SelfPage({super.key, required this.mobile});

//   @override
//   State<SelfPage> createState() => _SelfPageState();
// }

// class _SelfPageState extends State<SelfPage>
//     with AutomaticKeepAliveClientMixin {
//   Map<String, dynamic>? _walletData;
//   bool _loading = true;
//   bool login_status = false;

//   @override
//   bool get wantKeepAlive => true;

//   @override
//   void initState() {
//     super.initState();
//     _checkLogin();
//     _refreshWallet();
//   }

//   void _checkLogin() async {
//     final loggedIn = await SessionManager.isLoggedIn();
//     login_status = loggedIn;
//     setState(() {});
//   }

// Future<void> _refreshWallet() async {
//   setState(() => _loading = true);
//   try {
//     final data = await ApiService.employeeWallet(widget.mobile);
//     setState(() {
//       _walletData = data;
//       _loading = false;
//     });
//   } catch (e) {
//     setState(() => _loading = false);
//     print("Error fetching wallet: $e");
//   }
// }

//   @override
//   Widget build(BuildContext context) {
//     super.build(context);

//     if (!login_status) {
//       return const LoginRequiredWidget();
//     }

//     return Scaffold(
//       backgroundColor: WalletColors.background,
//       body: SafeArea(
//         child: _loading
//             ? const Center(
//                 child: CircularProgressIndicator(color: WalletColors.coinGold),
//               )
//             : _walletData == null || _walletData!.isEmpty
//             ? const Center(
//                 child: Text(
//                   "No data available",
//                   style: TextStyle(color: WalletColors.mutedForeground),
//                 ),
//               )
//             : RefreshIndicator(
//                 color: WalletColors.coinGold,
//                 backgroundColor: WalletColors.card,
//                 onRefresh: _refreshWallet,
//                 child: SingleChildScrollView(
//                   physics: const AlwaysScrollableScrollPhysics(),
//                   padding: const EdgeInsets.all(16),
//                   child: _buildContent(context, _walletData!),
//                 ),
//               ),
//       ),
//     );
//   }

//   Widget _buildContent(BuildContext context, Map<String, dynamic> data) {
//     final monthlySpend =
//         double.tryParse(data['monthly_spend']?.toString() ?? '0') ?? 0;
//     final achieved = monthlySpend >= 500;

//     final prefs = SharedPreferences.getInstance();
//     prefs.then((value) {
//       value.setString("wallet_balance", data['main_balance'].toString());
//     });
//     UserSession.loadUser();

//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         /// TOP BAR
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             const Text(
//               "DBT Samridhhi",
//               style: TextStyle(
//                 fontSize: 20,
//                 fontWeight: FontWeight.bold,
//                 color: WalletColors.foreground,
//               ),
//             ),
//             GestureDetector(
//               onTap: _refreshWallet,
//               child: Container(
//                 padding: const EdgeInsets.all(10),
//                 decoration: BoxDecoration(
//                   color: WalletColors.secondary,
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: const Icon(
//                   Icons.refresh_rounded,
//                   size: 18,
//                   color: WalletColors.mutedForeground,
//                 ),
//               ),
//             ),
//           ],
//         ),

//         const SizedBox(height: 20),

//         /// WALLET CARD
//         WalletHeaderCard(
//           balance: data['main_balance']?.toString() ?? '0',
//           name: UserSession.user['full_name']?.toString() ?? 'User',
//           mobile: UserSession.user['mobile_number']?.toString() ?? '',
//         ),

//         const SizedBox(height: 20),

//         /// TARGET
//         TargetProgressWidget(value: monthlySpend, achieved: achieved),

//         const SizedBox(height: 20),

//         /// STAT CARDS
//         GridView.count(
//           shrinkWrap: true,
//           physics: const NeverScrollableScrollPhysics(),
//           crossAxisCount: 3,
//           crossAxisSpacing: 12,
//           mainAxisSpacing: 12,
//           childAspectRatio: 0.85,
//           children: [
//             StatCard(
//               title: 'Wallet Balance\nवॉलेट बैलेंस',
//               value: data['main_balance'] ?? 0,
//               icon: Icons.account_balance_wallet_rounded,
//             ),
//             StatCard(
//               title: 'Cashback on Shopping\nखरीदारी पर कैशबैक',
//               value: (double.parse(data['purchase_cashback'])) / 2,
//               icon: Icons.stars_rounded,
//             ),
//             StatCard(
//               title: 'Others Cashbacks\nअन्य कैशबैक',
//               value: (double.parse(data['other_cashback'])) / 2,
//               icon: Icons.card_giftcard_rounded,
//             ),
//           ],
//         ),

//         const SizedBox(height: 24),

//         SummaryTile(
//           label: 'This month Spend\nइस महीने खरीदा गया',
//           value: (data['monthly_spend'] ?? 0).toString(),
//         ),

//         const SizedBox(height: 24),

//         /// SUMMARY HEADER
//         Row(
//           children: [
//             const Icon(
//               Icons.trending_up_rounded,
//               size: 18,
//               color: WalletColors.coinGold,
//             ),
//             const SizedBox(width: 8),
//             const Text(
//               'Summary',
//               style: TextStyle(
//                 fontSize: 17,
//                 fontWeight: FontWeight.bold,
//                 color: WalletColors.foreground,
//               ),
//             ),
//           ],
//         ),

//         const SizedBox(height: 14),

//         SummaryTile(
//           label: 'Team Cashback (Last Month)\nटीम कैशबैक (पिछले महीने)',
//           value: (data['team_cashback_last_month'] ?? 0).toString(),
//         ),
//         SummaryTile(
//           label: 'Team Cashback (Total)\nटीम कैशबैक (कुल)',
//           value: (data['team_cashback_total'] ?? 0).toString(),
//         ),
//         SummaryTile(
//           label:
//               'Purchase Cashback (Last Month)\nखरीदारी पर कैशबैक (पिछले महीने)',
//           value: (data['purchase_cashback_last_month'] ?? 0).toString(),
//         ),
//         SummaryTile(
//           label:
//               'Purchase Cashback (Total)\nखरीदारी पर मिलने वाली कुल राशि (कुल)',
//           value: (data['purchase_cashback_total'] ?? 0).toString(),
//         ),
//         SummaryTile(
//           label: 'Others Cashback (Total)\nअन्य कैशबैक (कुल)',
//           value: (data['other_cashback_total'] ?? 0).toString(),
//         ),

//         const SizedBox(height: 32),
//       ],
//     );
//   }
// }
