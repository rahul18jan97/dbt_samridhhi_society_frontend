import 'dart:convert';
import 'package:dbt_samridhhi_society/core/api/api_service.dart';
import 'package:dbt_samridhhi_society/core/utils/session_manager.dart';
import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
import 'package:dbt_samridhhi_society/features/auth/login/login_screen.dart';
import 'package:dbt_samridhhi_society/features/dashboard/screens/purchase_request_approve_screen.dart';
import 'package:dbt_samridhhi_society/features/dashboard/screens/shop_list_screen.dart';
import 'package:dbt_samridhhi_society/features/dashboard/screens/shop_request.dart';
import 'package:dbt_samridhhi_society/features/dashboard/widgets/banner_carousel.dart';
import 'package:dbt_samridhhi_society/features/dashboard/model/dashboard_item.dart';
import 'package:dbt_samridhhi_society/features/dashboard/model/rank_model.dart';
import 'package:dbt_samridhhi_society/features/dashboard/screens/create_new_user.dart';
import 'package:dbt_samridhhi_society/features/dashboard/screens/create_update_product.dart';
import 'package:dbt_samridhhi_society/features/dashboard/screens/history_screen.dart';
import 'package:dbt_samridhhi_society/features/dashboard/screens/lead_create_screen.dart';
import 'package:dbt_samridhhi_society/features/dashboard/screens/lead_status_screen.dart';
import 'package:dbt_samridhhi_society/features/dashboard/screens/my_member_screen.dart';
import 'package:dbt_samridhhi_society/features/dashboard/screens/notification_screen.dart';
import 'package:dbt_samridhhi_society/features/dashboard/screens/purchese_history_screen.dart';
import 'package:dbt_samridhhi_society/features/dashboard/screens/transfer_coins.dart';
import 'package:dbt_samridhhi_society/features/dashboard/widgets/recharge_service_card.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ═══════════════════════════════════════════════════════════════
// ADAPTIVE DESIGN TOKENS
// ═══════════════════════════════════════════════════════════════
class AppColors {
  // ── Light palette ──
  static const Color _lightNavy = Color(0xFF0A1E3D);
  static const Color _lightNavyLight = Color(0xFF132D5E);
  static const Color _lightNavyMedium = Color(0xFF1A3A6E);
  static const Color _lightSurface = Color(0xFFF5F7FA);
  static const Color _lightCardWhite = Colors.white;
  static const Color _lightTextPrimary = Color(0xFF1A1F36);
  static const Color _lightTextSecondary = Color(0xFF6B7394);
  static const Color _lightTextMuted = Color(0xFF9CA3BF);
  static const Color _lightBorder = Color(0xFFE8ECF2);
  static const Color _lightDivider = Color(0xFFF0F2F5);

  // ── Dark palette ──
  static const Color _darkNavy = Color(0xFF0D1520);
  static const Color _darkNavyLight = Color(0xFF162338);
  static const Color _darkNavyMedium = Color(0xFF1B2D4A);
  static const Color _darkSurface = Color(0xFF101318);
  static const Color _darkCard = Color(0xFF1A1D28);
  static const Color _darkTextPrimary = Color(0xFFF0ECE4);
  static const Color _darkTextSecondary = Color(0xFF9BA3B8);
  static const Color _darkTextMuted = Color(0xFF6B6F80);
  static const Color _darkBorder = Color(0xFF2A2D3A);
  static const Color _darkDivider = Color(0xFF22252F);

  // ── Constant accent colors ──
  static const Color gold = Color(0xFFE5A817);
  static const Color goldLight = Color(0xFFFFF3D0);
  static const Color success = Color(0xFF22A06B);
  static const Color successLight = Color(0xFFE3FCF0);
  static const Color info = Color(0xFF2E7DD1);
  static const Color infoLight = Color(0xFFE4F0FF);
  static const Color danger = Color(0xFFE5493A);
  static const Color dangerLight = Color(0xFFFEECEB);

  // Dark-mode accent backgrounds (softer)
  static const Color _darkGoldLight = Color(0xFF332A10);
  static const Color _darkSuccessLight = Color(0xFF12291E);
  static const Color _darkInfoLight = Color(0xFF101E30);
  static const Color _darkDangerLight = Color(0xFF2E1614);

  // ── Adaptive getters ──
  static bool _isDark(BuildContext c) =>
      Theme.of(c).brightness == Brightness.dark;

  static Color navy(BuildContext c) => _isDark(c) ? _darkNavy : _lightNavy;
  static Color navyLight(BuildContext c) =>
      _isDark(c) ? _darkNavyLight : _lightNavyLight;
  static Color navyMedium(BuildContext c) =>
      _isDark(c) ? _darkNavyMedium : _lightNavyMedium;
  static Color surface(BuildContext c) =>
      _isDark(c) ? _darkSurface : _lightSurface;
  static Color card(BuildContext c) => _isDark(c) ? _darkCard : _lightCardWhite;
  static Color textPrimary(BuildContext c) =>
      _isDark(c) ? _darkTextPrimary : _lightTextPrimary;
  static Color textSecondary(BuildContext c) =>
      _isDark(c) ? _darkTextSecondary : _lightTextSecondary;
  static Color textMuted(BuildContext c) =>
      _isDark(c) ? _darkTextMuted : _lightTextMuted;
  static Color border(BuildContext c) =>
      _isDark(c) ? _darkBorder : _lightBorder;
  static Color divider(BuildContext c) =>
      _isDark(c) ? _darkDivider : _lightDivider;

  static Color accentBg(BuildContext c, Color lightBg, Color darkBg) =>
      _isDark(c) ? darkBg : lightBg;

  static Color goldLightAdaptive(BuildContext c) =>
      _isDark(c) ? _darkGoldLight : goldLight;
  static Color successLightAdaptive(BuildContext c) =>
      _isDark(c) ? _darkSuccessLight : successLight;
  static Color infoLightAdaptive(BuildContext c) =>
      _isDark(c) ? _darkInfoLight : infoLight;
  static Color dangerLightAdaptive(BuildContext c) =>
      _isDark(c) ? _darkDangerLight : dangerLight;
}

class AppStyles {
  static const double radiusSm = 10;
  static const double radiusMd = 14;
  static const double radiusLg = 18;
  static const double radiusXl = 24;

  static BoxShadow cardShadow(BuildContext c) => BoxShadow(
    color: Colors.black.withOpacity(
      Theme.of(c).brightness == Brightness.dark ? 0.25 : 0.04,
    ),
    blurRadius: 12,
    offset: const Offset(0, 2),
  );

  static BoxShadow elevatedShadow(BuildContext c) => BoxShadow(
    color: Colors.black.withOpacity(
      Theme.of(c).brightness == Brightness.dark ? 0.35 : 0.08,
    ),
    blurRadius: 20,
    offset: const Offset(0, 4),
  );

  static TextStyle heading1(BuildContext c) => TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w800,
    color: AppColors.textPrimary(c),
    letterSpacing: -0.5,
  );

  static TextStyle heading2(BuildContext c) => TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: AppColors.textPrimary(c),
    letterSpacing: -0.3,
  );

  static TextStyle heading3(BuildContext c) => TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: AppColors.textPrimary(c),
  );

  static TextStyle body(BuildContext c) => TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.textSecondary(c),
  );

  static TextStyle caption(BuildContext c) => TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: AppColors.textMuted(c),
  );

  static TextStyle stat(BuildContext c) => TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w800,
    color: AppColors.textPrimary(c),
    letterSpacing: -0.5,
  );
}

// ═══════════════════════════════════════════════════════════════
// COIN ICON WIDGET
// ═══════════════════════════════════════════════════════════════
class CoinBadge extends StatelessWidget {
  final double size;
  const CoinBadge({super.key, this.size = 28});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [AppColors.gold, Color(0xFFA67A20)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.gold.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Icon(
        Icons.monetization_on_rounded,
        size: size * 0.6,
        color: Colors.white,
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════
// MAIN HOMEPAGE
// ═══════════════════════════════════════════════════════════════
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late Future<List<dynamic>> bannerFuture;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  String fullName = "";
  String mobile = "";
  String role = "";
  bool login_status = false;
  Map user = {};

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
  void initState() {
    super.initState();
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeOut,
    );
    _fadeController.forward();
    _checkLogin();
    bannerFuture = ApiService.banners();
    loadUser();
    fetchAndStoreUserDetails();
  }

  @override
  void dispose() {
    _fadeController.dispose();
    super.dispose();
  }

  void _checkLogin() async {
    final loggedIn = await SessionManager.isLoggedIn();
    login_status = loggedIn;
    setState(() {});
    // print("MPIN: ${UserSession.user["mpin"]}");
  }

  Future<void> fetchAndStoreUserDetails() async {
    try {
      final mobile = UserSession.user['mobile_number'];
      print("Fetching details for mobile: $mobile");
      final res = await ApiService.getUserDetails(mobile);
      if (res['success'] == true) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString("user_master_data", jsonEncode(res));
        await UserSession.loadUserDetails();
        setState(() {
          user = UserSession.userdetails ?? {};
        });
      }
    } catch (e) {
      debugPrint("User details fetch error: $e");
    }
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

  List<DashboardItem> getDashboardItems(BuildContext context) {
    return [
      DashboardItem(
        icon: Icons.person_add_alt_1_rounded,
        label: 'Create Member\nसदस्य बनाएं',
        category: "member",
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const CreateUserScreen()),
        ),
      ),
      DashboardItem(
        icon: Icons.groups_rounded,
        label: 'My Members\nमेरे सदस्य',
        category: "member",
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => MyMembersScreen(
              supervisorMobile: UserSession.user['mobile_number'],
            ),
          ),
        ),
      ),
      DashboardItem(
        icon: Icons.monetization_on_rounded,
        label: 'Transfer Coin\nकॉइन ट्रांसफर',
        category: "member",
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => TransferCoinScreen()),
        ),
      ),
      DashboardItem(
        icon: Icons.history_rounded,
        label: 'View History\nइतिहास देखें',
        category: "member",
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) =>
                HistoryScreen(mobileNumber: UserSession.user['mobile_number']),
          ),
        ),
      ),
      DashboardItem(
        icon: Icons.shopping_bag_rounded,
        label: 'My Purchase\nमेरी खरीदारी',
        category: "shop",
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PurchaseHistoryScreen(
              employeeMobile: UserSession.user['mobile_number'],
            ),
          ),
        ),
      ),
      DashboardItem(
        icon: Icons.shopping_cart_rounded,
        label: 'Team Purchase\nटीम की खरीदारी',
        category: "shop",
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => MyMembersScreen(
              supervisorMobile: UserSession.user['mobile_number'],
            ),
          ),
        ),
      ),
      ...(role == "SHOP" || role == "ADMIN"
          ? [
              DashboardItem(
                icon: Icons.create_rounded,
                label: 'Create Product\nउत्पाद बनाएं',
                category: "shop",
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => CreateProductScreen()),
                ),
              ),
              DashboardItem(
                icon: Icons.shop_rounded,
                label: 'View Shop\nदुकान देखें',
                category: "shop",
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ShopListScreen(status: "NEW"),
                  ),
                ),
              ),
              DashboardItem(
                icon: Icons.add_box_rounded,
                label: 'Open Shop\nदुकान खोलें',
                category: "shop",
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => RequestNewShop()),
                ),
              ),
              DashboardItem(
                icon: Icons.request_quote_rounded,
                label: 'Purchase Requested\nखरीदारी का अनुरोध',
                category: "shop",
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PurchaseRequestApproveScreen(
                      employeeMobile: UserSession.user['mobile_number'],
                    ),
                  ),
                ),
              ),
            ]
          : [
              DashboardItem(
                icon: Icons.add_box_rounded,
                label: 'Open Shop\nदुकान खोलें',
                category: "shop",
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => RequestNewShop()),
                ),
              ),
            ]),

      // (role == "SHOP" || role == "ADMIN")
      //     ? DashboardItem(
      //         icon: Icons.create_rounded,
      //         label: 'Create Product\nउत्पाद बनाएं',
      //         category: "shop",
      //         onTap: () => Navigator.push(
      //           context,
      //           MaterialPageRoute(builder: (_) => CreateProductScreen()),
      //         ),
      //       )
      //     : role == "SHOP" || role == "ADMIN"
      //     ? DashboardItem(
      //         icon: Icons.shop_rounded,
      //         label: 'View Shop\nदुकान देखें',
      //         category: "shop",
      //         onTap: () => Navigator.push(
      //           context,
      //           MaterialPageRoute(
      //             builder: (_) => ShopListScreen(status: "NEW"),
      //           ),
      //         ),
      //       )
      //     : role == "SHOP" || role == "ADMIN"
      //     ? DashboardItem(
      //         icon: Icons.add_box_rounded,
      //         label: 'Open Shop\nदुकान खोलें',
      //         category: "shop",
      //         onTap: () => Navigator.push(
      //           context,
      //           MaterialPageRoute(builder: (_) => RequestNewShop()),
      //         ),
      //       )
      //     : DashboardItem(
      //         icon: Icons.add_box_rounded,
      //         label: 'Open Shop\nदुकान खोलें',
      //         category: "shop",
      //         onTap: () => Navigator.push(
      //           context,
      //           MaterialPageRoute(builder: (_) => RequestNewShop()),
      //         ),
      //       ),
      DashboardItem(
        icon: Icons.trending_up_rounded,
        label: 'Create Leads\nलीड बनाएं',
        category: "leads",
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => LeadCreateScreen()),
        ),
      ),
      DashboardItem(
        icon: Icons.checklist_rounded,
        label: 'My Leads\nमेरे लीड',
        category: "leads",
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => LeadStatusScreen()),
        ),
      ),
    ];
  }

  // ═══════════════════════════════════════════════════════════
  // BUILD
  // ═══════════════════════════════════════════════════════════
  @override
  Widget build(BuildContext context) {
    if (!login_status) return _buildLoginScreen(context);
    return _buildDashboard(context);
  }

  // ─── LOGIN REQUIRED SCREEN ─────────────────────────────────
  Widget _buildLoginScreen(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface(context),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Container(
                padding: const EdgeInsets.all(28),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(AppStyles.radiusXl),
                  color: AppColors.card(context),
                  boxShadow: [AppStyles.elevatedShadow(context)],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      height: 72,
                      width: 72,
                      decoration: BoxDecoration(
                        color: AppColors.navy(context).withOpacity(0.08),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Icon(
                        Icons.lock_outline_rounded,
                        color: AppColors.navy(context),
                        size: 34,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Text("Login Required", style: AppStyles.heading1(context)),
                    const SizedBox(height: 10),
                    Text(
                      "To use all features of DBT Samridhhi Society, please login first. "
                      "If you're new, contact the DBT Supervisor Team to become a member.",
                      style: AppStyles.body(context).copyWith(height: 1.6),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 28),
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const LoginScreen(),
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.navy(context),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(
                              AppStyles.radiusMd,
                            ),
                          ),
                          elevation: 0,
                        ),
                        child: const Text(
                          "Login to Continue",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.call_rounded, size: 18),
                            label: const Text("Call Us"),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.textPrimary(context),
                              side: BorderSide(
                                color: AppColors.border(context),
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  AppStyles.radiusSm,
                                ),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.email_rounded, size: 18),
                            label: const Text("Email Us"),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.textPrimary(context),
                              side: BorderSide(
                                color: AppColors.border(context),
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(
                                  AppStyles.radiusSm,
                                ),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Text(
                      "We're here to help you grow 🚀",
                      style: AppStyles.caption(
                        context,
                      ).copyWith(fontStyle: FontStyle.italic),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ─── MAIN DASHBOARD ────────────────────────────────────────
  Widget _buildDashboard(BuildContext context) {
    final dashboardItems = getDashboardItems(context);
    final int teamCount =
        int.tryParse(user['total_team_purchase']?.toString() ?? '0') ?? 0;
    final int selfPurchase =
        int.tryParse(user['total_self_purchase']?.toString() ?? '0') ?? 0;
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
    print(
      "UserSession.user['wallet_balance']: ${UserSession.user['wallet_balance']}",
    );

    return Scaffold(
      backgroundColor: AppColors.surface(context),
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(child: _buildHeader(context)),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 30),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    const SizedBox(height: 20),
                    _buildStatsRow(context, teamCount, selfPurchase),
                    const SizedBox(height: 20),
                    _buildRankCard(context, currentRank, nextRank, teamCount),
                    const SizedBox(height: 20),
                    BannerCarousel(bannerFuture: bannerFuture),
                    const SizedBox(height: 24),
                    _buildSectionCard(
                      context: context,
                      title: "Members",
                      subtitle: "सदस्य प्रबंधन",
                      icon: Icons.groups_rounded,
                      color: AppColors.info,
                      items: dashboardItems
                          .where((e) => e.category == "member")
                          .toList(),
                    ),
                    const SizedBox(height: 16),
                    // RechargeServicesCard(),
                    // const SizedBox(height: 16),
                    _buildSectionCard(
                      context: context,
                      title: "Shop & Products",
                      subtitle: "खरीदारी और उत्पाद",
                      icon: Icons.storefront_rounded,
                      color: AppColors.gold,
                      items: dashboardItems
                          .where((e) => e.category == "shop")
                          .toList(),
                    ),
                    const SizedBox(height: 16),
                    _buildSectionCard(
                      context: context,
                      title: "Leads",
                      subtitle: "लीड प्रबंधन",
                      icon: Icons.trending_up_rounded,
                      color: AppColors.success,
                      items: dashboardItems
                          .where((e) => e.category == "leads")
                          .toList(),
                    ),
                  ]),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ─── HEADER WIDGET ─────────────────────────────────────────
  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.navy(context), AppColors.navyMedium(context)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 46,
                width: 46,
                decoration: BoxDecoration(
                  color: AppColors.gold.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Center(
                  child: Text(
                    fullName.isNotEmpty ? fullName[0].toUpperCase() : "U",
                    style: const TextStyle(
                      color: AppColors.gold,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Welcome, $fullName 👋",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        letterSpacing: -0.3,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (role.isNotEmpty)
                      Text(
                        role,
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.65),
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                  ],
                ),
              ),
              _buildHeaderIcon(Icons.notifications_rounded, () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const NotificationScreen()),
                );
              }, badgeCount: 3),
            ],
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(AppStyles.radiusMd),
              border: Border.all(color: Colors.white.withOpacity(0.12)),
            ),
            child: Row(
              children: [
                const CoinBadge(size: 40),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "WALLET BALANCE",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.6),
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Row(
                      children: [
                        Text(
                          "${UserSession.user['wallet_balance'] ?? '0'}",
                          style: const TextStyle(
                            color: AppColors.gold,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text(
                          "coins",
                          style: TextStyle(
                            color: AppColors.gold.withOpacity(0.7),
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.gold,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    "Top Up",
                    style: TextStyle(
                      color: AppColors.navy(context),
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderIcon(
    IconData icon,
    VoidCallback onTap, {
    int badgeCount = 0,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          Container(
            height: 42,
            width: 42,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: Colors.white, size: 22),
          ),
          if (badgeCount > 0)
            Positioned(
              right: 0,
              top: 0,
              child: Container(
                height: 18,
                width: 18,
                decoration: BoxDecoration(
                  color: AppColors.danger,
                  borderRadius: BorderRadius.circular(9),
                  border: Border.all(
                    color: AppColors.navy(context),
                    width: 1.5,
                  ),
                ),
                child: Center(
                  child: Text(
                    "$badgeCount",
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  // ─── STATS ROW ─────────────────────────────────────────────
  Widget _buildStatsRow(BuildContext context, int teamCount, int selfPurchase) {
    return Row(
      children: [
        Expanded(
          child: _buildStatChip(
            context,
            "Team Members",
            teamCount.toString(),
            Icons.groups_rounded,
            AppColors.info,
            AppColors.infoLightAdaptive(context),
            isCoin: false,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatChip(
            context,
            "Self Purchase",
            "$selfPurchase",
            Icons.shopping_bag_rounded,
            AppColors.success,
            AppColors.successLightAdaptive(context),
            isCoin: true,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: _buildStatChip(
            context,
            "Team Purchase",
            "$teamCount",
            Icons.shopping_cart_rounded,
            AppColors.gold,
            AppColors.goldLightAdaptive(context),
            isCoin: true,
          ),
        ),
      ],
    );
  }

  Widget _buildStatChip(
    BuildContext context,
    String label,
    String value,
    IconData icon,
    Color color,
    Color bgColor, {
    bool isCoin = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.card(context),
        borderRadius: BorderRadius.circular(AppStyles.radiusMd),
        boxShadow: [AppStyles.cardShadow(context)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 34,
            width: 34,
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              if (isCoin) ...[
                const CoinBadge(size: 18),
                const SizedBox(width: 4),
              ],
              Flexible(
                child: Text(
                  value,
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textPrimary(context),
                    letterSpacing: -0.3,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: AppStyles.caption(context).copyWith(fontSize: 11),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }

  // ─── RANK CARD ─────────────────────────────────────────────
  Widget _buildRankCard(
    BuildContext context,
    RankModel currentRank,
    RankModel? nextRank,
    int teamCount,
  ) {
    double progress = 0;
    if (nextRank != null) {
      progress =
          ((teamCount - currentRank.members) /
                  (nextRank.members - currentRank.members))
              .clamp(0.0, 1.0);
    } else {
      progress = 1.0;
    }

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.card(context),
        borderRadius: BorderRadius.circular(AppStyles.radiusLg),
        boxShadow: [AppStyles.cardShadow(context)],
        border: Border.all(color: currentRank.color.withOpacity(0.2)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                height: 56,
                width: 56,
                decoration: BoxDecoration(
                  color: currentRank.color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(
                  currentRank.icon,
                  color: currentRank.color,
                  size: 28,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "CURRENT RANK",
                      style: AppStyles.caption(context).copyWith(
                        fontSize: 10,
                        letterSpacing: 1.2,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      currentRank.title,
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                        color: currentRank.color,
                        letterSpacing: -0.3,
                      ),
                    ),
                    Text(
                      "$teamCount team members",
                      style: AppStyles.body(context).copyWith(fontSize: 13),
                    ),
                  ],
                ),
              ),
            ],
          ),
          if (nextRank != null) ...[
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Progress to ${nextRank.title}",
                  style: AppStyles.caption(context),
                ),
                Text(
                  "${(progress * 100).toStringAsFixed(0)}%",
                  style: AppStyles.caption(context).copyWith(
                    fontWeight: FontWeight.w700,
                    color: currentRank.color,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: currentRank.color.withOpacity(0.1),
                valueColor: AlwaysStoppedAnimation(currentRank.color),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              "${(nextRank.members - teamCount)} more members needed",
              style: AppStyles.caption(context).copyWith(fontSize: 11),
            ),
          ],
        ],
      ),
    );
  }

  // ─── SECTION CARD ──────────────────────────────────────────
  Widget _buildSectionCard({
    required BuildContext context,
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required List items,
  }) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: AppColors.card(context),
        borderRadius: BorderRadius.circular(AppStyles.radiusLg),
        boxShadow: [AppStyles.cardShadow(context)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                height: 36,
                width: 36,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: AppStyles.heading2(context)),
                  Text(
                    subtitle,
                    style: AppStyles.caption(context).copyWith(fontSize: 11),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          GridView.builder(
            itemCount: items.length,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: items.length <= 2 ? 2 : 3,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 0.95,
            ),
            itemBuilder: (ctx, index) {
              final item = items[index];
              return Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(AppStyles.radiusMd),
                  onTap: item.onTap,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.surface(context),
                      borderRadius: BorderRadius.circular(AppStyles.radiusMd),
                      border: Border.all(color: AppColors.border(context)),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          height: 42,
                          width: 42,
                          decoration: BoxDecoration(
                            color: color.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Icon(item.icon, color: color, size: 22),
                        ),
                        const SizedBox(height: 8),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4),
                          child: Text(
                            item.label,
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: AppColors.textPrimary(context),
                              height: 1.3,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  // ─── CHART CARD ────────────────────────────────────────────
}
