import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:dbt_samridhhi_society/core/api/api_service.dart';

class PurchaseSummaryScreen extends StatelessWidget {
  final Map purchase;

  const PurchaseSummaryScreen({super.key, required this.purchase});
  Future<void> downloadInvoice(BuildContext context) async {
    try {
      final int purchaseId = int.parse(purchase['purchase_id'].toString());

      final res = await ApiService.generateInvoice(purchaseId);

      final String pdfPath = res.data['pdf_url'];

      final Uri uri = Uri.parse("${ApiService.baseUrl}$pdfPath");

      if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
        throw "Could not open PDF";
      }
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Invoice failed: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final List products = purchase['products_json'];

    return Scaffold(
      appBar: AppBar(title: const Text("Purchase Summary")),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Purchase ID: ${purchase['purchase_id']}"),
            Text("Total: ₹${purchase['total_selling_price']}"),
            const Divider(),

            Expanded(
              child: ListView.builder(
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final p = products[index];
                  return ListTile(
                    title: Text(p['product_name']),
                    subtitle: Text("Qty: ${p['quantity']} | ₹${p['price']}"),
                  );
                },
              ),
            ),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.picture_as_pdf),
                label: const Text("Download Invoice"),
                onPressed: () => downloadInvoice(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
