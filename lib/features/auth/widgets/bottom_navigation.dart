// import 'package:flutter/material.dart';

// class ModernBottomNav extends StatelessWidget {
//   final int currentIndex;
//   final ValueChanged<int> onTap;

//   const ModernBottomNav({required this.currentIndex, required this.onTap});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       // margin: const EdgeInsets.fromLTRB(16, 0, 16, 20),
//       padding: const EdgeInsets.symmetric(vertical: 10),
//       decoration: BoxDecoration(
//         color: Colors.blueGrey,
//         borderRadius: BorderRadius.circular(10),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.white.withOpacity(0.08),
//             blurRadius: 25,
//             offset: const Offset(0, 10),
//           ),
//         ],
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceAround,
//         children: [
//           _NavItem(Icons.home_outlined, 0),
//           _NavItem(Icons.storefront_outlined, 1),
//           _NavItem(Icons.person_outline, 2),
//           _NavItem(Icons.settings_outlined, 3),
//         ],
//       ),
//     );
//   }

//   Widget _NavItem(IconData icon, int index) {
//     final bool isActive = currentIndex == index;

//     return GestureDetector(
//       onTap: () => onTap(index),
//       child: AnimatedScale(
//         duration: const Duration(milliseconds: 250),
//         scale: isActive ? 1.2 : 1.0,
//         child: AnimatedContainer(
//           duration: const Duration(milliseconds: 250),
//           padding: const EdgeInsets.all(12),
//           decoration: BoxDecoration(
//             color: isActive ? Colors.black : Colors.transparent,
//             borderRadius: BorderRadius.circular(16),
//           ),
//           child: Icon(
//             icon,
//             size: 24,
//             color: isActive ? Colors.white : Colors.black54,
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:dbt_samridhhi_society/core/theme/theme_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ModernBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const ModernBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.watch<ThemeController>().isDark;

    return NavigationBar(
      height: 62, // 👈 small & modern
      selectedIndex: currentIndex,
      onDestinationSelected: onTap,
      backgroundColor: isDark ? const Color(0xFF121212) : Colors.white,
      indicatorColor: isDark
          ? Colors.white.withOpacity(0.12)
          : Colors.black.withOpacity(0.08),
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home_rounded),
          label: 'Home',
        ),
        NavigationDestination(
          icon: Icon(Icons.shopping_bag_outlined),
          selectedIcon: Icon(Icons.shopping_bag_rounded),
          label: 'Shop',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          selectedIcon: Icon(Icons.person_rounded),
          label: 'Self',
        ),
        NavigationDestination(
          icon: Icon(Icons.settings_outlined),
          selectedIcon: Icon(Icons.settings_rounded),
          label: 'Settings',
        ),
      ],
    );
  }
}
