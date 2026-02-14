import 'package:dbt_samridhhi_society/core/api/api_service.dart';
import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
import 'package:dbt_samridhhi_society/features/dashboard/screens/purchese_history_summary_screen.dart';
import 'package:flutter/material.dart';

class PurchaseHistoryScreen extends StatefulWidget {
  final String employeeMobile;
  const PurchaseHistoryScreen({super.key, required this.employeeMobile});

  @override
  State<PurchaseHistoryScreen> createState() => _PurchaseHistoryScreenState();
}

class _PurchaseHistoryScreenState extends State<PurchaseHistoryScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Purchase History")),
      body: FutureBuilder(
        future: ApiService.getPurchaseHistory(widget.employeeMobile),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData ||
              snapshot.data == null ||
              snapshot.data.data['data'] == null) {
            return const Center(child: Text("No purchases found"));
          }

          final List purchases = snapshot.data.data['data'];

          return ListView.builder(
            itemCount: purchases.length,
            itemBuilder: (context, index) {
              final p = purchases[index];

              return Card(
                margin: const EdgeInsets.all(12),
                child: ListTile(
                  title: Text("Purchase #${p['purchase_id']}"),
                  subtitle: Text(
                    "₹${p['total_selling_price']} • ${p['purchase_type']}",
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.receipt_long),
                    onPressed: () {
                      // ✅ USE EXISTING DATA
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => PurchaseSummaryScreen(
                            purchase: p, // ✅ SINGLE MAP
                          ),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
