import 'package:dbt_samridhhi_society/core/utils/session_manager.dart';
import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
import 'package:dbt_samridhhi_society/features/auth/login/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:dbt_samridhhi_society/core/api/api_service.dart';
import 'package:dbt_samridhhi_society/core/theme/theme_controller.dart';
import 'package:dbt_samridhhi_society/features/auth/widgets/horizontal_card.dart';
import 'package:dbt_samridhhi_society/features/auth/widgets/summary_tile.dart';
import 'package:dbt_samridhhi_society/features/auth/widgets/target_widget.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SelfPage extends StatefulWidget {
  final String mobile;

  const SelfPage({super.key, required this.mobile});

  @override
  State<SelfPage> createState() => _SelfPageState();
}

class _SelfPageState extends State<SelfPage>
    with AutomaticKeepAliveClientMixin {
  Map<String, dynamic>? _walletData;
  bool _loading = true;
  bool login_status = false;

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _checkLogin();
    _refreshWallet();
  }

  void _checkLogin() async {
    final loggedIn = await SessionManager.isLoggedIn();
    login_status = loggedIn;
    setState(() {});
    // await Future.delayed(const Duration(seconds: 2));

    // Navigator.pushReplacement(
    //   context,
    //   MaterialPageRoute(
    //     builder: (_) =>
    //         loggedIn ? const DashboardScreen() : const LoginScreen(),
    //   ),
    // );
  }

  Future<void> _refreshWallet() async {
    setState(() => _loading = true);

    try {
      final data = await ApiService.employeeWallet(widget.mobile);

      setState(() {
        _walletData = data;
        _loading = false;
      });
    } catch (e) {
      setState(() => _loading = false);
      print("Error fetching wallet: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    super.build(context); // IMPORTANT for keep alive

    final isDark = context.watch<ThemeController>().isDark;

    return login_status == false
        ? Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(20),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: const LinearGradient(
                    colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// 🔒 ICON + TITLE
                    Row(
                      children: const [
                        CircleAvatar(
                          radius: 26,
                          backgroundColor: Colors.white,
                          child: Icon(
                            Icons.lock_outline,
                            color: Colors.deepPurple,
                            size: 28,
                          ),
                        ),
                        SizedBox(width: 15),
                        Expanded(
                          child: Text(
                            "Login Required",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    /// MESSAGE
                    const Text(
                      "You have not logged in.\n\n"
                      "To use all the features of DBT Samridhhi Society, "
                      "you must login first to this platform.\n\n"
                      "If you are a new user, connect to the DBT Supervisor Team "
                      "to become a member.",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 25),
                    Text('If you have any query feel free to connect below:'),
                    const SizedBox(height: 25),

                    /// CONTACT BUTTONS
                    Row(
                      children: [
                        /// 📞 CALL BUTTON
                        Expanded(
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.deepPurple,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            icon: const Icon(Icons.call),
                            label: const Text("Call Us"),
                            onPressed: () async {
                              final Uri callUri = Uri(
                                scheme: 'tel',
                                path: '6388090688',
                              );
                              // await launchUrl(callUri);
                            },
                          ),
                        ),

                        const SizedBox(width: 12),

                        /// 📧 EMAIL BUTTON
                        Expanded(
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.white,
                              foregroundColor: Colors.deepPurple,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                            ),
                            icon: const Icon(Icons.email),
                            label: const Text("Email Us"),
                            onPressed: () async {
                              final Uri emailUri = Uri(
                                scheme: 'mailto',
                                path: 'societydbt@gmail.com',
                                queryParameters: {
                                  'subject':
                                      'Support: DBT Samridhhi Society Create Account',
                                  'body': 'Write your query here...',
                                },
                              );
                              // await launchUrl(emailUri);
                            },
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 20),

                    /// FOOTER NOTE
                    const Center(
                      child: Text(
                        "We're here to help you grow 🚀",
                        style: TextStyle(
                          color: Colors.white70,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: Colors.deepPurple,
                      ),
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const LoginScreen(),
                          ),
                        );
                      },
                      child: Text('Click here to Login'),
                    ),
                  ],
                ),
              ),
            ),
          )
        : Scaffold(
            backgroundColor: isDark
                ? const Color(0xFF0F0F0F)
                : const Color(0xFFF6F7FB),
            body: SafeArea(
              child: _loading
                  ? const Center(child: CircularProgressIndicator())
                  : _walletData == null || _walletData!.isEmpty
                  ? const Center(child: Text("No data available"))
                  : RefreshIndicator(
                      onRefresh: _refreshWallet,
                      child: SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: const EdgeInsets.all(16),
                        child: _buildContent(context, _walletData!),
                      ),
                    ),
            ),
          );
  }

  Widget _buildContent(BuildContext context, Map<String, dynamic> data) {
    final monthlySpend =
        double.tryParse(data['monthly_spend']?.toString() ?? '0') ?? 0;
    final achieved = monthlySpend >= 500;

    final prefs = SharedPreferences.getInstance();
    prefs.then((value) {
      value.setString("wallet_balance", data['main_balance'].toString());
    });
    UserSession.loadUser();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        /// 👤 NAME
        Text(
          '${UserSession.user['full_name']?.toString() ?? 'User'} 👋 Wallet',
          style: Theme.of(
            context,
          ).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
        ),
        Text(
          '${UserSession.user['mobile_number']?.toString() ?? ''} 📱',
          style: Theme.of(
            context,
          ).textTheme.bodyMedium?.copyWith(color: Colors.grey),
        ),

        const SizedBox(height: 24),

        /// 🎯 TARGET
        TargetProgress(value: monthlySpend, achieved: achieved),

        const SizedBox(height: 28),

        /// 💳 WALLET CARDS
        SizedBox(
          height: 130,
          child: GridView(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 160,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.2,
            ),
            children: [
              StatCard(
                title: 'Wallet Balance\nवॉलेट बैलेंस',
                value: data['main_balance'] ?? 0,
                icon: Icons.account_balance_wallet_rounded,
              ),
              StatCard(
                title: 'Caskback on Shopping\nखरीदारी पर कैशबैक',
                value: data['purchase_cashback'] ?? 0,
                icon: Icons.stars_rounded,
              ),
              StatCard(
                title: 'Others Cashbacks\nअन्य कैशबैक',
                value: data['other_cashback'] ?? 0,
                icon: Icons.card_giftcard_rounded,
              ),
            ],
          ),
        ),

        const SizedBox(height: 32),

        SummaryTile(
          label: 'This month Spend\nइस महीने खरीदा गया',
          value: (data['monthly_spend'] ?? 0).toString(),
        ),

        const SizedBox(height: 32),

        /// 📊 SUMMARY
        Text(
          'Summary',
          style: Theme.of(
            context,
          ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 12),

        SummaryTile(
          label: 'Team Cashback (Last Month)\nटीम कैशबैक (पिछले महीने)',
          value: (data['team_cashback_last_month'] ?? 0).toString(),
        ),
        SummaryTile(
          label: 'Team Cashback (Total)\nटीम कैशबैक (कुल)',
          value: (data['team_cashback_total'] ?? 0).toString(),
        ),
        SummaryTile(
          label:
              'Purchase Cashback (Last Month)\nखरीदारी पर कैशबैक (पिछले महीने)',
          value: (data['purchase_cashback_last_month'] ?? 0).toString(),
        ),
        SummaryTile(
          label:
              'Purchase Cashback (Total)\nखरीदारी पर मिलने वाली कुल राशि (कुल)',
          value: (data['purchase_cashback_total'] ?? 0).toString(),
        ),
        SummaryTile(
          label: 'Others Cashback (Total)\nअन्य कैशबैक (कुल)',
          value: (data['other_cashback_total'] ?? 0).toString(),
        ),
      ],
    );
  }
}
