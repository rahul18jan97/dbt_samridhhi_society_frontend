import 'package:dbt_samridhhi_society/features/dashboard/screens/mobile_recharge_screen.dart';
import 'package:flutter/material.dart';

class RechargeServicesCard extends StatelessWidget {
  const RechargeServicesCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisCount: 4,
          children: [
            _buildItem(
              context,
              Icons.phone_android,
              "Mobile",
              "/recharge-mobile",
            ),
            _buildItem(context, Icons.tv, "DTH", "/recharge-dth"),
            _buildItem(
              context,
              Icons.lightbulb,
              "Electricity",
              "/bill-electricity",
            ),
            _buildItem(context, Icons.water_drop, "Water", "/bill-water"),
          ],
        ),
      ),
    );
  }

  Widget _buildItem(
    BuildContext context,
    IconData icon,
    String title,
    String route,
  ) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const MobileRechargeScreen()),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: Colors.blue.shade50,
            child: Icon(icon, color: Colors.blue),
          ),
          const SizedBox(height: 6),
          Text(title, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
