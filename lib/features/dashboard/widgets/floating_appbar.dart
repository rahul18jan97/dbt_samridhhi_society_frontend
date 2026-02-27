import 'package:dbt_samridhhi_society/core/theme/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FloatingAppBar extends StatelessWidget {
  final bool isDark;
  final VoidCallback onLogout;

  const FloatingAppBar({required this.isDark, required this.onLogout});

  @override
  Widget build(BuildContext context) {
    return Material(
      elevation: 10,
      borderRadius: BorderRadius.circular(24),
      color: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          color: isDark
              ? Colors.black.withOpacity(0.6)
              : Colors.white.withOpacity(0.85),
          boxShadow: [
            BoxShadow(
              blurRadius: 20,
              color: Colors.black.withOpacity(0.15),
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            /// 🏠 TITLE / LOGO
            const Text(
              'Dashboard',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const Spacer(),

            /// 🌗 THEME
            IconButton(
              icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
              onPressed: () {
                context.read<ThemeController>().toggleTheme();
              },
            ),

            /// 🚪 LOGOUT
            IconButton(icon: const Icon(Icons.logout), onPressed: onLogout),
          ],
        ),
      ),
    );
  }
}
