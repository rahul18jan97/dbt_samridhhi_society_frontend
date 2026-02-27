// import 'package:dbt_samridhhi_society/core/api/api_service.dart';
// import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/widgets/checkout_popup.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/dashboard_screen.dart';
// import 'package:flutter/material.dart';

// class CartScreen extends StatefulWidget {
//   const CartScreen({super.key});

//   @override
//   State<CartScreen> createState() => _CartScreenState();
// }

// class _CartScreenState extends State<CartScreen> {
//   List<dynamic> cartItems = [];
//   bool isLoading = true;

//   double totalMrp = 0;
//   double totalSelling = 0;
//   double totalDiscount = 0;
//   double totalGst = 0;
//   double totalPayable = 0;
//   double totalOffPercent = 0;

//   @override
//   void initState() {
//     super.initState();
//     fetchCartItems();
//   }

//   Future<void> fetchCartItems() async {
//     try {
//       final response = await ApiService.viewCart(
//         UserSession.user['mobile_number'],
//       );

//       if (response.data['status'] == true) {
//         cartItems = response.data['data'] ?? [];
//         calculateTotals();
//       }
//     } catch (e) {
//       debugPrint("Cart Fetch Error: $e");
//     }

//     setState(() => isLoading = false);
//   }

//   void calculateTotals() {
//     totalMrp = 0;
//     totalSelling = 0;
//     totalDiscount = 0;
//     totalGst = 0;

//     for (var item in cartItems) {
//       final qty = double.tryParse(item['quantity'].toString()) ?? 0;
//       final mrp = double.tryParse(item['product_mrp'].toString()) ?? 0;
//       final price = double.tryParse(item['product_price'].toString()) ?? 0;
//       final discount =
//           double.tryParse(item['product_discount'].toString()) ?? 0;
//       final gstPercent =
//           double.tryParse(item['product_gst_percent'].toString()) ?? 0;

//       totalMrp += mrp * qty;
//       totalSelling += (price - (price * gstPercent / 100)) * qty;
//       totalDiscount += discount * qty;
//       totalGst += (price * gstPercent / 100) * qty;
//     }

//     totalPayable = totalSelling + totalGst;

//     if (totalMrp > 0) {
//       totalOffPercent = ((totalMrp - totalSelling) / totalMrp) * 100;
//     }
//   }

//   Future<void> updateQuantity(String productId, double quantity) async {
//     await ApiService.updateCart(
//       mobile: UserSession.user['mobile_number'],
//       productId: productId,
//       quantity: quantity,
//     );
//     fetchCartItems();
//   }

//   Future<void> deleteItem(String productId) async {
//     await ApiService.deleteCart(
//       mobile: UserSession.user['mobile_number'],
//       productId: productId,
//     );
//     fetchCartItems();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: SafeArea(
//         child: isLoading
//             ? const Center(child: CircularProgressIndicator())
//             : cartItems.isEmpty
//             ? CustomScrollView(
//                 slivers: [
//                   SliverToBoxAdapter(
//                     child: Padding(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 16,
//                         vertical: 12,
//                       ),
//                       child: Row(
//                         children: [
//                           InkWell(
//                             onTap: () => Navigator.pushAndRemoveUntil(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (_) => const DashboardScreen(),
//                               ),
//                               (_) => false,
//                             ),
//                             borderRadius: BorderRadius.circular(30),
//                             child: Container(
//                               padding: const EdgeInsets.all(8),
//                               decoration: BoxDecoration(
//                                 color: Colors.grey.shade200,
//                                 shape: BoxShape.circle,
//                               ),
//                               child: const Icon(Icons.arrow_back),
//                             ),
//                           ),
//                           const SizedBox(width: 16),
//                           const Text(
//                             "My Cart",
//                             style: TextStyle(
//                               fontSize: 22,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                   SliverToBoxAdapter(
//                     child: const Center(child: Text("Your cart is empty")),
//                   ),
//                 ],
//               )
//             : CustomScrollView(
//                 slivers: [
//                   /// 🔙 HEADER
//                   SliverToBoxAdapter(
//                     child: Padding(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 16,
//                         vertical: 12,
//                       ),
//                       child: Row(
//                         children: [
//                           InkWell(
//                             onTap: () => Navigator.pushAndRemoveUntil(
//                               context,
//                               MaterialPageRoute(
//                                 builder: (_) => const DashboardScreen(),
//                               ),
//                               (_) => false,
//                             ),
//                             borderRadius: BorderRadius.circular(30),
//                             child: Container(
//                               padding: const EdgeInsets.all(8),
//                               decoration: BoxDecoration(
//                                 color: Colors.grey.shade200,
//                                 shape: BoxShape.circle,
//                               ),
//                               child: const Icon(Icons.arrow_back),
//                             ),
//                           ),
//                           const SizedBox(width: 16),
//                           const Text(
//                             "My Cart",
//                             style: TextStyle(
//                               fontSize: 22,
//                               fontWeight: FontWeight.bold,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),

//                   /// 🛒 CART ITEMS
//                   SliverList(
//                     delegate: SliverChildBuilderDelegate((context, index) {
//                       final item = cartItems[index];
//                       final price =
//                           double.tryParse(item['product_price'].toString()) ??
//                           0;
//                       final qty =
//                           double.tryParse(item['quantity'].toString()) ?? 1;

//                       return Card(
//                         margin: const EdgeInsets.symmetric(
//                           horizontal: 12,
//                           vertical: 8,
//                         ),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child: Padding(
//                           padding: const EdgeInsets.all(12),
//                           child: Row(
//                             children: [
//                               ClipRRect(
//                                 borderRadius: BorderRadius.circular(8),
//                                 child: Image.network(
//                                   item['product_image'] ?? '',
//                                   height: 80,
//                                   width: 80,
//                                   fit: BoxFit.cover,
//                                   errorBuilder: (_, __, ___) =>
//                                       const Icon(Icons.image, size: 60),
//                                 ),
//                               ),
//                               const SizedBox(width: 12),
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       item['product_name'] ?? '',
//                                       style: const TextStyle(
//                                         fontSize: 16,
//                                         fontWeight: FontWeight.w600,
//                                       ),
//                                     ),
//                                     const SizedBox(height: 6),
//                                     Text(
//                                       "₹${price.toStringAsFixed(2)}",
//                                       style: const TextStyle(
//                                         color: Colors.green,
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                     ),
//                                     Row(
//                                       children: [
//                                         IconButton(
//                                           icon: const Icon(
//                                             Icons.remove_circle_outline,
//                                           ),
//                                           onPressed: qty > 1
//                                               ? () => updateQuantity(
//                                                   item['product_id'],
//                                                   qty - 1,
//                                                 )
//                                               : null,
//                                         ),
//                                         Text(qty.toStringAsFixed(0)),
//                                         IconButton(
//                                           icon: const Icon(
//                                             Icons.add_circle_outline,
//                                           ),
//                                           onPressed: () => updateQuantity(
//                                             item['product_id'],
//                                             qty + 1,
//                                           ),
//                                         ),
//                                       ],
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                               IconButton(
//                                 icon: const Icon(
//                                   Icons.delete,
//                                   color: Colors.red,
//                                 ),
//                                 onPressed: () => deleteItem(item['product_id']),
//                               ),
//                             ],
//                           ),
//                         ),
//                       );
//                     }, childCount: cartItems.length),
//                   ),

//                   /// 🧾 PRICE SUMMARY
//                   SliverToBoxAdapter(
//                     child: Padding(
//                       padding: const EdgeInsets.all(16),
//                       child: _priceSummary(context),
//                     ),
//                   ),
//                 ],
//               ),
//       ),
//     );
//   }

//   Widget _priceSummary(BuildContext context) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         const Text(
//           "Price Details",
//           style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//         ),
//         const SizedBox(height: 12),
//         _priceRow("Total MRP", "₹${totalMrp.toStringAsFixed(2)}", context),
//         _priceRow(
//           "Selling Price",
//           "₹${totalSelling.toStringAsFixed(2)}",
//           context,
//           trailing: totalOffPercent > 0
//               ? Text(
//                   "${totalOffPercent.toStringAsFixed(0)}% OFF",
//                   style: const TextStyle(color: Colors.green),
//                 )
//               : null,
//         ),
//         _priceRow("GST", "₹${totalGst.toStringAsFixed(2)}", context),
//         const Divider(),
//         _priceRow(
//           "Extra Cashback",
//           "- ₹${totalDiscount.toStringAsFixed(2)}",
//           context,
//           valueColor: Colors.green,
//         ),
//         const SizedBox(height: 14),
//         const Divider(),

//         /// 🟢 SAVINGS INFO
//         Container(
//           padding: const EdgeInsets.all(10),
//           decoration: BoxDecoration(
//             color: Colors.green.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(8),
//           ),
//           child: Text(
//             "You will save ₹${(totalMrp - totalSelling).toStringAsFixed(2)} on this order",
//             style: const TextStyle(
//               color: Colors.green,
//               fontWeight: FontWeight.w500,
//             ),
//           ),
//         ),
//         const SizedBox(height: 16),
//         const Divider(),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             const Text(
//               "Total Payable",
//               style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//             ),
//             Text(
//               "₹${totalPayable.toStringAsFixed(2)}",
//               style: const TextStyle(
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//                 color: Colors.green,
//               ),
//             ),
//           ],
//         ),
//         const SizedBox(height: 16),
//         SizedBox(
//           width: double.infinity,
//           height: 50,
//           child: ElevatedButton(
//             style: ElevatedButton.styleFrom(
//               backgroundColor: Colors.orange,
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(10),
//               ),
//             ),
//             onPressed: () {
//               showModalBottomSheet(
//                 context: context,
//                 isScrollControlled: true,
//                 shape: const RoundedRectangleBorder(
//                   borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
//                 ),
//                 builder: (_) => CheckoutPopup(
//                   totalMrp: totalMrp,
//                   totalSelling: totalSelling,
//                   totalDiscount: totalDiscount,
//                   totalGst: totalGst,
//                   totalPayable: totalPayable,
//                 ),
//               );
//             },

//             child: const Text(
//               "Proceed to Checkout",
//               style: TextStyle(fontWeight: FontWeight.bold),
//             ),
//           ),
//         ),
//       ],
//     );
//   }

//   Widget _priceRow(
//     String label,
//     String value,
//     BuildContext context, {
//     Widget? trailing,
//     Color? valueColor,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 6),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(label),
//           Row(
//             children: [
//               Text(
//                 value,
//                 style: TextStyle(
//                   fontWeight: FontWeight.w600,
//                   color: valueColor,
//                 ),
//               ),
//               if (trailing != null) ...[const SizedBox(width: 8), trailing],
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
import 'package:dbt_samridhhi_society/core/api/api_service.dart';
import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
import 'package:dbt_samridhhi_society/features/dashboard/widgets/checkout_popup.dart';
import 'package:dbt_samridhhi_society/features/dashboard/dashboard_screen.dart';
import 'package:flutter/material.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  List<dynamic> cartItems = [];
  bool isLoading = true;

  double totalMrp = 0;
  double totalSelling = 0;
  double totalDiscount = 0;
  double totalGst = 0;
  double totalPayable = 0;
  double totalOffPercent = 0;

  @override
  void initState() {
    super.initState();
    fetchCartItems();
  }

  Future<void> fetchCartItems() async {
    try {
      final response = await ApiService.viewCart(
        UserSession.user['mobile_number'],
      );
      if (response.data['status'] == true) {
        cartItems = response.data['data'] ?? [];
        calculateTotals();
      }
    } catch (e) {
      debugPrint("Cart Fetch Error: $e");
    }
    if (mounted) setState(() => isLoading = false);
  }

  void calculateTotals() {
    totalMrp = 0;
    totalSelling = 0;
    totalDiscount = 0;
    totalGst = 0;

    for (var item in cartItems) {
      final qty = double.tryParse(item['quantity'].toString()) ?? 0;
      final mrp = double.tryParse(item['product_mrp'].toString()) ?? 0;
      final price = double.tryParse(item['product_price'].toString()) ?? 0;
      final discount =
          double.tryParse(item['product_discount'].toString()) ?? 0;
      final gstPercent =
          double.tryParse(item['product_gst_percent'].toString()) ?? 0;

      totalMrp += mrp * qty;
      totalSelling += (price - (price * gstPercent / 100)) * qty;
      totalDiscount += discount * qty;
      totalGst += (price * gstPercent / 100) * qty;
    }

    totalPayable = totalSelling + totalGst;
    if (totalMrp > 0) {
      totalOffPercent = ((totalMrp - totalSelling) / totalMrp) * 100;
    }
  }

  Future<void> updateQuantity(String productId, double quantity) async {
    await ApiService.updateCart(
      mobile: UserSession.user['mobile_number'],
      productId: productId,
      quantity: quantity,
    );
    fetchCartItems();
  }

  Future<void> deleteItem(String productId) async {
    await ApiService.deleteCart(
      mobile: UserSession.user['mobile_number'],
      productId: productId,
    );
    fetchCartItems();
  }

  void _goBack() {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const DashboardScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: SafeArea(
        child: isLoading
            ? Center(
                child: CircularProgressIndicator(
                  color: theme.colorScheme.primary,
                  strokeWidth: 2.5,
                ),
              )
            : Column(
                children: [
                  // Header
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                    child: Row(
                      children: [
                        _CircleIconButton(
                          icon: Icons.arrow_back_ios_new_rounded,
                          onTap: _goBack,
                        ),
                        const SizedBox(width: 16),
                        Text(
                          "My Cart",
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const Spacer(),
                        if (cartItems.isNotEmpty)
                          Text(
                            "${cartItems.length} item${cartItems.length > 1 ? 's' : ''}",
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.colorScheme.onSurface.withOpacity(
                                0.45,
                              ),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                      ],
                    ),
                  ),

                  // Content
                  Expanded(
                    child: cartItems.isEmpty
                        ? _buildEmptyState(theme)
                        : CustomScrollView(
                            slivers: [
                              // Cart Items
                              SliverPadding(
                                padding: const EdgeInsets.fromLTRB(
                                  16,
                                  8,
                                  16,
                                  0,
                                ),
                                sliver: SliverList(
                                  delegate: SliverChildBuilderDelegate((
                                    context,
                                    index,
                                  ) {
                                    return Padding(
                                      padding: const EdgeInsets.only(
                                        bottom: 12,
                                      ),
                                      child: _CartItemCard(
                                        item: cartItems[index],
                                        onUpdateQuantity: updateQuantity,
                                        onDelete: deleteItem,
                                      ),
                                    );
                                  }, childCount: cartItems.length),
                                ),
                              ),

                              // Price Summary
                              SliverToBoxAdapter(
                                child: Padding(
                                  padding: const EdgeInsets.all(16),
                                  child: _buildPriceSummary(theme),
                                ),
                              ),

                              const SliverToBoxAdapter(
                                child: SizedBox(height: 100),
                              ),
                            ],
                          ),
                  ),
                ],
              ),
      ),

      // Sticky Checkout Button
      bottomNavigationBar: cartItems.isNotEmpty && !isLoading
          ? _buildCheckoutBar(theme)
          : null,
    );
  }

  Widget _buildEmptyState(ThemeData theme) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest.withOpacity(0.4),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.shopping_cart_outlined,
              size: 48,
              color: theme.colorScheme.onSurface.withOpacity(0.2),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            "Your cart is empty",
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Browse products and add items to get started",
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withOpacity(0.45),
            ),
          ),
          const SizedBox(height: 32),
          FilledButton.tonal(
            onPressed: _goBack,
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 14),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
            child: const Text(
              "Start Shopping",
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPriceSummary(ThemeData theme) {
    final savings = totalMrp - totalSelling;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withOpacity(0.3),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Price Details",
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
              letterSpacing: -0.3,
            ),
          ),
          const SizedBox(height: 16),

          _PriceRow(
            label: "Total MRP",
            value: "₹${totalMrp.toStringAsFixed(2)}",
          ),
          _PriceRow(
            label: "Selling Price",
            value: "₹${totalSelling.toStringAsFixed(2)}",
            trailing: totalOffPercent > 0
                ? Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFF10B981).withOpacity(0.1),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      "${totalOffPercent.toStringAsFixed(0)}% OFF",
                      style: const TextStyle(
                        color: Color(0xFF10B981),
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  )
                : null,
          ),
          _PriceRow(label: "GST", value: "₹${totalGst.toStringAsFixed(2)}"),

          Divider(
            color: theme.colorScheme.outlineVariant.withOpacity(0.3),
            height: 24,
          ),

          _PriceRow(
            label: "Extra Cashback",
            value: "- ₹${totalDiscount.toStringAsFixed(2)}",
            valueColor: const Color(0xFF10B981),
          ),

          const SizedBox(height: 12),

          // Savings Banner
          if (savings > 0)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF10B981).withOpacity(0.08),
                    const Color(0xFF10B981).withOpacity(0.03),
                  ],
                ),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFF10B981).withOpacity(0.15),
                ),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.celebration_outlined,
                    color: Color(0xFF10B981),
                    size: 20,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "You save ₹${savings.toStringAsFixed(2)} on this order!",
                      style: const TextStyle(
                        color: Color(0xFF10B981),
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCheckoutBar(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Total",
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurface.withOpacity(0.5),
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  "₹${totalPayable.toStringAsFixed(2)}",
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.5,
                  ),
                ),
              ],
            ),
            const SizedBox(width: 24),
            Expanded(
              child: FilledButton(
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(24),
                      ),
                    ),
                    builder: (_) => CheckoutPopup(
                      totalMrp: totalMrp,
                      totalSelling: totalSelling,
                      totalDiscount: totalDiscount,
                      totalGst: totalGst,
                      totalPayable: totalPayable,
                    ),
                  );
                },
                style: FilledButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: theme.colorScheme.onPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  textStyle: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.3,
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text("Checkout"),
                    SizedBox(width: 8),
                    Icon(Icons.arrow_forward_rounded, size: 18),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─── Cart Item Card ──────────────────────────────────────────────

class _CartItemCard extends StatelessWidget {
  final dynamic item;
  final Future<void> Function(String, double) onUpdateQuantity;
  final Future<void> Function(String) onDelete;

  const _CartItemCard({
    required this.item,
    required this.onUpdateQuantity,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final name = item['product_name'] ?? '';
    final price = double.tryParse(item['product_price'].toString()) ?? 0;
    final mrp = double.tryParse(item['product_mrp'].toString()) ?? 0;
    final qty = double.tryParse(item['quantity'].toString()) ?? 1;
    final productId = item['product_id'] as String;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withOpacity(0.25),
        ),
      ),
      child: Row(
        children: [
          // Image
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest.withOpacity(0.3),
              borderRadius: BorderRadius.circular(12),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                item['product_image'] ?? '',
                fit: BoxFit.contain,
                errorBuilder: (_, __, ___) => Center(
                  child: Icon(
                    Icons.image_outlined,
                    size: 32,
                    color: theme.colorScheme.onSurface.withOpacity(0.15),
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(width: 14),

          // Details
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Text(
                      "₹${price.toStringAsFixed(0)}",
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                      ),
                    ),
                    if (mrp > price) ...[
                      const SizedBox(width: 6),
                      Text(
                        "₹${mrp.toStringAsFixed(0)}",
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurface.withOpacity(0.35),
                          decoration: TextDecoration.lineThrough,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 10),

                // Quantity Stepper
                Row(
                  children: [
                    _QuantityStepper(
                      quantity: qty,
                      onDecrement: qty > 1
                          ? () => onUpdateQuantity(productId, qty - 1)
                          : null,
                      onIncrement: () => onUpdateQuantity(productId, qty + 1),
                    ),
                    const Spacer(),
                    _CircleIconButton(
                      icon: Icons.delete_outline_rounded,
                      onTap: () => onDelete(productId),
                      size: 34,
                      color: theme.colorScheme.error.withOpacity(0.08),
                      iconColor: theme.colorScheme.error,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Quantity Stepper ────────────────────────────────────────────

class _QuantityStepper extends StatelessWidget {
  final double quantity;
  final VoidCallback? onDecrement;
  final VoidCallback onIncrement;

  const _QuantityStepper({
    required this.quantity,
    required this.onDecrement,
    required this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 34,
      decoration: BoxDecoration(
        color: theme.colorScheme.primary.withOpacity(0.06),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onDecrement,
              borderRadius: BorderRadius.circular(10),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                child: Icon(
                  Icons.remove,
                  size: 16,
                  color: onDecrement != null
                      ? theme.colorScheme.primary
                      : theme.colorScheme.onSurface.withOpacity(0.2),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Text(
              quantity.toStringAsFixed(0),
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: theme.colorScheme.primary,
              ),
            ),
          ),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: onIncrement,
              borderRadius: BorderRadius.circular(10),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                child: Icon(
                  Icons.add,
                  size: 16,
                  color: theme.colorScheme.primary,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─── Circle Icon Button ─────────────────────────────────────────

class _CircleIconButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;
  final double size;
  final Color? color;
  final Color? iconColor;

  const _CircleIconButton({
    required this.icon,
    required this.onTap,
    this.size = 40,
    this.color,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color:
              color ??
              theme.colorScheme.surfaceContainerHighest.withOpacity(0.4),
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          size: size * 0.45,
          color: iconColor ?? theme.colorScheme.onSurface,
        ),
      ),
    );
  }
}

// ─── Price Row ───────────────────────────────────────────────────

class _PriceRow extends StatelessWidget {
  final String label;
  final String value;
  final Widget? trailing;
  final Color? valueColor;

  const _PriceRow({
    required this.label,
    required this.value,
    this.trailing,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.colorScheme.onSurface.withOpacity(0.6),
            ),
          ),
          Row(
            children: [
              Text(
                value,
                style: theme.textTheme.bodyMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: valueColor,
                ),
              ),
              if (trailing != null) ...[const SizedBox(width: 8), trailing!],
            ],
          ),
        ],
      ),
    );
  }
}
