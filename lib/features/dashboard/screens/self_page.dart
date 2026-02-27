import 'dart:convert';

import 'package:dbt_samridhhi_society/core/api/api_service.dart';
import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
import 'package:dbt_samridhhi_society/features/dashboard/model/rank_model.dart';
import 'package:dbt_samridhhi_society/features/dashboard/screens/home_page.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ========== COLOR TOKENS ==========
class WalletColors {
  // Dark
  static const darkBackground = Color(0xFF12141C);
  static const darkCard = Color(0xFF1A1D28);
  static const darkCardBorder = Color(0xFF2A2D3A);
  static const darkForeground = Color(0xFFF5F0E8);
  static const darkMutedForeground = Color(0xFF6B6F80);
  static const darkSecondary = Color(0xFF22253A);

  // Light
  static const lightBackground = Color(0xFFF5F3EF);
  static const lightCard = Color(0xFFFFFFFF);
  static const lightCardBorder = Color(0xFFE2E0DC);
  static const lightForeground = Color(0xFF1A1D28);
  static const lightMutedForeground = Color(0xFF7A7D8A);
  static const lightSecondary = Color(0xFFEDE9E3);

  // Shared
  static const coinGold = Color(0xFFE5A832);
  static const coinGoldLight = Color(0xFFF5D280);
  static const coinGoldDark = Color(0xFFA67A20);
  static const gradientGoldStart = Color(0xFFE5A832);
  static const gradientGoldEnd = Color(0xFFA67A20);
  static const gradientPurpleStart = Color(0xFF7C3AED);
  static const gradientPurpleEnd = Color(0xFF3B82F6);
  static const green = Color(0xFF4ADE80);

  // Adaptive getters
  static Color background(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? darkBackground
      : lightBackground;
  static Color card(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? darkCard : lightCard;
  static Color cardBorder(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? darkCardBorder
      : lightCardBorder;
  static Color foreground(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? darkForeground
      : lightForeground;
  static Color mutedForeground(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? darkMutedForeground
      : lightMutedForeground;
  static Color secondary(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark
      ? darkSecondary
      : lightSecondary;
}

// ========== COIN ICON WIDGET ==========
class CoinIcon extends StatelessWidget {
  final double size;
  const CoinIcon({super.key, this.size = 24});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size + 8,
      height: size + 8,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        gradient: LinearGradient(
          colors: [
            WalletColors.gradientGoldStart,
            WalletColors.gradientGoldEnd,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Icon(
        Icons.monetization_on_rounded,
        size: size * 0.7,
        color: WalletColors.darkBackground,
      ),
    );
  }
}

// ========== GLASS CARD DECORATION ==========
BoxDecoration glassCard(BuildContext context, {double borderRadius = 20}) {
  return BoxDecoration(
    borderRadius: BorderRadius.circular(borderRadius),
    color: WalletColors.card(context),
    border: Border.all(color: WalletColors.cardBorder(context), width: 1),
    boxShadow: [
      BoxShadow(
        color: Colors.black.withOpacity(
          Theme.of(context).brightness == Brightness.dark ? 0.3 : 0.08,
        ),
        blurRadius: 16,
        offset: const Offset(0, 6),
      ),
    ],
  );
}

BoxDecoration goldGlowCard(BuildContext context, {double borderRadius = 20}) {
  return BoxDecoration(
    borderRadius: BorderRadius.circular(borderRadius),
    color: WalletColors.card(context),
    border: Border.all(color: WalletColors.cardBorder(context), width: 1),
    boxShadow: [
      BoxShadow(
        color: WalletColors.coinGold.withOpacity(
          Theme.of(context).brightness == Brightness.dark ? 0.2 : 0.12,
        ),
        blurRadius: 20,
        offset: const Offset(0, 4),
      ),
    ],
  );
}

// ========== WALLET HEADER CARD ==========
class WalletHeaderCard extends StatelessWidget {
  final String balance;
  final String name;
  final String mobile;

  const WalletHeaderCard({
    super.key,
    required this.balance,
    required this.name,
    required this.mobile,
  });

  @override
  Widget build(BuildContext context) {
    final numBalance = double.tryParse(balance) ?? 0;
    final bool isDark = Theme.of(context).brightness == Brightness.dark;
    final onCardColor = isDark
        ? WalletColors.darkBackground
        : const Color(0xFF3A2A10);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          colors: [
            WalletColors.gradientGoldStart,
            WalletColors.gradientGoldEnd,
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: WalletColors.coinGold.withOpacity(isDark ? 0.3 : 0.2),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Stack(
        children: [
          Positioned(
            right: -30,
            top: -30,
            child: Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.black.withOpacity(0.05),
              ),
            ),
          ),
          Positioned(
            right: -10,
            bottom: -40,
            child: Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.black.withOpacity(0.05),
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.credit_card_rounded,
                        size: 20,
                        color: onCardColor.withOpacity(0.7),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        "My Wallet",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: onCardColor.withOpacity(0.7),
                        ),
                      ),
                    ],
                  ),
                  const CoinIcon(size: 28),
                ],
              ),
              const SizedBox(height: 16),
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: numBalance.toStringAsFixed(2),
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: onCardColor,
                      ),
                    ),
                    TextSpan(
                      text: " coins",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: onCardColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Divider(color: onCardColor.withOpacity(0.2)),
              const SizedBox(height: 8),
              Text(
                "$name 👋",
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: onCardColor,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                "$mobile 📱",
                style: TextStyle(
                  fontSize: 14,
                  color: onCardColor.withOpacity(0.6),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ========== STAT CARD ==========
class StatCard extends StatelessWidget {
  final String title;
  final dynamic value;
  final IconData icon;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final numValue = (value is String)
        ? (double.tryParse(value) ?? 0)
        : (value as num).toDouble();
    return Container(
      decoration: goldGlowCard(context, borderRadius: 16),
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: WalletColors.secondary(context),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, size: 22, color: WalletColors.coinGold),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CoinIcon(size: 14),
              const SizedBox(width: 4),
              Text(
                numValue.toStringAsFixed(1),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: WalletColors.foreground(context),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 10,
              color: WalletColors.mutedForeground(context),
              height: 1.3,
            ),
          ),
        ],
      ),
    );
  }
}

// ========== TARGET PROGRESS ==========
class TargetProgressWidget extends StatelessWidget {
  final double value;
  final double target;
  final bool achieved;

  const TargetProgressWidget({
    super.key,
    required this.value,
    this.target = 500,
    required this.achieved,
  });

  @override
  Widget build(BuildContext context) {
    final progress = (value / target).clamp(0.0, 1.0);
    return Container(
      decoration: goldGlowCard(context),
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.track_changes_rounded,
                    size: 20,
                    color: WalletColors.coinGold,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "Monthly Target",
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                      color: WalletColors.foreground(context),
                    ),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: achieved
                      ? WalletColors.green.withOpacity(0.1)
                      : WalletColors.secondary(context),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (achieved)
                      const Icon(
                        Icons.check_circle,
                        size: 14,
                        color: WalletColors.green,
                      ),
                    if (achieved) const SizedBox(width: 4),
                    Text(
                      achieved ? "Achieved" : "In Progress",
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: achieved
                            ? WalletColors.green
                            : WalletColors.mutedForeground(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: value.toStringAsFixed(0),
                      style: const TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: WalletColors.coinGold,
                      ),
                    ),
                    TextSpan(
                      text: " coins",
                      style: TextStyle(
                        fontSize: 13,
                        color: WalletColors.mutedForeground(context),
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                "/ ${target.toStringAsFixed(0)} coins",
                style: TextStyle(
                  fontSize: 13,
                  color: WalletColors.mutedForeground(context),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: SizedBox(
              height: 10,
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: progress),
                duration: const Duration(milliseconds: 1000),
                curve: Curves.easeOut,
                builder: (context, val, _) => LinearProgressIndicator(
                  value: val,
                  backgroundColor: WalletColors.secondary(context),
                  valueColor: AlwaysStoppedAnimation(
                    achieved ? WalletColors.green : WalletColors.coinGold,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ========== SUMMARY TILE ==========
class SummaryTile extends StatelessWidget {
  final String label;
  final String value;

  const SummaryTile({super.key, required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: glassCard(context, borderRadius: 14),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13,
                color: WalletColors.mutedForeground(context),
                height: 1.4,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Row(
            children: [
              const CoinIcon(size: 16),
              const SizedBox(width: 6),
              Text(
                value,
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: WalletColors.foreground(context),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ========== LOGIN REQUIRED SCREEN ==========
class LoginRequiredWidget extends StatelessWidget {
  const LoginRequiredWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: WalletColors.background(context),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Container(
            padding: const EdgeInsets.all(28),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              gradient: const LinearGradient(
                colors: [
                  WalletColors.gradientPurpleStart,
                  WalletColors.gradientPurpleEnd,
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: WalletColors.gradientPurpleStart.withOpacity(0.3),
                  blurRadius: 30,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white.withOpacity(0.1),
                      ),
                      child: const Icon(
                        Icons.lock_outline,
                        color: Colors.white,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Text(
                        "Login Required",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Text(
                  "You have not logged in.\n\nTo use all the features of DBT Samridhhi Society, you must login first to this platform.\n\nIf you are a new user, connect to the DBT Supervisor Team to become a member.",
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.8),
                    fontSize: 14,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'If you have any query, feel free to connect below:',
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.7),
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: _ContactButton(
                        icon: Icons.call,
                        label: "Call Us",
                        onPressed: () async {},
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _ContactButton(
                        icon: Icons.email,
                        label: "Email Us",
                        onPressed: () async {},
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Center(
                  child: Text(
                    "We're here to help you grow 🚀",
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.5),
                      fontStyle: FontStyle.italic,
                      fontSize: 14,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: WalletColors.coinGold,
                      foregroundColor: WalletColors.darkBackground,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      elevation: 8,
                      shadowColor: WalletColors.coinGold.withOpacity(0.4),
                    ),
                    icon: const Icon(Icons.login_rounded),
                    label: const Text(
                      "Click here to Login",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    onPressed: () {
                      // Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ContactButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;

  const _ContactButton({
    required this.icon,
    required this.label,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white.withOpacity(0.1),
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        padding: const EdgeInsets.symmetric(vertical: 12),
        elevation: 0,
      ),
      icon: Icon(icon, size: 18),
      label: Text(label, style: const TextStyle(fontSize: 14)),
      onPressed: onPressed,
    );
  }
}

// ========== MAIN SELF PAGE ==========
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
  String fullName = "";
  String mobile = "";
  String role = "";
  Map user = {};

  @override
  bool get wantKeepAlive => true;

  @override
  void initState() {
    super.initState();
    _checkLogin();
    _refreshWallet();
    loadUser();
  }

  void _checkLogin() async {
    // final loggedIn = await SessionManager.isLoggedIn();
    // login_status = loggedIn;
    login_status = true; // placeholder
    setState(() {});
  }

  Future<void> loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    String? data = prefs.getString("user_data");
    if (data != null) {
      final decoded = jsonDecode(data);
      setState(() {
        fullName = decoded["full_name"] ?? "";
        mobile = decoded["mobile_number"] ?? "";
        role = decoded["role"] ?? "";
        user = UserSession.userdetails ?? {};
      });
    }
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

  final List<RankModel> ranks = [
    RankModel(
      title: "Group Leader",
      members: 10,
      icon: Icons.groups,
      color: const Color(0xFF22A06B),
    ),
    RankModel(
      title: "Cluster Leader",
      members: 100,
      icon: Icons.hub,
      color: const Color(0xFF00897B),
    ),
    RankModel(
      title: "Block Coordinator",
      members: 1000,
      icon: Icons.account_tree,
      color: const Color(0xFF2E7DD1),
    ),
    RankModel(
      title: "District Coordinator",
      members: 10000,
      icon: Icons.location_city,
      color: const Color(0xFF5C6BC0),
    ),
    RankModel(
      title: "State Coordinator",
      members: 100000,
      icon: Icons.map,
      color: const Color(0xFF7E57C2),
    ),
    RankModel(
      title: "Regional Director",
      members: 1000000,
      icon: Icons.public,
      color: const Color(0xFFE5A817),
    ),
    RankModel(
      title: "National Director",
      members: 10000000,
      icon: Icons.flag,
      color: const Color(0xFFE5493A),
    ),
  ];

  @override
  Widget build(BuildContext context) {
    super.build(context);
    if (!login_status) return const LoginRequiredWidget();

    return Scaffold(
      backgroundColor: WalletColors.background(context),
      body: SafeArea(
        child: _loading
            ? const Center(
                child: CircularProgressIndicator(color: WalletColors.coinGold),
              )
            : _walletData == null || _walletData!.isEmpty
            ? Center(
                child: Text(
                  "No data available",
                  style: TextStyle(
                    color: WalletColors.mutedForeground(context),
                  ),
                ),
              )
            : RefreshIndicator(
                color: WalletColors.coinGold,
                backgroundColor: WalletColors.card(context),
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
    UserSession.user['wallet_balance'] = data['main_balance'];
    final int teamCount =
        int.tryParse(user['total_team_purchase']?.toString() ?? '0') ?? 0;
    // print("teamCount: $teamCount");
    final int selfPurchase =
        int.tryParse(user['total_self_purchase']?.toString() ?? '0') ?? 0;
    // print("selfPurchase: $selfPurchase");
    final double maxY = (teamCount > selfPurchase ? teamCount : selfPurchase)
        .toDouble()
        .clamp(10, double.infinity);

    RankModel currentRank = ranks.first;
    RankModel? nextRank;
    for (int i = 0; i < ranks.length; i++) {
      if (teamCount >= ranks[i].members) {
        currentRank = ranks[i];
        nextRank = (i + 1 < ranks.length) ? ranks[i + 1] : null;
      } else {
        nextRank ??= ranks[i];
        break;
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "DBT Samridhhi",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: WalletColors.foreground(context),
              ),
            ),
            GestureDetector(
              onTap: _refreshWallet,
              child: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: WalletColors.secondary(context),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.refresh_rounded,
                  size: 18,
                  color: WalletColors.mutedForeground(context),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        WalletHeaderCard(
          balance: data['main_balance']?.toString() ?? '0',
          name: 'User', // Replace with UserSession
          mobile: widget.mobile,
        ),
        const SizedBox(height: 20),
        TargetProgressWidget(value: monthlySpend, achieved: achieved),
        // SizedBox(height: 20),
        // StatCard(
        //   title: 'Wallet Balance\nवॉलेट बैलेंस',
        //   value: data['main_balance'] ?? 0,
        //   icon: Icons.account_balance_wallet_rounded,
        // ),
        const SizedBox(height: 20),
        GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 2,
          crossAxisSpacing: 2,
          mainAxisSpacing: 2,
          childAspectRatio: 0.85,
          children: [
            StatCard(
              title: 'Cashback on Shopping\nखरीदारी पर कैशबैक',
              value: (double.parse(data['purchase_cashback'])) / 2,
              icon: Icons.stars_rounded,
            ),
            StatCard(
              title: 'Others Cashbacks\nअन्य कैशबैक',
              value: (double.parse(data['other_cashback'])) / 2,
              icon: Icons.card_giftcard_rounded,
            ),
          ],
        ),
        const SizedBox(height: 24),
        SummaryTile(
          label: 'This month Spend\nइस महीने खरीदा गया',
          value: (data['monthly_spend'] ?? 0).toString(),
        ),
        const SizedBox(height: 24),
        Row(
          children: [
            const Icon(
              Icons.trending_up_rounded,
              size: 18,
              color: WalletColors.coinGold,
            ),
            const SizedBox(width: 8),
            Text(
              'Summary',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: WalletColors.foreground(context),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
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
        const SizedBox(height: 32),
        const SizedBox(height: 24),
        buildChartCard(
          context: context,
          title: "Growth Structure",
          child: buildBarChart(context, data),
        ),
        const SizedBox(height: 16),
        buildChartCard(
          context: context,
          title: "Growth Analytics",
          child: buildLineChart(context, teamCount, selfPurchase, maxY),
        ),
      ],
    );
  }

  Widget buildChartCard({
    required BuildContext context,
    required String title,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.card(context),
        borderRadius: BorderRadius.circular(AppStyles.radiusLg),
        boxShadow: [AppStyles.cardShadow(context)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: AppStyles.heading2(context)),
          const SizedBox(height: 16),
          SizedBox(height: 240, child: child),
        ],
      ),
    );
  }

  // ─── BAR CHART ─────────────────────────────────────────────
  // Widget buildBarChart(BuildContext context, int teamCount) {
  //   return BarChart(
  //     BarChartData(
  //       maxY: 1,
  //       borderData: FlBorderData(show: false),
  //       gridData: FlGridData(
  //         show: true,
  //         drawVerticalLine: false,
  //         getDrawingHorizontalLine: (value) =>
  //             FlLine(color: AppColors.divider(context), strokeWidth: 1),
  //       ),
  //       titlesData: FlTitlesData(
  //         leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
  //         rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
  //         topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
  //         bottomTitles: AxisTitles(
  //           sideTitles: SideTitles(
  //             showTitles: true,
  //             getTitlesWidget: (value, meta) {
  //               const labels = ["GL", "CL", "BC", "DC", "SC", "RD", "ND"];
  //               if (value.toInt() >= labels.length) return const SizedBox();
  //               return Padding(
  //                 padding: const EdgeInsets.only(top: 8),
  //                 child: Text(
  //                   labels[value.toInt()],
  //                   style: AppStyles.caption(context).copyWith(fontSize: 10),
  //                 ),
  //               );
  //             },
  //           ),
  //         ),
  //       ),
  //       barGroups: ranks.asMap().entries.map((entry) {
  //         final rank = entry.value;
  //         final ratio = (teamCount / rank.members).clamp(0.0, 1.0);
  //         final achieved = teamCount >= rank.members;
  //         return BarChartGroupData(
  //           x: entry.key,
  //           barRods: [
  //             BarChartRodData(
  //               toY: ratio < 0.02 ? 0.02 : ratio,
  //               width: 22,
  //               borderRadius: const BorderRadius.vertical(
  //                 top: Radius.circular(8),
  //               ),
  //               gradient: achieved
  //                   ? LinearGradient(
  //                       colors: [rank.color, rank.color.withOpacity(0.7)],
  //                       begin: Alignment.bottomCenter,
  //                       end: Alignment.topCenter,
  //                     )
  //                   : null,
  //               color: achieved ? null : rank.color.withOpacity(0.15),
  //             ),
  //           ],
  //         );
  //       }).toList(),
  //     ),
  //   );
  // }
  Widget buildBarChart(BuildContext context, Map<String, dynamic> user) {
    final int selfPurchase =
        int.tryParse(user['total_self_purchase']?.toString() ?? '0') ?? 0;

    return BarChart(
      BarChartData(
        maxY: 1,
        borderData: FlBorderData(show: false),
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          getDrawingHorizontalLine: (value) =>
              FlLine(color: AppColors.divider(context), strokeWidth: 1),
        ),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 30,
              getTitlesWidget: (value, meta) {
                const labels = ["GL", "CL", "BC", "DC", "SC", "RD", "ND"];
                if (value.toInt() >= labels.length) return const SizedBox();

                return Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    labels[value.toInt()],
                    style: AppStyles.caption(context).copyWith(fontSize: 10),
                  ),
                );
              },
            ),
          ),
        ),
        barGroups: ranks.asMap().entries.map((entry) {
          final rank = entry.value;

          // Calculate progress ratio safely
          double ratio = 0;
          if (rank.members > 0) {
            ratio = (selfPurchase / rank.members).clamp(0.0, 1.0);
          }

          final bool achieved = selfPurchase >= rank.members;

          return BarChartGroupData(
            x: entry.key,
            barRods: [
              BarChartRodData(
                toY: ratio < 0.02 ? 0.02 : ratio,
                width: 22,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(8),
                ),
                gradient: achieved
                    ? LinearGradient(
                        colors: [rank.color, rank.color.withOpacity(0.7)],
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                      )
                    : null,
                color: achieved ? null : rank.color.withOpacity(0.15),
              ),
            ],
          );
        }).toList(),
      ),
    );
  }

  // ─── LINE CHART ────────────────────────────────────────────
  Widget buildLineChart(
    BuildContext context,
    int teamCount,
    int selfPurchase,
    double maxY,
  ) {
    return LineChart(
      LineChartData(
        minX: 0,
        maxX: 4,
        minY: 0,
        maxY: maxY * 1.2,
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          getDrawingHorizontalLine: (value) =>
              FlLine(color: AppColors.divider(context), strokeWidth: 1),
        ),
        borderData: FlBorderData(show: false),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, meta) {
                const labels = [
                  "Start",
                  "Phase 1",
                  "Phase 2",
                  "Phase 3",
                  "Now",
                ];
                if (value.toInt() >= labels.length) return const SizedBox();
                return Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(
                    labels[value.toInt()],
                    style: AppStyles.caption(context).copyWith(fontSize: 10),
                  ),
                );
              },
            ),
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            isCurved: true,
            curveSmoothness: 0.35,
            color: AppColors.info,
            barWidth: 3,
            isStrokeCapRound: true,
            dotData: FlDotData(
              show: true,
              getDotPainter: (spot, __, ___, ____) => FlDotCirclePainter(
                radius: 4,
                color: AppColors.info,
                strokeWidth: 2,
                strokeColor: AppColors.card(context),
              ),
            ),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                colors: [
                  AppColors.info.withOpacity(0.25),
                  AppColors.info.withOpacity(0.0),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            spots: [
              const FlSpot(0, 0),
              FlSpot(1, teamCount * 0.3),
              FlSpot(2, teamCount * 0.5),
              FlSpot(3, teamCount * 0.8),
              FlSpot(4, teamCount.toDouble()),
            ],
          ),
          LineChartBarData(
            isCurved: true,
            curveSmoothness: 0.35,
            color: AppColors.success,
            barWidth: 3,
            isStrokeCapRound: true,
            dotData: FlDotData(
              show: true,
              getDotPainter: (spot, __, ___, ____) => FlDotCirclePainter(
                radius: 4,
                color: AppColors.success,
                strokeWidth: 2,
                strokeColor: AppColors.card(context),
              ),
            ),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                colors: [
                  AppColors.success.withOpacity(0.25),
                  AppColors.success.withOpacity(0.0),
                ],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            spots: [
              const FlSpot(0, 0),
              FlSpot(1, selfPurchase * 0.25),
              FlSpot(2, selfPurchase * 0.6),
              FlSpot(3, selfPurchase * 0.85),
              FlSpot(4, selfPurchase.toDouble()),
            ],
          ),
        ],
      ),
    );
  }
}
