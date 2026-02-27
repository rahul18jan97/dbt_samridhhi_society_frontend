// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:dbt_samridhhi_society/core/api/api_service.dart';

// class PurchaseSummaryScreen extends StatelessWidget {
//   final Map purchase;

//   const PurchaseSummaryScreen({super.key, required this.purchase});
//   Future<void> downloadInvoice(BuildContext context) async {
//     try {
//       final int purchaseId = int.parse(purchase['purchase_id'].toString());

//       final res = await ApiService.generateInvoice(purchaseId);

//       final String pdfPath = res.data['pdf_url'];

//       final Uri uri = Uri.parse("${ApiService.baseUrl}$pdfPath");

//       if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
//         throw "Could not open PDF";
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text("Invoice failed: $e")));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final List products = purchase['products_json'];

//     return Scaffold(
//       appBar: AppBar(title: const Text("Purchase Summary")),
//       body: Padding(
//         padding: const EdgeInsets.all(12),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text("Purchase ID: ${purchase['purchase_id']}"),
//             Text("Total: ₹${purchase['total_selling_price']}"),
//             const Divider(),

//             Expanded(
//               child: ListView.builder(
//                 itemCount: products.length,
//                 itemBuilder: (context, index) {
//                   final p = products[index];
//                   return ListTile(
//                     title: Text(p['product_name']),
//                     subtitle: Text("Qty: ${p['quantity']} | ₹${p['price']}"),
//                   );
//                 },
//               ),
//             ),

//             SizedBox(
//               width: double.infinity,
//               child: ElevatedButton.icon(
//                 icon: const Icon(Icons.picture_as_pdf),
//                 label: const Text("Download Invoice"),
//                 onPressed: () => downloadInvoice(context),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
// import 'package:flutter/material.dart';
// import 'package:url_launcher/url_launcher.dart';
// import 'package:dbt_samridhhi_society/core/api/api_service.dart';

// class PurchaseSummaryScreen extends StatelessWidget {
//   final Map purchase;

//   const PurchaseSummaryScreen({super.key, required this.purchase});

//   Future<void> downloadInvoice(BuildContext context) async {
//     try {
//       final int purchaseId = int.parse(purchase['purchase_id'].toString());

//       final res = await ApiService.generateInvoice(purchaseId);

//       final String pdfPath = res.data['pdf_url'];
//       final Uri uri = Uri.parse("${ApiService.baseUrl}$pdfPath");

//       if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
//         throw "Could not open PDF";
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text("Invoice failed: $e")));
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final List products = purchase['products_json'] ?? [];

//     /// ======== CALCULATIONS ========
//     double subtotal = 0;
//     double totalGst = 0;

//     for (var p in products) {
//       final double qty = double.tryParse(p['quantity'].toString()) ?? 0;
//       final double price = double.tryParse(p['price'].toString()) ?? 0;
//       final double gstPercent =
//           double.tryParse(p['gst_percent'].toString()) ?? 0;

//       final double itemTotal = qty * price;
//       final double gstAmount = itemTotal * gstPercent / 100;

//       subtotal += itemTotal;
//       totalGst += gstAmount;
//     }

//     final double grandTotal = subtotal + totalGst;

//     return Scaffold(
//       appBar: AppBar(title: const Text("Purchase Summary"), centerTitle: true),
//       body: Column(
//         children: [
//           Expanded(
//             child: SingleChildScrollView(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   _buildHeader(),
//                   const SizedBox(height: 20),
//                   const Text(
//                     "Products",
//                     style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                   ),
//                   const SizedBox(height: 12),

//                   /// ===== PRODUCT LIST =====
//                   ...products.map((p) => _buildProductCard(p)),

//                   const SizedBox(height: 20),

//                   /// ===== TOTAL SECTION =====
//                   _buildTotalSection(subtotal, totalGst, grandTotal),
//                 ],
//               ),
//             ),
//           ),

//           /// ===== STICKY BUTTON =====
//           Container(
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               boxShadow: [
//                 BoxShadow(
//                   blurRadius: 10,
//                   color: Colors.black.withOpacity(0.05),
//                 ),
//               ],
//             ),
//             child: SizedBox(
//               width: double.infinity,
//               height: 50,
//               child: ElevatedButton.icon(
//                 icon: const Icon(Icons.picture_as_pdf),
//                 label: const Text("Download Invoice"),
//                 onPressed: () => downloadInvoice(context),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   /// ================= HEADER =================

//   Widget _buildHeader() {
//     return Card(
//       elevation: 4,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             _infoRow("Bill No", "${purchase['purchase_id']}"),
//             _infoRow("Date", "${purchase['purchase_date']}"),
//             _infoRow("Purchase Type", "${purchase['purchase_type']}"),
//             _infoRow("Payment Method", "${purchase['payment_method']}"),
//             _infoRow("Purchased By", "${purchase['purchase_for_mobile']}"),
//             const SizedBox(height: 10),
//             Row(
//               children: [
//                 const Text(
//                   "Status",
//                   style: TextStyle(
//                     fontWeight: FontWeight.w600,
//                     color: Colors.grey,
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 _statusBadge(purchase['status'] ?? "PENDING"),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   /// ================= PRODUCT CARD =================

//   Widget _buildProductCard(Map p) {
//     final double qty = double.tryParse(p['quantity'].toString()) ?? 0;
//     final double price = double.tryParse(p['price'].toString()) ?? 0;
//     final double mrp = double.tryParse(p['mrp'].toString()) ?? 0;
//     final double discount = double.tryParse(p['discount'].toString()) ?? 0;
//     final double gst = double.tryParse(p['gst_percent'].toString()) ?? 0;

//     final double total = qty * price;

//     return Card(
//       margin: const EdgeInsets.only(bottom: 12),
//       elevation: 3,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
//       child: Padding(
//         padding: const EdgeInsets.all(14),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               p['product_name'],
//               style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
//             ),
//             const SizedBox(height: 8),
//             _infoRow("Product ID", p['product_id']),
//             _infoRow("MRP", "₹ $mrp"),
//             _infoRow("Selling Price", "₹ $price"),
//             _infoRow("Discount", "$discount%"),
//             _infoRow("GST", "$gst%"),
//             _infoRow("Quantity", qty.toString()),
//             const Divider(),
//             _infoRow("Item Total", "₹ $total", isBold: true),
//           ],
//         ),
//       ),
//     );
//   }

//   /// ================= TOTAL SECTION =================

//   Widget _buildTotalSection(double subtotal, double gst, double grandTotal) {
//     return Card(
//       color: Colors.grey.shade100,
//       shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
//       child: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             _infoRow("Subtotal", "₹ ${subtotal.toStringAsFixed(2)}"),
//             _infoRow("Total GST", "₹ ${gst.toStringAsFixed(2)}"),
//             const Divider(),
//             _infoRow(
//               "Grand Total",
//               "₹ ${grandTotal.toStringAsFixed(2)}",
//               isBold: true,
//               big: true,
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   /// ================= COMMON ROW =================

//   Widget _infoRow(
//     String title,
//     String value, {
//     bool isBold = false,
//     bool big = false,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           SizedBox(
//             width: 120,
//             child: Text(
//               title,
//               style: const TextStyle(
//                 fontWeight: FontWeight.w600,
//                 color: Colors.grey,
//               ),
//             ),
//           ),
//           Expanded(
//             child: Text(
//               value,
//               style: TextStyle(
//                 fontWeight: isBold ? FontWeight.bold : null,
//                 fontSize: big ? 18 : 14,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _statusBadge(String status) {
//     Color color = Colors.orange;

//     if (status == "SUCCESS") {
//       color = Colors.green;
//     } else if (status == "FAILED") {
//       color = Colors.red;
//     }

//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.15),
//         borderRadius: BorderRadius.circular(20),
//       ),
//       child: Text(
//         status,
//         style: TextStyle(color: color, fontWeight: FontWeight.bold),
//       ),
//     );
//   }
// }
// Widget _buildDownloadButton(BuildContext context) {
//   return
//   Container(
//     padding: const EdgeInsets.all(16),
//     decoration: const BoxDecoration(
//       color: Colors.white,
//       boxShadow: [
//         BoxShadow(
//           blurRadius: 16,
//           offset: Offset(0, -4),
//           color: Color(0x10000000),
//         ),
//       ],
//     ),
//     child: SizedBox(
//       width: double.infinity,
//       height: 52,
//       child: ElevatedButton.icon(
//         icon: const Icon(Icons.picture_as_pdf, size: 20),
//         label: const Text(
//           "DOWNLOAD INVOICE",
//           style: TextStyle(
//             fontWeight: FontWeight.w700,
//             letterSpacing: 1,
//             fontSize: 14,
//           ),
//         ),
//         style: ElevatedButton.styleFrom(
//           backgroundColor: const Color(0xFF1A1A2E),
//           foregroundColor: Colors.white,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(8),
//           ),
//           elevation: 0,
//         ),
//         onPressed: () => downloadInvoice(context),
//       ),
//     ),
//   );
// }

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:dbt_samridhhi_society/core/api/api_service.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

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
    final List products = purchase['products_json'] ?? [];

    double subtotal = 0;
    double totalGst = 0;

    for (var p in products) {
      final double qty = double.tryParse(p['quantity'].toString()) ?? 0;
      final double price = double.tryParse(p['price'].toString()) ?? 0;
      final double gstPercent =
          double.tryParse(p['gst_percent'].toString()) ?? 0;
      final double itemTotal = qty * price;
      final double gstAmount = itemTotal * gstPercent / 100;
      subtotal += itemTotal;
      totalGst += gstAmount;
    }

    final double grandTotal = subtotal + totalGst;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F0),
      appBar: AppBar(
        title: const Text(
          "Invoice",
          style: TextStyle(
            fontWeight: FontWeight.w800,
            letterSpacing: 2,
            fontSize: 20,
          ),
        ),
        centerTitle: true,
        backgroundColor: const Color(0xFF1A1A2E),
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  _buildMemoHeader(),
                  const SizedBox(height: 16),
                  _buildProductTable(products),
                  const SizedBox(height: 16),
                  _buildTotalSection(subtotal, totalGst, grandTotal),
                  const SizedBox(height: 12),
                  _buildFooterNote(),
                ],
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  blurRadius: 16,
                  offset: Offset(0, -4),
                  color: Color(0x10000000),
                ),
              ],
            ),
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.picture_as_pdf, size: 20),
                label: const Text(
                  "DOWNLOAD INVOICE",
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1,
                    fontSize: 14,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1A1A2E),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                  elevation: 0,
                ),
                onPressed: () => _downloadInvoicePdf(context),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _downloadInvoicePdf(BuildContext context) async {
    final pdf = pw.Document();

    final List products = purchase['products_json'] ?? [];

    double subtotal = 0;
    double totalGst = 0;

    for (var p in products) {
      final double qty = double.tryParse(p['quantity'].toString()) ?? 0;
      final double price = double.tryParse(p['price'].toString()) ?? 0;
      final double gstPercent =
          double.tryParse(p['gst_percent'].toString()) ?? 0;

      final double itemTotal = qty * price;
      final double gstAmount = itemTotal * gstPercent / 100;

      subtotal += itemTotal;
      totalGst += gstAmount;
    }

    final double grandTotal = subtotal + totalGst;

    pdf.addPage(
      pw.MultiPage(
        pageFormat: PdfPageFormat.a4,
        margin: const pw.EdgeInsets.all(24),
        build: (context) => [
          /// ================= HEADER SECTION =================
          pw.Container(
            padding: const pw.EdgeInsets.all(12),
            decoration: pw.BoxDecoration(border: pw.Border.all(width: 1.5)),
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Center(
                  child: pw.Text(
                    "DBT Samriddhi Society",
                    style: pw.TextStyle(
                      fontSize: 14,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                ),

                pw.SizedBox(height: 12),
                pw.Center(
                  child: pw.Text(
                    "PURCHASE DETAILS",
                    style: pw.TextStyle(
                      fontSize: 14,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                ),

                pw.SizedBox(height: 12),

                _pdfMemoRow("Bill No.", "#${purchase['purchase_id']}"),
                _pdfMemoRow("Date", "${purchase['purchase_date']}"),
                _pdfMemoRow("Type", "${purchase['purchase_type']}"),
                _pdfMemoRow("Payment", "DBT Wallet"),
                _pdfMemoRow("Customer", "${purchase['purchase_for_mobile']}"),
                _pdfMemoRow("Status", "${purchase['status']}"),
              ],
            ),
          ),

          pw.SizedBox(height: 20),

          /// ================= ITEMS SECTION =================
          pw.Container(
            decoration: pw.BoxDecoration(border: pw.Border.all(width: 1.5)),
            child: pw.Column(
              children: [
                pw.Container(
                  width: double.infinity,
                  padding: const pw.EdgeInsets.all(8),
                  color: PdfColors.grey300,
                  child: pw.Center(
                    child: pw.Text(
                      "ITEMS",
                      style: pw.TextStyle(
                        fontSize: 13,
                        fontWeight: pw.FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                pw.Table(
                  border: pw.TableBorder.symmetric(
                    inside: const pw.BorderSide(width: 0.5),
                  ),
                  columnWidths: {
                    0: const pw.FlexColumnWidth(3),
                    1: const pw.FlexColumnWidth(1),
                    2: const pw.FlexColumnWidth(2),
                    3: const pw.FlexColumnWidth(2),
                  },
                  children: [
                    /// Table Header
                    pw.TableRow(
                      decoration: const pw.BoxDecoration(
                        color: PdfColors.grey200,
                      ),
                      children: [
                        _pdfCell("ITEM", isHeader: true),
                        _pdfCell("QTY", isHeader: true),
                        _pdfCell("RATE", isHeader: true),
                        _pdfCell("AMOUNT", isHeader: true),
                      ],
                    ),

                    ...products.map((p) {
                      final double qty =
                          double.tryParse(p['quantity'].toString()) ?? 0;
                      final double price =
                          double.tryParse(p['price'].toString()) ?? 0;
                      final double mrp =
                          double.tryParse(p['mrp'].toString()) ?? 0;
                      final double discount =
                          double.tryParse(p['discount'].toString()) ?? 0;
                      final double gst =
                          double.tryParse(p['gst_percent'].toString()) ?? 0;

                      final double itemTotal = qty * price;

                      return pw.TableRow(
                        children: [
                          pw.Padding(
                            padding: const pw.EdgeInsets.all(6),
                            child: pw.Column(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              children: [
                                pw.Text(
                                  p['product_name'] ?? '',
                                  style: pw.TextStyle(
                                    fontWeight: pw.FontWeight.bold,
                                  ),
                                ),
                                pw.SizedBox(height: 2),
                                pw.Text(
                                  "ID: ${p['product_id']}",
                                  style: const pw.TextStyle(fontSize: 9),
                                ),
                                pw.SizedBox(height: 3),
                                pw.Text(
                                  "MRP: Rs.$mrp  |  Disc: $discount%  |  GST: $gst%",
                                  style: const pw.TextStyle(fontSize: 8),
                                ),
                              ],
                            ),
                          ),
                          _pdfCell(qty.toInt().toString()),
                          _pdfCell("Rs.${price.toStringAsFixed(2)}"),
                          _pdfCell("Rs.${itemTotal.toStringAsFixed(2)}"),
                        ],
                      );
                    }).toList(),
                  ],
                ),
              ],
            ),
          ),

          pw.SizedBox(height: 20),

          /// ================= TOTAL SECTION =================
          pw.Container(
            decoration: pw.BoxDecoration(border: pw.Border.all(width: 1.5)),
            child: pw.Column(
              children: [
                pw.Padding(
                  padding: const pw.EdgeInsets.all(12),
                  child: pw.Column(
                    children: [
                      _pdfTotalRow(
                        "Subtotal",
                        "Rs.${subtotal.toStringAsFixed(2)}",
                      ),
                      _pdfTotalRow("GST", "Rs.${totalGst.toStringAsFixed(2)}"),
                    ],
                  ),
                ),

                pw.Container(
                  width: double.infinity,
                  padding: const pw.EdgeInsets.all(12),
                  color: PdfColors.grey300,
                  child: pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                    children: [
                      pw.Text(
                        "GRAND TOTAL",
                        style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                      ),
                      pw.Text(
                        "Rs.${grandTotal.toStringAsFixed(2)}",
                        style: pw.TextStyle(
                          fontSize: 16,
                          fontWeight: pw.FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          pw.SizedBox(height: 30),

          /// ================= FOOTER =================
          pw.Center(
            child: pw.Column(
              children: [
                pw.Text(
                  "Thank you for your purchase with DBT Samriddhi Society!",
                  style: const pw.TextStyle(fontSize: 10),
                ),
                pw.SizedBox(height: 4),
                pw.Text(
                  "This is a computer-generated cash memo.",
                  style: const pw.TextStyle(fontSize: 8),
                ),
              ],
            ),
          ),
        ],
      ),
    );

    await Printing.sharePdf(
      bytes: await pdf.save(),
      filename: "Invoice_${purchase['purchase_id']}.pdf",
    );
  }

  pw.Widget _pdfMemoRow(String title, String value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 3),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [pw.Text(title), pw.Text(value)],
      ),
    );
  }

  pw.Widget _pdfTotalRow(String title, String value) {
    return pw.Padding(
      padding: const pw.EdgeInsets.symmetric(vertical: 2),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [pw.Text(title), pw.Text(value)],
      ),
    );
  }

  pw.Widget _pdfCell(String text, {bool isHeader = false}) {
    return pw.Padding(
      padding: const pw.EdgeInsets.all(6),
      child: pw.Text(
        text,
        style: pw.TextStyle(
          fontSize: isHeader ? 12 : 10,
          fontWeight: isHeader ? pw.FontWeight.bold : pw.FontWeight.normal,
        ),
      ),
    );
  }

  /// ================= MEMO HEADER =================
  Widget _buildMemoHeader() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFF1A1A2E), width: 1.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          // Top accent bar
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: const BoxDecoration(
              color: Color(0xFF1A1A2E),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(6),
                topRight: Radius.circular(6),
              ),
            ),
            child: const Center(
              child: Text(
                "PURCHASE DETAILS",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                  fontSize: 13,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _memoRow("Bill No.", "#${purchase['purchase_id']}"),
                _dashedDivider(),
                _memoRow("Date", "${purchase['purchase_date']}"),
                _dashedDivider(),
                _memoRow("Type", "${purchase['purchase_type']}"),
                _dashedDivider(),
                _memoRow("Payment", "${purchase['payment_method']}"),
                _dashedDivider(),
                _memoRow("Customer", "${purchase['purchase_for_mobile']}"),
                _dashedDivider(),
                const SizedBox(height: 4),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Status",
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xFF666666),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    _statusChip(purchase['status'] ?? "PENDING"),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// ================= PRODUCT TABLE =================
  Widget _buildProductTable(List products) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFF1A1A2E), width: 1.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          // Table header
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 10),
            decoration: const BoxDecoration(
              color: Color(0xFF1A1A2E),
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(6),
                topRight: Radius.circular(6),
              ),
            ),
            child: const Center(
              child: Text(
                "ITEMS",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.5,
                  fontSize: 13,
                ),
              ),
            ),
          ),
          // Column headers
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFFF0F0EA),
              border: Border(bottom: BorderSide(color: Colors.grey.shade300)),
            ),
            child: const Row(
              children: [
                Expanded(
                  flex: 3,
                  child: Text(
                    "ITEM",
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF444444),
                      letterSpacing: 1,
                    ),
                  ),
                ),
                Expanded(
                  flex: 1,
                  child: Text(
                    "QTY",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF444444),
                      letterSpacing: 1,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    "RATE",
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF444444),
                      letterSpacing: 1,
                    ),
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: Text(
                    "AMOUNT",
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF444444),
                      letterSpacing: 1,
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Product rows
          ...products.asMap().entries.map((entry) {
            final int index = entry.key;
            final Map p = entry.value;
            return _buildProductRow(p, index, products.length);
          }),
        ],
      ),
    );
  }

  Widget _buildProductRow(Map p, int index, int total) {
    final double qty = double.tryParse(p['quantity'].toString()) ?? 0;
    final double price = double.tryParse(p['price'].toString()) ?? 0;
    final double mrp = double.tryParse(p['mrp'].toString()) ?? 0;
    final double discount = double.tryParse(p['discount'].toString()) ?? 0;
    final double gst = double.tryParse(p['gst_percent'].toString()) ?? 0;
    final double itemTotal = qty * price;

    final bool isLast = index == total - 1;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: index.isEven ? Colors.white : const Color(0xFFFAFAF7),
        border: isLast
            ? null
            : Border(bottom: BorderSide(color: Colors.grey.shade200)),
        borderRadius: isLast
            ? const BorderRadius.only(
                bottomLeft: Radius.circular(6),
                bottomRight: Radius.circular(6),
              )
            : null,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Main row
          Row(
            children: [
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      p['product_name'] ?? '',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFF1A1A2E),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "ID: ${p['product_id']}",
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey.shade500,
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                flex: 1,
                child: Text(
                  "${qty.toInt()}",
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  "₹${price.toStringAsFixed(2)}",
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              Expanded(
                flex: 2,
                child: Text(
                  "₹${itemTotal.toStringAsFixed(2)}",
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1A1A2E),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          // Sub-details
          Row(
            children: [
              _miniTag("MRP ₹$mrp"),
              const SizedBox(width: 6),
              _miniTag("Disc $discount%"),
              const SizedBox(width: 6),
              _miniTag("GST $gst%"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _miniTag(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: const Color(0xFFE8E8E0),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: Color(0xFF555555),
        ),
      ),
    );
  }

  /// ================= TOTAL SECTION =================
  Widget _buildTotalSection(double subtotal, double gst, double grandTotal) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFF1A1A2E), width: 1.5),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
            child: Column(
              children: [
                _totalRow("Subtotal", "₹${subtotal.toStringAsFixed(2)}"),
                const SizedBox(height: 6),
                _totalRow("GST", "₹${gst.toStringAsFixed(2)}"),
              ],
            ),
          ),
          // Grand total bar
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: const BoxDecoration(
              color: Color(0xFF1A1A2E),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(6),
                bottomRight: Radius.circular(6),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "GRAND TOTAL",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                    letterSpacing: 1,
                  ),
                ),
                Text(
                  "₹${grandTotal.toStringAsFixed(2)}",
                  style: const TextStyle(
                    color: Color(0xFFFFD700),
                    fontWeight: FontWeight.w800,
                    fontSize: 20,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _totalRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            color: Color(0xFF666666),
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Color(0xFF333333),
          ),
        ),
      ],
    );
  }

  /// ================= FOOTER NOTE =================
  Widget _buildFooterNote() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        children: [
          _dashedLine(),
          const SizedBox(height: 8),
          const Text(
            "Thank you for your purchase!",
            style: TextStyle(
              fontSize: 12,
              fontStyle: FontStyle.italic,
              color: Color(0xFF888888),
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            "This is a computer-generated cash memo.",
            style: TextStyle(fontSize: 10, color: Color(0xFFAAAAAA)),
          ),
        ],
      ),
    );
  }

  /// ================= DOWNLOAD BUTTON =================

  /// ================= HELPERS =================

  Widget _memoRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF666666),
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A1A2E),
            ),
          ),
        ],
      ),
    );
  }

  Widget _dashedDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: _dashedLine(),
    );
  }

  Widget _dashedLine() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final boxWidth = constraints.constrainWidth();
        const dashWidth = 4.0;
        const dashSpace = 3.0;
        final dashCount = (boxWidth / (dashWidth + dashSpace)).floor();
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(dashCount, (_) {
            return const SizedBox(
              width: dashWidth,
              height: 1,
              child: DecoratedBox(
                decoration: BoxDecoration(color: Color(0xFFCCCCCC)),
              ),
            );
          }),
        );
      },
    );
  }

  Widget _statusChip(String status) {
    Color bg;
    Color fg;

    if (status == "SUCCESS") {
      bg = const Color(0xFFE6F4EA);
      fg = const Color(0xFF1B8B3E);
    } else if (status == "FAILED") {
      bg = const Color(0xFFFDE8E8);
      fg = const Color(0xFFCC3333);
    } else {
      bg = const Color(0xFFFFF3E0);
      fg = const Color(0xFFE68A00);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: fg.withOpacity(0.3)),
      ),
      child: Text(
        status,
        style: TextStyle(
          color: fg,
          fontWeight: FontWeight.w700,
          fontSize: 12,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
