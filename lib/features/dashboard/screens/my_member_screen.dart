import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:dbt_samridhhi_society/core/provider/my_member_provider.dart';
import 'package:dbt_samridhhi_society/features/dashboard/screens/purchese_history_screen.dart';

class MyMembersScreen extends StatefulWidget {
  final String supervisorMobile;

  const MyMembersScreen({super.key, required this.supervisorMobile});

  @override
  State<MyMembersScreen> createState() => _MyMembersScreenState();
}

class _MyMembersScreenState extends State<MyMembersScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      context.read<MyMembersProvider>().fetchMembers(
        supervisorMobile: widget.supervisorMobile,
      );
    });
  }

  Future<void> makePhoneCall(String phone) async {
    final Uri launchUri = Uri(scheme: 'tel', path: phone);
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<MyMembersProvider>();
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(title: const Text("My Members"), elevation: 0),
      body: Column(
        children: [
          /// 🔍 SEARCH BAR
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: "Search by name or mobile",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: isDark ? Colors.grey.shade900 : Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
              onChanged: (value) {
                provider.fetchMembers(
                  supervisorMobile: widget.supervisorMobile,
                  search: value,
                );
              },
            ),
          ),

          /// 📋 MEMBER LIST
          Expanded(
            child: provider.isLoading
                ? const Center(child: CircularProgressIndicator())
                : provider.members.isEmpty
                ? const Center(child: Text("No Members Found"))
                : RefreshIndicator(
                    onRefresh: () => provider.fetchMembers(
                      supervisorMobile: widget.supervisorMobile,
                      search: _searchController.text,
                    ),
                    child: ListView.builder(
                      padding: const EdgeInsets.only(bottom: 10),
                      itemCount: provider.members.length,
                      itemBuilder: (context, index) {
                        final member = provider.members[index];

                        return Container(
                          margin: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: theme.cardColor,
                            borderRadius: BorderRadius.circular(16),
                            boxShadow: isDark
                                ? []
                                : [
                                    BoxShadow(
                                      color: Colors.grey.shade300,
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              /// 🔹 TOP ROW (COMPACT)
                              Row(
                                children: [
                                  CircleAvatar(
                                    radius: 20,
                                    backgroundColor: theme.primaryColor
                                        .withOpacity(0.15),
                                    child: Text(
                                      member.fullName[0].toUpperCase(),
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: theme.primaryColor,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),

                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          member.fullName,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(
                                          member.mobileNumber,
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: theme
                                                .textTheme
                                                .bodySmall
                                                ?.color,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  _statusBadge(member.status),
                                ],
                              ),

                              const SizedBox(height: 10),

                              /// 🔹 MONTHLY SPEND BAR
                              _monthlySpendBar(member.monthlySpend),

                              const SizedBox(height: 10),

                              /// 🔹 WALLET ROW (COMPACT)
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  _walletItem(
                                    "Main Balance",
                                    member.mainBalance,
                                  ),
                                  _walletItem(
                                    "Purchase Cashback",
                                    member.purchaseCashback / 2,
                                  ),
                                  _walletItem(
                                    "Other Cashback",
                                    member.otherCashback / 2,
                                  ),
                                ],
                              ),

                              const SizedBox(height: 8),

                              /// 🔹 ACTION ROW
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "Emp: ${member.empCode}",
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: theme.textTheme.bodySmall?.color,
                                    ),
                                  ),
                                  Row(
                                    children: [
                                      IconButton(
                                        icon: const Icon(
                                          Icons.call,
                                          size: 20,
                                          color: Colors.green,
                                        ),
                                        onPressed: () =>
                                            makePhoneCall(member.mobileNumber),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (_) =>
                                                  PurchaseHistoryScreen(
                                                    employeeMobile:
                                                        member.mobileNumber,
                                                  ),
                                            ),
                                          );
                                        },
                                        child: const Text("History"),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  /// 🔹 STATUS BADGE
  Widget _statusBadge(String status) {
    final isActive = status.toLowerCase() == "active";

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isActive
            ? Colors.green.withOpacity(0.15)
            : Colors.red.withOpacity(0.15),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: isActive ? Colors.green : Colors.red,
        ),
      ),
    );
  }

  /// 🔹 WALLET ITEM
  Widget _walletItem(String title, double value) {
    return Column(
      children: [
        Text(
          "₹${value.toStringAsFixed(0)}",
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        Text(title, style: const TextStyle(fontSize: 11)),
      ],
    );
  }

  /// 🔹 MONTHLY SPEND BAR
  Widget _monthlySpendBar(double spend) {
    double progress = (spend / 500).clamp(0, 1);

    Color barColor;
    if (spend < 100) {
      barColor = Colors.red;
    } else if (spend < 200) {
      barColor = Colors.orange;
    } else if (spend < 300) {
      barColor = Colors.amber;
    } else if (spend < 400) {
      barColor = Colors.lightGreen;
    } else {
      barColor = Colors.green;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("Monthly Spend", style: TextStyle(fontSize: 12)),
            Text(
              "₹${spend.toStringAsFixed(0)} / 500",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: barColor,
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 6,
            backgroundColor: Colors.grey.shade300,
            valueColor: AlwaysStoppedAnimation(barColor),
          ),
        ),
      ],
    );
  }
}
