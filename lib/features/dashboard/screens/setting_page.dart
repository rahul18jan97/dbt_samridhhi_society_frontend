import 'package:dbt_samridhhi_society/core/theme/theme_controller.dart';
import 'package:dbt_samridhhi_society/core/utils/session_manager.dart';
import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
import 'package:dbt_samridhhi_society/features/auth/login/login_screen.dart';
import 'package:dbt_samridhhi_society/features/dashboard/dashboard_screen.dart';
import 'package:dbt_samridhhi_society/features/dashboard/screens/user_details.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

class SettingPage extends StatefulWidget {
  const SettingPage({super.key});

  @override
  State<SettingPage> createState() => _SettingPageState();
}

class _SettingPageState extends State<SettingPage> {
  void logout(BuildContext context) async {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text("Confirm Logout"),
        content: const Text("Are you sure you want to logout?"),
        actions: [
          TextButton(
            child: const Text("Cancel"),
            onPressed: () => Navigator.pop(context),
          ),
          ElevatedButton(
            child: const Text("Logout"),
            onPressed: () async {
              // 1️⃣ Clear in-memory session
              UserSession.user = {};

              // 2️⃣ Clear SharedPreferences completely
              final prefs = await SharedPreferences.getInstance();
              await prefs.clear();

              // 3️⃣ If you store token separately, clear it too (optional safety)
              await SessionManager.logout();

              // 4️⃣ Navigate to Login screen (NOT Dashboard)
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const DashboardScreen()),
                (_) => false,
              );
            },
          ),
        ],
      ),
    );
  }

  Future<void> openBrowser() async {
    final Uri url = Uri.parse("https://yourdashboardurl.com");
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = UserSession.user;
    final themeController = context.watch<ThemeController>();

    return Scaffold(
      appBar: AppBar(title: const Text("Settings"), centerTitle: true),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              /// 🔹 PROFILE HEADER
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  gradient: LinearGradient(
                    colors: [
                      Theme.of(context).colorScheme.primary,
                      Theme.of(context).colorScheme.primary.withOpacity(0.7),
                    ],
                  ),
                ),
                child: Row(
                  children: [
                    const CircleAvatar(
                      radius: 32,
                      child: Icon(Icons.person, size: 32),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user['full_name'] ?? '',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            user['mobile_number'] ?? '',
                            style: const TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              /// 🔹 SETTINGS OPTIONS
              buildTile(
                icon: Icons.person_outline,
                title: "User Details",
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const UserDetailsScreen(),
                    ),
                  );
                },
              ),

              buildTile(
                icon: Icons.dark_mode_outlined,
                title: "Dark Mode",
                trailing: Switch(
                  value: themeController.isDark,
                  onChanged: (value) {
                    themeController.toggleTheme();
                  },
                ),
              ),

              buildTile(
                icon: Icons.privacy_tip_outlined,
                title: "Privacy Policy",
                onTap: () {
                  openBrowser();
                },
              ),

              buildTile(
                icon: Icons.description_outlined,
                title: "Terms & Conditions",
                onTap: () {
                  openBrowser();
                },
              ),

              buildTile(
                icon: Icons.share_outlined,
                title: "Share App",
                onTap: () {
                  Share.share(
                    "Download DBT Samridhhi Society App from Play Store",
                  );
                },
              ),

              buildTile(
                icon: Icons.open_in_browser,
                title: "Open Dashboard in Browser",
                onTap: openBrowser,
              ),

              buildTile(
                icon: Icons.info_outline,
                title: "App Version",
                subtitle: "Version 1.0.0",
              ),

              const SizedBox(height: 30),

              /// 🔹 LOGOUT BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: const Icon(Icons.logout),
                  label: const Text("Logout"),
                  onPressed: () => logout(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildTile({
    required IconData icon,
    required String title,
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon),
        title: Text(title),
        subtitle: subtitle != null ? Text(subtitle) : null,
        trailing:
            trailing ??
            (onTap != null
                ? const Icon(Icons.arrow_forward_ios, size: 16)
                : null),
        onTap: onTap,
      ),
    );
  }
}
