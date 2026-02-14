import 'package:cached_network_image/cached_network_image.dart';
import 'package:dbt_samridhhi_society/core/utils/session_manager.dart';
import 'package:dbt_samridhhi_society/features/auth/login/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:dbt_samridhhi_society/core/api/api_service.dart';
import 'package:dbt_samridhhi_society/core/utils/user_session.dart';

class ProductCard extends StatefulWidget {
  final Map<String, dynamic> product;
  final VoidCallback? onCartUpdated;

  const ProductCard({super.key, required this.product, this.onCartUpdated});

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  double quantity = 0.0;
  bool loading = false;
  bool login_status = false;

  @override
  void initState() {
    super.initState();

    /// If quantity already comes from API, initialize it
    quantity = parseDouble(widget.product["quantity"]);
    _checkLogin();
  }

  void _checkLogin() async {
    final loggedIn = await SessionManager.isLoggedIn();
    login_status = loggedIn;
    setState(() {});
    // await Future.delayed(const Duration(seconds: 2));

    // Navigator.pushReplacement(
    //   context,
    //   MaterialPageRoute(
    //     builder: (_) =>
    //         loggedIn ? const DashboardScreen() : const LoginScreen(),
    //   ),
    // );
  }

  /// SAFE DOUBLE PARSER
  double parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

  Future<void> addToCart(double qty) async {
    try {
      setState(() => loading = true);

      await ApiService.addToCart(
        mobile: UserSession.user['mobile_number'],
        productId: widget.product["product_id"],
        quantity: qty,
      );

      setState(() {
        quantity = qty;
      });

      widget.onCartUpdated?.call();
    } catch (e) {
      debugPrint("Add to cart error: $e");
    } finally {
      setState(() => loading = false);
    }
  }

  Future<void> updateCart(double qty) async {
    try {
      setState(() => loading = true);

      await ApiService.updateCart(
        mobile: UserSession.user['mobile_number'],
        productId: widget.product["product_id"],
        quantity: qty,
      );

      setState(() {
        quantity = qty;
      });

      widget.onCartUpdated?.call();
    } catch (e) {
      debugPrint("Update cart error: $e");
    } finally {
      setState(() => loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final name = widget.product["product_name"] ?? "";
    final image = widget.product["product_image"] ?? "";
    final price = parseDouble(widget.product["product_price"]);
    final mrp = parseDouble(widget.product["product_mrp"]);
    final discount = mrp > 0 ? (((mrp - price) / mrp) * 100).clamp(0, 100) : 0;

    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDark ? Colors.grey.shade900 : Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// 🔹 PRODUCT IMAGE (Fixed Height)
          SizedBox(
            height: 100,
            width: double.infinity,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.network(
                widget.product["product_image"] ?? "",
                fit: BoxFit.contain, // 👈 Important
                alignment: Alignment.center, // 👈 Center image
                errorBuilder: (context, error, stackTrace) {
                  return Image.asset(
                    "lottie/productimage.png",
                    fit: BoxFit.contain, // 👈 Keep same fit
                    alignment: Alignment.center,
                  );
                },
              ),
            ),
          ),

          /// 🔹 DETAILS
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                /// NAME
                Text(
                  name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 4),

                /// PRICE ROW
                Row(
                  children: [
                    Text(
                      "₹${price.toStringAsFixed(0)}",
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 5),
                    if (mrp > price)
                      Text(
                        "₹${mrp.toStringAsFixed(0)}",
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                  ],
                ),

                if (discount > 0)
                  Text(
                    "${discount.toStringAsFixed(0)}% OFF",
                    maxLines: 1,
                    style: const TextStyle(
                      color: Colors.green,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                  ),

                const SizedBox(height: 6),

                /// CART BUTTON / STEPPER
                loading
                    ? const Center(
                        child: SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        ),
                      )
                    : quantity == 0
                    ? SizedBox(
                        width: double.infinity,
                        height: 30,
                        child: login_status == true
                            ? ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.orange,
                                  padding: EdgeInsets.zero,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                ),
                                onPressed: () => addToCart(1.0),
                                child: const Text(
                                  "ADD",
                                  style: TextStyle(fontSize: 12),
                                ),
                              )
                            : null,
                      )
                    : Container(
                        height: 30,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: Colors.orange),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            IconButton(
                              padding: EdgeInsets.zero,
                              onPressed: () {
                                if (quantity > 1) {
                                  updateCart(quantity - 1);
                                } else {
                                  updateCart(0);
                                }
                              },
                              icon: const Icon(Icons.remove, size: 16),
                            ),
                            Text(
                              quantity.toStringAsFixed(0),
                              style: const TextStyle(fontSize: 13),
                            ),
                            IconButton(
                              padding: EdgeInsets.zero,
                              onPressed: () {
                                updateCart(quantity + 1);
                              },
                              icon: const Icon(Icons.add, size: 16),
                            ),
                          ],
                        ),
                      ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
