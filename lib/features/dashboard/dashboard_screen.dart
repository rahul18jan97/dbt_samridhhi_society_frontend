import 'dart:convert';

import 'package:dbt_samridhhi_society/core/api/api_service.dart';
import 'package:dbt_samridhhi_society/core/theme/theme_controller.dart';
import 'package:dbt_samridhhi_society/core/utils/session_manager.dart';
import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
import 'package:dbt_samridhhi_society/features/auth/login/login_screen.dart';
import 'package:dbt_samridhhi_society/features/dashboard/widgets/bottom_navigation.dart';
import 'package:dbt_samridhhi_society/features/dashboard/widgets/floating_appbar.dart';
import 'package:dbt_samridhhi_society/features/dashboard/screens/home_page.dart';
import 'package:dbt_samridhhi_society/features/dashboard/screens/product_screen.dart';
import 'package:dbt_samridhhi_society/features/dashboard/screens/self_page.dart';
import 'package:dbt_samridhhi_society/features/dashboard/screens/setting_page.dart';
import 'package:dbt_samridhhi_society/features/dashboard/screens/shop_page.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 1;

  late List<Widget> _pages;
  bool login_status = false;

  @override
  void initState() {
    super.initState();
    _setInitialTab();

    // getUserData();
  }

  Future<void> _setInitialTab() async {
    final loggedIn = await SessionManager.isLoggedIn();
    setState(() {
      _currentIndex = loggedIn ? 0 : 1;
    });
  }

  void _initializePages() {
    _pages = [
      const HomePage(),
      ProductScreen(),
      SelfPage(mobile: UserSession.user["mobile_number"] ?? ""),
      const SettingPage(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    _initializePages();

    final isDark = context.watch<ThemeController>().isDark;

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: Stack(
        children: [
          /// 🔹 PAGE CONTENT (FULL SCREEN)
          Positioned.fill(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              child: _pages[_currentIndex],
            ),
          ),
        ],
      ),

      /// 🔹 BOTTOM NAV
      bottomNavigationBar: ModernBottomNav(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
      ),
    );
  }
}
