// import 'package:dbt_samridhhi_society/core/api/api_service.dart';
// import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/purchese_history_summary_screen.dart';
// import 'package:flutter/material.dart';

// class PurchaseHistoryScreen extends StatefulWidget {
//   final String employeeMobile;
//   const PurchaseHistoryScreen({super.key, required this.employeeMobile});

//   @override
//   State<PurchaseHistoryScreen> createState() => _PurchaseHistoryScreenState();
// }

// class _PurchaseHistoryScreenState extends State<PurchaseHistoryScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Purchase History")),
//       body: FutureBuilder(
//         future: ApiService.getPurchaseHistory(widget.employeeMobile),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           if (!snapshot.hasData ||
//               snapshot.data == null ||
//               snapshot.data.data['data'] == null) {
//             return const Center(child: Text("No purchases found"));
//           }

//           final List purchases = snapshot.data.data['data'];

//           return ListView.builder(
//             itemCount: purchases.length,
//             itemBuilder: (context, index) {
//               final p = purchases[index];

//               return Card(
//                 margin: const EdgeInsets.all(12),
//                 child: InkWell(
//                   borderRadius: BorderRadius.circular(12),
//                   onTap: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) => PurchaseSummaryScreen(purchase: p),
//                       ),
//                     );
//                   },
//                   child: Card(
//                     elevation: 4,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     margin: const EdgeInsets.symmetric(
//                       vertical: 8,
//                       horizontal: 4,
//                     ),

//                     child: Padding(
//                       padding: const EdgeInsets.all(16),
//                       child: Column(
//                         children: [
//                           _infoRow("Date", "${p['purchase_date']}"),
//                           Row(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               /// 🔹 LEFT COLUMN
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     _infoRow(
//                                       "Bill Number",
//                                       "${p['purchase_id']}",
//                                     ),
//                                     const SizedBox(height: 6),
//                                     _infoRow(
//                                       "Amount",
//                                       "₹ ${p['total_selling_price']}",
//                                     ),

//                                     const SizedBox(height: 6),
//                                     _infoRow(
//                                       "Purchase By",
//                                       "${p['purchase_for_mobile']}",
//                                     ),
//                                   ],
//                                 ),
//                               ),

//                               const SizedBox(width: 20),

//                               /// 🔹 RIGHT COLUMN
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     _infoRow(
//                                       "Purchase Type",
//                                       "${p['purchase_type']}",
//                                     ),
//                                     const SizedBox(height: 6),
//                                     _infoRow("Payment Method", "Wallet"),
//                                     const SizedBox(height: 6),

//                                     /// 🔥 STATUS BADGE
//                                     // Row(
//                                     //   children: [
//                                     //     const Text(
//                                     //       "Status",
//                                     //       style: TextStyle(
//                                     //         fontWeight: FontWeight.w600,
//                                     //         color: Colors.grey,
//                                     //       ),
//                                     //     ),
//                                     //     const SizedBox(width: 8),
//                                     //     Container(
//                                     //       padding: const EdgeInsets.symmetric(
//                                     //         horizontal: 10,
//                                     //         vertical: 4,
//                                     //       ),
//                                     //       decoration: BoxDecoration(
//                                     //         color: p['status'] == "SUCCESS"
//                                     //             ? Colors.green.withOpacity(0.15)
//                                     //             : Colors.orange.withOpacity(
//                                     //                 0.15,
//                                     //               ),
//                                     //         borderRadius: BorderRadius.circular(
//                                     //           20,
//                                     //         ),
//                                     //       ),
//                                     //       child: Text(
//                                     //         "${p['status']}",
//                                     //         style: TextStyle(
//                                     //           color: p['status'] == "SUCCESS"
//                                     //               ? Colors.green
//                                     //               : Colors.orange,
//                                     //           fontWeight: FontWeight.w600,
//                                     //           fontSize: 12,
//                                     //         ),
//                                     //       ),
//                                     //     ),
//                                     //   ],
//                                     // ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                           Row(
//                             children: [
//                               const Text(
//                                 "Delivery Status",
//                                 style: TextStyle(
//                                   fontWeight: FontWeight.w600,
//                                   color: Colors.grey,
//                                 ),
//                               ),
//                               const SizedBox(width: 8),
//                               Container(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 10,
//                                   vertical: 4,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   borderRadius: BorderRadius.circular(20),
//                                 ),
//                                 child: p['status'] == "SUCCESS"
//                                     ? Text(
//                                         "Product Purchased",
//                                         style: TextStyle(
//                                           fontWeight: FontWeight.w600,
//                                           fontSize: 12,
//                                         ),
//                                       )
//                                     : Text(
//                                         p['status'],
//                                         style: TextStyle(
//                                           fontWeight: FontWeight.w600,
//                                           fontSize: 12,
//                                         ),
//                                       ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }

//   Widget _infoRow(String title, String value) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         SizedBox(
//           width: 110, // Fixed width for alignment
//           child: Text(
//             title,
//             style: const TextStyle(
//               fontWeight: FontWeight.w600,
//               color: Colors.grey,
//               fontSize: 13,
//             ),
//           ),
//         ),
//         Expanded(
//           child: Text(
//             value,
//             style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14),
//           ),
//         ),
//       ],
//     );
//   }
// }
// import 'package:dbt_samridhhi_society/core/api/api_service.dart';
// import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/product_purchase_detail_approval.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/purchese_history_summary_screen.dart';
// import 'package:flutter/material.dart';

// class PurchaseHistoryScreen extends StatefulWidget {
//   final String employeeMobile;
//   const PurchaseHistoryScreen({super.key, required this.employeeMobile});

//   @override
//   State<PurchaseHistoryScreen> createState() => _PurchaseHistoryScreenState();
// }

// class _PurchaseHistoryScreenState extends State<PurchaseHistoryScreen> {
//   static const Color _navy = Color(0xFF1A1A2E);
//   static const Color _cream = Color(0xFFFAF8F5);
//   static const Color _gold = Color(0xFFD4A960);
//   static const Color _grey = Color(0xFF6B7280);

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: _cream,
//       appBar: AppBar(
//         title: const Text(
//           "PURCHASE APPROVALS",
//           style: TextStyle(
//             fontWeight: FontWeight.w800,
//             letterSpacing: 1.2,
//             fontSize: 18,
//           ),
//         ),
//         centerTitle: true,
//         backgroundColor: _navy,
//         foregroundColor: Colors.white,
//         elevation: 0,
//       ),
//       body: FutureBuilder(
//         future: ApiService.getPurchaseRequestApprove(widget.employeeMobile),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return Center(
//               child: CircularProgressIndicator(color: _navy, strokeWidth: 2.5),
//             );
//           }

//           if (!snapshot.hasData ||
//               snapshot.data == null ||
//               snapshot.data.data['data'] == null) {
//             return Center(
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   Icon(
//                     Icons.receipt_long,
//                     size: 64,
//                     color: _grey.withOpacity(0.4),
//                   ),
//                   const SizedBox(height: 12),
//                   Text(
//                     "No purchases found",
//                     style: TextStyle(
//                       color: _grey,
//                       fontSize: 16,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ],
//               ),
//             );
//           }

//           final List purchases = snapshot.data.data['data'];

//           return ListView.builder(
//             padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//             itemCount: purchases.length,
//             itemBuilder: (context, index) {
//               final p = purchases[index];
//               return _buildPurchaseCard(p, index + 1);
//             },
//           );
//         },
//       ),
//     );
//   }

//   Widget _buildPurchaseCard(Map p, int serialNo) {
//     final String status = p['status'] ?? 'PENDING';
//     final bool isSuccess = status == "SUCCESS";
//     final bool isApproved = status == "APPROVED";

//     return GestureDetector(
//       onTap: () {
//         Navigator.push(
//           context,
//           MaterialPageRoute(builder: (_) => PurchaseSummaryScreen(purchase: p)),
//         );
//       },
//       child: Container(
//         margin: const EdgeInsets.only(bottom: 16),
//         decoration: BoxDecoration(
//           color: Colors.white,
//           borderRadius: BorderRadius.circular(4),
//           border: Border.all(color: _navy.withOpacity(0.15), width: 1.5),
//           boxShadow: [
//             BoxShadow(
//               color: _navy.withOpacity(0.06),
//               blurRadius: 12,
//               offset: const Offset(0, 4),
//             ),
//           ],
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: [
//             /// ─── TOP BAR ───
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
//               decoration: BoxDecoration(
//                 color: _navy,
//                 borderRadius: const BorderRadius.only(
//                   topLeft: Radius.circular(3),
//                   topRight: Radius.circular(3),
//                 ),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text(
//                     "BILL #${p['purchase_id']}",
//                     style: const TextStyle(
//                       color: Colors.white,
//                       fontWeight: FontWeight.w700,
//                       fontSize: 14,
//                       letterSpacing: 0.8,
//                     ),
//                   ),
//                   Text(
//                     "${p['purchase_date']}",
//                     style: TextStyle(
//                       color: Colors.white.withOpacity(0.7),
//                       fontSize: 12,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             /// ─── BODY ───
//             Padding(
//               padding: const EdgeInsets.all(16),
//               child: Column(
//                 children: [
//                   /// TWO-COLUMN LAYOUT
//                   Row(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       /// LEFT
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             _label("Amount"),
//                             const SizedBox(height: 2),
//                             Text(
//                               "₹ ${p['total_selling_price']}",
//                               style: TextStyle(
//                                 fontSize: 20,
//                                 fontWeight: FontWeight.w800,
//                                 color: _navy,
//                               ),
//                             ),
//                             const SizedBox(height: 12),
//                             _detailRow(
//                               "Purchase By",
//                               "${p['purchase_for_mobile']}",
//                             ),
//                           ],
//                         ),
//                       ),
//                       const SizedBox(width: 16),

//                       /// RIGHT
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             _detailRow("Type", "${p['purchase_type']}"),
//                             const SizedBox(height: 8),
//                             _detailRow("Payment", "Wallet"),
//                           ],
//                         ),
//                       ),
//                     ],
//                   ),

//                   /// ─── DASHED DIVIDER ───
//                   Padding(
//                     padding: const EdgeInsets.symmetric(vertical: 14),
//                     child: _dashedLine(),
//                   ),

//                   /// ─── STATUS ROW ───
//                 Row(
//   children: [
//     _statusChip(
//       label: "Payment",
//       value: status,
//       color: status == "CANCELLED"
//           ? Colors.red
//           : status == "DELIVERED"
//               ? Colors.green
//               : Colors.orange,
//     ),

//     const Spacer(),

//     if (status != "CANCELLED" && status != "DELIVERED")
//       TextButton.icon(
//         onPressed: () => _confirmCancel(p['purchase_id'].toString()),
//         icon: const Icon(Icons.cancel_outlined, size: 18),
//         label: const Text("Cancel"),
//         style: TextButton.styleFrom(
//           foregroundColor: Colors.red,
//           textStyle: const TextStyle(
//             fontWeight: FontWeight.w600,
//           ),
//         ),
//       ),
//   ],
// ),],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   /// ─── HELPERS ───
// Future<void> _confirmCancel(String purchaseId) async {
//   final confirm = await showDialog<bool>(
//     context: context,
//     builder: (context) => AlertDialog(
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(16),
//       ),
//       title: const Text(
//         "Cancel Purchase?",
//         style: TextStyle(fontWeight: FontWeight.w700),
//       ),
//       content: const Text(
//         "Are you sure you want to cancel this purchase?\n\nThe wallet amount will be refunded.",
//       ),
//       actions: [
//         TextButton(
//           onPressed: () => Navigator.pop(context, false),
//           child: const Text("No"),
//         ),
//         ElevatedButton(
//           style: ElevatedButton.styleFrom(
//             backgroundColor: Colors.red,
//           ),
//           onPressed: () => Navigator.pop(context, true),
//           child: const Text("Yes, Cancel"),
//         ),
//       ],
//     ),
//   );

//   if (confirm == true) {
//     _cancelPurchaseApi(purchaseId);
//   }
// }
// Future<void> _cancelPurchaseApi(String purchaseId) async {
//   try {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (_) => const Center(
//         child: CircularProgressIndicator(),
//       ),
//     );

//     final response = await ApiService.cancelPurchase(
//       productId: purchaseId,
//     );

//     Navigator.pop(context); // remove loader

//     if (response.data['status'] == true) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text("Purchase cancelled successfully"),
//           backgroundColor: Colors.green,
//         ),
//       );

//       setState(() {}); // refresh screen
//     } else {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(response.data['message']),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   } catch (e) {
//     Navigator.pop(context);

//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         content: Text("Error: $e"),
//         backgroundColor: Colors.red,
//       ),
//     );
//   }
// }
//   Widget _label(String text) {
//     return Text(
//       text.toUpperCase(),
//       style: TextStyle(
//         fontSize: 10,
//         fontWeight: FontWeight.w700,
//         color: _grey,
//         letterSpacing: 1.0,
//       ),
//     );
//   }

//   Widget _detailRow(String title, String value) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         _label(title),
//         const SizedBox(height: 2),
//         Text(
//           value,
//           style: TextStyle(
//             fontSize: 13,
//             fontWeight: FontWeight.w600,
//             color: _navy,
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _statusChip({
//     required String label,
//     required String value,
//     required Color color,
//   }) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//       decoration: BoxDecoration(
//         color: color.withOpacity(0.1),
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: color.withOpacity(0.3), width: 1),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Container(
//             width: 6,
//             height: 6,
//             decoration: BoxDecoration(color: color, shape: BoxShape.circle),
//           ),
//           const SizedBox(width: 6),
//           Text(
//             value,
//             style: TextStyle(
//               color: color,
//               fontWeight: FontWeight.w700,
//               fontSize: 11,
//               letterSpacing: 0.3,
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _dashedLine() {
//     return LayoutBuilder(
//       builder: (context, constraints) {
//         final boxWidth = constraints.constrainWidth();
//         const dashWidth = 6.0;
//         const dashSpace = 4.0;
//         final dashCount = (boxWidth / (dashWidth + dashSpace)).floor();
//         return Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: List.generate(dashCount, (_) {
//             return SizedBox(
//               width: dashWidth,
//               height: 1.5,
//               child: DecoratedBox(
//                 decoration: BoxDecoration(color: _navy.withOpacity(0.15)),
//               ),
//             );
//           }),
//         );
//       },
//     );
//   }
// }
import 'package:dbt_samridhhi_society/core/api/api_service.dart';
import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
import 'package:dbt_samridhhi_society/features/dashboard/screens/purchese_history_summary_screen.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class PurchaseHistoryScreen extends StatefulWidget {
  final String employeeMobile;

  const PurchaseHistoryScreen({super.key, required this.employeeMobile});

  @override
  State<PurchaseHistoryScreen> createState() => _PurchaseHistoryScreenState();
}

class _PurchaseHistoryScreenState extends State<PurchaseHistoryScreen> {
  static const Color _navy = Color(0xFF1A1A2E);
  static const Color _cream = Color(0xFFFAF8F5);
  static const Color _gold = Color(0xFFD4A960);
  static const Color _grey = Color(0xFF6B7280);

  late Future<dynamic> _purchaseFuture;

  @override
  void initState() {
    super.initState();
    _loadPurchases();
  }

  void _loadPurchases() {
    _purchaseFuture = ApiService.getPurchaseRequestApprove(
      widget.employeeMobile,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _cream,
      appBar: AppBar(
        title: const Text(
          "PURCHASE HISTORY",
          style: TextStyle(
            fontWeight: FontWeight.w800,
            letterSpacing: 1.2,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        backgroundColor: _navy,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: FutureBuilder<dynamic>(
        future: _purchaseFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(
              child: CircularProgressIndicator(color: _navy, strokeWidth: 2.5),
            );
          }

          if (snapshot.hasError) {
            return const Center(child: Text("Something went wrong"));
          }

          if (!snapshot.hasData ||
              snapshot.data == null ||
              snapshot.data.data == null ||
              snapshot.data.data['data'] == null) {
            return _emptyState();
          }

          final List purchases = List.from(snapshot.data.data['data']);

          if (purchases.isEmpty) {
            return _emptyState();
          }

          return RefreshIndicator(
            onRefresh: () async {
              setState(() {
                _loadPurchases();
              });
            },
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              itemCount: purchases.length,
              itemBuilder: (context, index) {
                final Map<String, dynamic> p = Map<String, dynamic>.from(
                  purchases[index],
                );
                return _buildPurchaseCard(p, index + 1);
              },
            ),
          );
        },
      ),
    );
  }

  Widget _emptyState() {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.receipt_long, size: 64, color: _grey.withOpacity(0.4)),
          const SizedBox(height: 12),
          Text(
            "No purchases found",
            style: TextStyle(
              color: _grey,
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPurchaseCard(Map<String, dynamic> p, int serialNo) {
    final String status = (p['status'] ?? 'PENDING').toString().toUpperCase();

    final Color statusColor = status == "CANCELLED"
        ? Colors.red
        : status == "DELIVERED"
        ? Colors.green
        : status == "REJECTED"
        ? Colors.redAccent
        : Colors.orange;

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => PurchaseSummaryScreen(purchase: p)),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: _navy.withOpacity(0.15), width: 1.5),
          boxShadow: [
            BoxShadow(
              color: _navy.withOpacity(0.06),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            /// TOP BAR
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: const BoxDecoration(
                color: _navy,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(3),
                  topRight: Radius.circular(3),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "BILL #${p['purchase_id'] ?? ''}",
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      letterSpacing: 0.8,
                    ),
                  ),
                  Text(
                    "${p['purchase_date'] ?? ''}",
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.7),
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            /// BODY
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _label("Amount"),
                            const SizedBox(height: 2),
                            Text(
                              "₹ ${p['total_selling_price'] ?? '0'}",
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                                color: _navy,
                              ),
                            ),
                            const SizedBox(height: 12),
                            _detailRow(
                              "Purchase By",
                              "${p['purchase_for_mobile'] ?? ''}",
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _detailRow("Type", "${p['purchase_type'] ?? ''}"),
                            const SizedBox(height: 8),
                            _detailRow("Payment", "Wallet"),
                          ],
                        ),
                      ),
                    ],
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    child: _dashedLine(),
                  ),

                  Row(
                    children: [
                      _statusChip(
                        value: status == "SUCCESS"
                            ? "Sent for Approval"
                            : status,
                        color: statusColor,
                      ),
                      const Spacer(),

                      /// Cancel button only if NOT final state
                      if (status != "CANCELLED" &&
                          status != "DELIVERED" &&
                          status != "REJECTED" &&
                          p['purchase_for_mobile'] ==
                              UserSession.user["mobile_number"])
                        TextButton.icon(
                          onPressed: () =>
                              _confirmCancel(p['purchase_id'].toString()),
                          icon: const Icon(Icons.cancel_outlined, size: 18),
                          label: const Text("Cancel"),
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.red,
                            textStyle: const TextStyle(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmCancel(String purchaseId) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          "Cancel Purchase?",
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
        content: const Text(
          "Are you sure you want to cancel this purchase?\n\nThe wallet amount will be refunded.",
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("No"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Yes, Cancel"),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await _cancelPurchaseApi(purchaseId);
    }
  }

  Future<void> _cancelPurchaseApi(String purchaseId) async {
    try {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) => const Center(child: CircularProgressIndicator()),
      );

      final response = await ApiService.cancelPurchase(productId: purchaseId);

      Navigator.pop(context);

      if (response.data['status'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Purchase cancelled successfully"),
            backgroundColor: Colors.green,
          ),
        );

        setState(() {
          _loadPurchases();
        });
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(response.data['message'] ?? 'Error'),
            backgroundColor: Colors.red,
          ),
        );
      }
    } catch (e) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e"), backgroundColor: Colors.red),
      );
    }
  }

  Widget _label(String text) {
    return Text(
      text.toUpperCase(),
      style: TextStyle(
        fontSize: 10,
        fontWeight: FontWeight.w700,
        color: _grey,
        letterSpacing: 1.0,
      ),
    );
  }

  Widget _detailRow(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _label(title),
        const SizedBox(height: 2),
        Text(
          value,
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: _navy,
          ),
        ),
      ],
    );
  }

  Widget _statusChip({required String value, required Color color}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.3), width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 6,
            height: 6,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
          const SizedBox(width: 6),
          Text(
            value,
            style: TextStyle(
              color: color,
              fontWeight: FontWeight.w700,
              fontSize: 11,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }

  Widget _dashedLine() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final boxWidth = constraints.constrainWidth();
        const dashWidth = 6.0;
        const dashSpace = 4.0;
        final dashCount = (boxWidth / (dashWidth + dashSpace)).floor();
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: List.generate(dashCount, (_) {
            return SizedBox(
              width: dashWidth,
              height: 1.5,
              child: DecoratedBox(
                decoration: BoxDecoration(color: _navy.withOpacity(0.15)),
              ),
            );
          }),
        );
      },
    );
  }
}
