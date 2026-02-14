import 'package:dbt_samridhhi_society/core/api/api_service.dart';
import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
import 'package:dbt_samridhhi_society/features/auth/widgets/checkout_popup.dart';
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

    setState(() => isLoading = false);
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : cartItems.isEmpty
            ? CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          InkWell(
                            onTap: () => Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const DashboardScreen(),
                              ),
                              (_) => false,
                            ),
                            borderRadius: BorderRadius.circular(30),
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.arrow_back),
                            ),
                          ),
                          const SizedBox(width: 16),
                          const Text(
                            "My Cart",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: const Center(child: Text("Your cart is empty")),
                  ),
                ],
              )
            : CustomScrollView(
                slivers: [
                  /// 🔙 HEADER
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          InkWell(
                            onTap: () => Navigator.pushAndRemoveUntil(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const DashboardScreen(),
                              ),
                              (_) => false,
                            ),
                            borderRadius: BorderRadius.circular(30),
                            child: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.grey.shade200,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.arrow_back),
                            ),
                          ),
                          const SizedBox(width: 16),
                          const Text(
                            "My Cart",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  /// 🛒 CART ITEMS
                  SliverList(
                    delegate: SliverChildBuilderDelegate((context, index) {
                      final item = cartItems[index];
                      final price =
                          double.tryParse(item['product_price'].toString()) ??
                          0;
                      final qty =
                          double.tryParse(item['quantity'].toString()) ?? 1;

                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  item['product_image'] ?? '',
                                  height: 80,
                                  width: 80,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) =>
                                      const Icon(Icons.image, size: 60),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      item['product_name'] ?? '',
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      "₹${price.toStringAsFixed(2)}",
                                      style: const TextStyle(
                                        color: Colors.green,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Row(
                                      children: [
                                        IconButton(
                                          icon: const Icon(
                                            Icons.remove_circle_outline,
                                          ),
                                          onPressed: qty > 1
                                              ? () => updateQuantity(
                                                  item['product_id'],
                                                  qty - 1,
                                                )
                                              : null,
                                        ),
                                        Text(qty.toStringAsFixed(0)),
                                        IconButton(
                                          icon: const Icon(
                                            Icons.add_circle_outline,
                                          ),
                                          onPressed: () => updateQuantity(
                                            item['product_id'],
                                            qty + 1,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                onPressed: () => deleteItem(item['product_id']),
                              ),
                            ],
                          ),
                        ),
                      );
                    }, childCount: cartItems.length),
                  ),

                  /// 🧾 PRICE SUMMARY
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: _priceSummary(context),
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  Widget _priceSummary(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Price Details",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        _priceRow("Total MRP", "₹${totalMrp.toStringAsFixed(2)}", context),
        _priceRow(
          "Selling Price",
          "₹${totalSelling.toStringAsFixed(2)}",
          context,
          trailing: totalOffPercent > 0
              ? Text(
                  "${totalOffPercent.toStringAsFixed(0)}% OFF",
                  style: const TextStyle(color: Colors.green),
                )
              : null,
        ),
        _priceRow("GST", "₹${totalGst.toStringAsFixed(2)}", context),
        const Divider(),
        _priceRow(
          "Extra Cashback",
          "- ₹${totalDiscount.toStringAsFixed(2)}",
          context,
          valueColor: Colors.green,
        ),
        const SizedBox(height: 14),
        const Divider(),

        /// 🟢 SAVINGS INFO
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.green.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            "You will save ₹${(totalMrp - totalSelling).toStringAsFixed(2)} on this order",
            style: const TextStyle(
              color: Colors.green,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Divider(),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "Total Payable",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            Text(
              "₹${totalPayable.toStringAsFixed(2)}",
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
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

            child: const Text(
              "Proceed to Checkout",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ],
    );
  }

  Widget _priceRow(
    String label,
    String value,
    BuildContext context, {
    Widget? trailing,
    Color? valueColor,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Row(
            children: [
              Text(
                value,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                  color: valueColor,
                ),
              ),
              if (trailing != null) ...[const SizedBox(width: 8), trailing],
            ],
          ),
        ],
      ),
    );
  }
}
