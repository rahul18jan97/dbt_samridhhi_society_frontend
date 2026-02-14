import 'package:flutter/material.dart';

class DashboardItem {
  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  const DashboardItem({required this.icon, required this.label, this.onTap});
}

final List<DashboardItem> dashboardItems = [
  DashboardItem(
    icon: Icons.person_add_alt_1_rounded,
    label: 'Create Employee',
    onTap: () {}, // we will assign dynamically
  ),
  DashboardItem(icon: Icons.groups_rounded, label: 'My Employees'),
  DashboardItem(icon: Icons.assignment_rounded, label: 'My Leads'),
  DashboardItem(icon: Icons.shopping_bag_rounded, label: 'My Purchase'),
  DashboardItem(icon: Icons.shopping_cart_rounded, label: 'Team Purchase'),
];
