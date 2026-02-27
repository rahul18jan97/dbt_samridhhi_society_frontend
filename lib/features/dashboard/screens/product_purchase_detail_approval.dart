import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
import 'package:dbt_samridhhi_society/features/dashboard/dashboard_screen.dart';
import 'package:dbt_samridhhi_society/features/dashboard/screens/purchase_request_approve_screen.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:dbt_samridhhi_society/core/api/api_service.dart';

class ProductPurchaseApprovalDetail extends StatelessWidget {
  final Map purchase;

  const ProductPurchaseApprovalDetail({super.key, required this.purchase});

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

    final String status = (purchase['status'] ?? "IN_PROCESS")
        .toString()
        .toUpperCase();

    /// 🔥 Final states (no editing allowed)
    final bool isFinalState =
        status == "DELIVERED" || status == "REJECTED" || status == "CANCELLED";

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

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F0),
      appBar: AppBar(
        title: const Text(
          "purchase details",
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
              child:
                  (purchase['status'] != "DELIVERED" &&
                      purchase['status'] != "REJECTED" &&
                      purchase['status'] != "CANCELLED")
                  ? ElevatedButton.icon(
                      icon: const Icon(Icons.picture_as_pdf, size: 20),
                      label: const Text(
                        "Approve / Reject",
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
                      onPressed: () => approverejectDialog(context),
                    )
                  : SizedBox(height: 1),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> approverejectDialog(BuildContext context) async {
    final int purchaseId = int.parse(purchase['purchase_id'].toString());

    String selectedStatus = "IN_PROCESS";
    bool isLoading = false;

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 30),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Update Purchase Status",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF1A1A2E),
                    ),
                  ),
                  const SizedBox(height: 20),

                  DropdownButtonFormField<String>(
                    value: selectedStatus,
                    decoration: InputDecoration(
                      labelText: "Select Status",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: "IN_PROCESS",
                        child: Text("In Process"),
                      ),
                      DropdownMenuItem(
                        value: "APPROVED",
                        child: Text("Approve Now"),
                      ),
                      DropdownMenuItem(
                        value: "DELIVERED",
                        child: Text("Mark Delivered"),
                      ),
                      DropdownMenuItem(
                        value: "REJECTED",
                        child: Text("Reject Now"),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() {
                        selectedStatus = value!;
                      });
                    },
                  ),
                  const SizedBox(height: 24),

                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1A1A2E),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: isLoading
                          ? null
                          : () async {
                              final confirm = await showDialog<bool>(
                                context: context,
                                builder: (context) => AlertDialog(
                                  title: const Text("Confirm Action"),
                                  content: const Text(
                                    "Are you sure you want to update this purchase status?",
                                  ),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(context, false),
                                      child: const Text("Cancel"),
                                    ),
                                    ElevatedButton(
                                      onPressed: () =>
                                          Navigator.pop(context, true),
                                      child: const Text("Yes"),
                                    ),
                                  ],
                                ),
                              );

                              if (confirm == true) {
                                try {
                                  setState(() => isLoading = true);

                                  await ApiService.updatePurchaseRequestStatus(
                                    UserSession.user['mobile_number'],
                                    purchaseId,
                                    selectedStatus,
                                  );
                                  selectedStatus == "REJECTED"
                                      ? await ApiService.cancelPurchase(
                                          productId: purchase['purchase_id'],
                                        )
                                      : null;

                                  Navigator.pop(context);

                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        "Purchase status updated successfully",
                                      ),
                                      backgroundColor: Colors.green,
                                    ),
                                  );
                                  Navigator.push(
                                    // ignore: use_build_context_synchronously
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          PurchaseRequestApproveScreen(
                                            employeeMobile: UserSession
                                                .user['mobile_number'],
                                          ),
                                    ),
                                  );
                                } catch (e) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text("Error: $e"),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                } finally {
                                  setState(() => isLoading = false);
                                }
                              }
                            },
                      child: isLoading
                          ? const CircularProgressIndicator(
                              color: Colors.white,
                              strokeWidth: 2,
                            )
                          : const Text("Submit"),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _statusChip(String status) {
    status = status.toUpperCase();

    Color bg;
    Color fg;

    switch (status) {
      case "DELIVERED":
        bg = const Color(0xFFE6F4EA);
        fg = const Color(0xFF1B8B3E);
        break;
      case "REJECTED":
      case "CANCELLED":
        bg = const Color(0xFFFDE8E8);
        fg = const Color(0xFFCC3333);
        break;
      case "APPROVED":
        bg = const Color(0xFFE3F2FD);
        fg = const Color(0xFF1565C0);
        break;
      case "IN_PROCESS":
        bg = const Color(0xFFFFF3E0);
        fg = const Color(0xFFE68A00);
        break;
      default:
        bg = const Color(0xFFE0E0E0);
        fg = const Color(0xFF555555);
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
        style: TextStyle(color: fg, fontWeight: FontWeight.w700, fontSize: 12),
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
}
