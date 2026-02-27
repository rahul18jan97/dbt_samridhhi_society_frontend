import 'package:flutter/material.dart';

class DashboardItem {
  final IconData icon;
  final String label;
  final String category;
  final VoidCallback? onTap;

  const DashboardItem({
    required this.icon,
    required this.label,
    required this.category,
    this.onTap,
  });
}

final List<DashboardItem> dashboardItems = [
  DashboardItem(
    icon: Icons.person_add_alt_1_rounded,
    label: 'Create Employee',
    category: "member",
    onTap: () {}, // we will assign dynamically
  ),
  DashboardItem(
    icon: Icons.groups_rounded,
    label: 'My Employees',
    category: "member",
  ),
  DashboardItem(
    icon: Icons.assignment_rounded,
    label: 'My Leads',
    category: "lead",
  ),
  DashboardItem(
    icon: Icons.shopping_bag_rounded,
    label: 'My Purchase',
    category: "shop",
  ),
  DashboardItem(
    icon: Icons.shopping_cart_rounded,
    label: 'Team Purchase',
    category: "shop",
  ),
];
