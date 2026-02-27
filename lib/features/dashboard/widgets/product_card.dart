// import 'package:dbt_samridhhi_society/core/utils/session_manager.dart';
// import 'package:flutter/material.dart';
// import 'package:dbt_samridhhi_society/core/api/api_service.dart';
// import 'package:dbt_samridhhi_society/core/utils/user_session.dart';

// class ProductCard extends StatefulWidget {
//   final Map<String, dynamic> product;
//   final VoidCallback? onCartUpdated;

//   const ProductCard({super.key, required this.product, this.onCartUpdated});

//   @override
//   State<ProductCard> createState() => _ProductCardState();
// }

// class _ProductCardState extends State<ProductCard> {
//   double quantity = 0.0;
//   bool loading = false;
//   bool login_status = false;

//   @override
//   void initState() {
//     super.initState();

//     /// If quantity already comes from API, initialize it
//     quantity = parseDouble(widget.product["quantity"]);
//     _checkLogin();
//   }

//   void _checkLogin() async {
//     final loggedIn = await SessionManager.isLoggedIn();
//     login_status = loggedIn;
//     setState(() {});
//     // await Future.delayed(const Duration(seconds: 2));

//     // Navigator.pushReplacement(
//     //   context,
//     //   MaterialPageRoute(
//     //     builder: (_) =>
//     //         loggedIn ? const DashboardScreen() : const LoginScreen(),
//     //   ),
//     // );
//   }

//   /// SAFE DOUBLE PARSER
//   double parseDouble(dynamic value) {
//     if (value == null) return 0.0;
//     if (value is num) return value.toDouble();
//     if (value is String) return double.tryParse(value) ?? 0.0;
//     return 0.0;
//   }

//   Future<void> addToCart(double qty) async {
//     try {
//       setState(() => loading = true);

//       await ApiService.addToCart(
//         mobile: UserSession.user['mobile_number'],
//         productId: widget.product["product_id"],
//         quantity: qty,
//       );

//       setState(() {
//         quantity = qty;
//       });

//       widget.onCartUpdated?.call();
//     } catch (e) {
//       debugPrint("Add to cart error: $e");
//     } finally {
//       setState(() => loading = false);
//     }
//   }

//   Future<void> updateCart(double qty) async {
//     try {
//       setState(() => loading = true);

//       await ApiService.updateCart(
//         mobile: UserSession.user['mobile_number'],
//         productId: widget.product["product_id"],
//         quantity: qty,
//       );

//       setState(() {
//         quantity = qty;
//       });

//       widget.onCartUpdated?.call();
//     } catch (e) {
//       debugPrint("Update cart error: $e");
//     } finally {
//       setState(() => loading = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final name = widget.product["product_name"] ?? "";
//     final image = widget.product["product_image"] ?? "";
//     final price = parseDouble(widget.product["product_price"]);
//     final mrp = parseDouble(widget.product["product_mrp"]);
//     final discount = mrp > 0 ? (((mrp - price) / mrp) * 100).clamp(0, 100) : 0;

//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     return Container(
//       decoration: BoxDecoration(
//         color: isDark ? Colors.grey.shade900 : Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.05),
//             blurRadius: 6,
//             offset: const Offset(0, 3),
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           /// 🔹 PRODUCT IMAGE (Fixed Height)
//           /// /// ================= IMAGE SECTION =================
//           Stack(
//             children: [
//               Hero(
//                 tag: "product_${widget.product["product_id"]}",
//                 child: Container(
//                   // height: 120,
//                   width: double.infinity,
//                   padding: const EdgeInsets.all(12),
//                   decoration: BoxDecoration(
//                     color: Colors.grey.shade100,
//                     borderRadius: const BorderRadius.vertical(
//                       top: Radius.circular(14),
//                     ),
//                   ),
//                   child: Image.network(image, fit: BoxFit.contain),
//                 ),
//               ),

//               /// Discount badge
//               if (discount > 0)
//                 Positioned(
//                   top: 8,
//                   left: 8,
//                   child: Container(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 6,
//                       vertical: 3,
//                     ),
//                     decoration: BoxDecoration(
//                       color: Colors.green,
//                       borderRadius: BorderRadius.circular(4),
//                     ),
//                     child: Text(
//                       "${discount.toStringAsFixed(0)} Coins Extra Cashback",
//                       style: const TextStyle(
//                         color: Colors.white,
//                         fontSize: 10,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                   ),
//                 ),

//               /// Wishlist icon
//               Positioned(
//                 top: 8,
//                 right: 8,
//                 child: GestureDetector(
//                   onTap: () {
//                     setState(() {
//                       // isWishlisted = !isWishlisted;
//                     });
//                   },
//                   child: CircleAvatar(
//                     radius: 14,
//                     backgroundColor: Colors.white,
//                     child: Image.network(
//                       "https://ik.imagekit.io/dwpsklqy2/dbtsociety.jpeg",
//                       fit: BoxFit.contain, // 👈 Important
//                       alignment: Alignment.center, // 👈 Center image
//                       height: 35,
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//           // SizedBox(
//           //   height: 100,
//           //   width: double.infinity,
//           //   child: ClipRRect(
//           //     borderRadius: BorderRadius.circular(18),
//           //     child: Image.network(
//           //       widget.product["product_image"] ?? "",
//           //       fit: BoxFit.contain, // 👈 Important
//           //       alignment: Alignment.center, // 👈 Center image
//           //       errorBuilder: (context, error, stackTrace) {
//           //         return Image.asset(
//           //           "lottie/productimage.png",
//           //           fit: BoxFit.contain, // 👈 Keep same fit
//           //           alignment: Alignment.center,
//           //         );
//           //       },
//           //     ),
//           //   ),
//           // ),

//           /// 🔹 DETAILS
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
//             child: Column(
//               mainAxisSize: MainAxisSize.min, // 🔥 important
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 /// NAME
//                 Text(
//                   name,
//                   maxLines: 2,
//                   overflow: TextOverflow.ellipsis,
//                   style: const TextStyle(
//                     fontSize: 12,
//                     fontWeight: FontWeight.w600,
//                     height: 1.2, // 🔥 tighter line height
//                   ),
//                 ),

//                 const SizedBox(height: 3),

//                 /// PRICE ROW
//                 Row(
//                   children: [
//                     Text(
//                       "${price.toStringAsFixed(0)}",
//                       style: const TextStyle(
//                         fontSize: 15,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     Icon(Icons.local_offer, size: 12, color: Colors.green),
//                     const SizedBox(width: 4),
//                     if (mrp > price)
//                       Text(
//                         "₹${mrp.toStringAsFixed(0)}",
//                         style: const TextStyle(
//                           fontSize: 11,
//                           color: Colors.grey,
//                           decoration: TextDecoration.lineThrough,
//                         ),
//                       ),
//                   ],
//                 ),

//                 const SizedBox(height: 5),

//                 /// CART SECTION (COMPACT)
//                 loading
//                     ? const SizedBox(
//                         height: 22,
//                         child: Center(
//                           child: SizedBox(
//                             height: 16,
//                             width: 16,
//                             child: CircularProgressIndicator(strokeWidth: 2),
//                           ),
//                         ),
//                       )
//                     : quantity == 0
//                     ? SizedBox(
//                         width: double.infinity,
//                         height: 30, // 🔥 smaller height
//                         child: login_status
//                             ? ElevatedButton(
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: Colors.orange,
//                                   padding: EdgeInsets.zero,
//                                   minimumSize:
//                                       Size.zero, // 🔥 remove default size
//                                   tapTargetSize:
//                                       MaterialTapTargetSize.shrinkWrap, // 🔥
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(5),
//                                   ),
//                                 ),
//                                 onPressed: () => addToCart(1.0),
//                                 child: const Text(
//                                   "ADD",
//                                   style: TextStyle(
//                                     fontSize: 11,
//                                     fontWeight: FontWeight.bold,
//                                   ),
//                                 ),
//                               )
//                             : null,
//                       )
//                     : Container(
//                         height: 25, // 🔥 smaller stepper
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(5),
//                           border: Border.all(color: Colors.orange),
//                         ),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             IconButton(
//                               padding: EdgeInsets.zero,
//                               constraints:
//                                   const BoxConstraints(), // 🔥 remove 48px limit
//                               icon: const Icon(Icons.remove, size: 16),
//                               onPressed: () {
//                                 if (quantity > 1) {
//                                   updateCart(quantity - 1);
//                                 } else {
//                                   updateCart(0);
//                                 }
//                               },
//                             ),
//                             Text(
//                               quantity.toStringAsFixed(0),
//                               style: const TextStyle(
//                                 fontSize: 12,
//                                 fontWeight: FontWeight.w600,
//                               ),
//                             ),
//                             IconButton(
//                               padding: EdgeInsets.zero,
//                               constraints:
//                                   const BoxConstraints(), // 🔥 remove 48px limit
//                               icon: const Icon(Icons.add, size: 16),
//                               onPressed: () => updateCart(quantity + 1),
//                             ),
//                           ],
//                         ),
//                       ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
// // import 'package:flutter/material.dart';
// // import 'package:dbt_samridhhi_society/core/api/api_service.dart';
// // import 'package:dbt_samridhhi_society/core/utils/session_manager.dart';
// // import 'package:dbt_samridhhi_society/core/utils/user_session.dart';

// // class ProductCard extends StatefulWidget {
// //   final Map<String, dynamic> product;
// //   final VoidCallback? onCartUpdated;

// //   const ProductCard({super.key, required this.product, this.onCartUpdated});

// //   @override
// //   State<ProductCard> createState() => _ProductCardState();
// // }

// // class _ProductCardState extends State<ProductCard>
// //     with SingleTickerProviderStateMixin {
// //   double quantity = 0.0;
// //   bool loading = false;
// //   bool loginStatus = false;
// //   bool isWishlisted = false;

// //   @override
// //   void initState() {
// //     super.initState();
// //     quantity = parseDouble(widget.product["quantity"]);
// //     isWishlisted = widget.product["is_wishlist"] ?? false;
// //     _checkLogin();
// //   }

// //   void _checkLogin() async {
// //     loginStatus = await SessionManager.isLoggedIn();
// //     setState(() {});
// //   }

// //   double parseDouble(dynamic value) {
// //     if (value == null) return 0.0;
// //     if (value is num) return value.toDouble();
// //     if (value is String) return double.tryParse(value) ?? 0.0;
// //     return 0.0;
// //   }

// //   Future<void> addToCart(double qty) async {
// //     setState(() => loading = true);
// //     await ApiService.addToCart(
// //       mobile: UserSession.user['mobile_number'],
// //       productId: widget.product["product_id"],
// //       quantity: qty,
// //     );
// //     setState(() {
// //       quantity = qty;
// //       loading = false;
// //     });
// //     widget.onCartUpdated?.call();
// //   }

// //   Future<void> updateCart(double qty) async {
// //     setState(() => loading = true);
// //     await ApiService.updateCart(
// //       mobile: UserSession.user['mobile_number'],
// //       productId: widget.product["product_id"],
// //       quantity: qty,
// //     );
// //     setState(() {
// //       quantity = qty;
// //       loading = false;
// //     });
// //     widget.onCartUpdated?.call();
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     final name = widget.product["product_name"] ?? "";
// //     final image = widget.product["product_image"] ?? "";
// //     final price = parseDouble(widget.product["product_price"]);
// //     final mrp = parseDouble(widget.product["product_mrp"]);
// //     final rating = parseDouble(widget.product["rating"] ?? 4.2);
// //     final discount = mrp > 0 ? (((mrp - price) / mrp) * 100).clamp(0, 100) : 0;

// //     return GestureDetector(
// //       onTap: () {
// //         // Navigator.push(
// //         //   context,
// //         //   MaterialPageRoute(
// //         //     builder: (_) => ProductDetailsScreen(product: widget.product),
// //         //   ),
// //         // );
// //       },
// //       child: Container(
// //         decoration: BoxDecoration(
// //           color: Colors.white,
// //           borderRadius: BorderRadius.circular(14),
// //           boxShadow: [
// //             BoxShadow(
// //               color: Colors.black.withOpacity(0.06),
// //               blurRadius: 8,
// //               offset: const Offset(0, 4),
// //             ),
// //           ],
// //         ),
// //         child: Column(
// //           crossAxisAlignment: CrossAxisAlignment.start,
// //           children: [
// //             /// ================= IMAGE SECTION =================
// //             Stack(
// //               children: [
// //                 Hero(
// //                   tag: "product_${widget.product["product_id"]}",
// //                   child: Container(
// //                     height: 140,
// //                     width: double.infinity,
// //                     padding: const EdgeInsets.all(12),
// //                     decoration: BoxDecoration(
// //                       color: Colors.grey.shade100,
// //                       borderRadius: const BorderRadius.vertical(
// //                         top: Radius.circular(14),
// //                       ),
// //                     ),
// //                     child: Image.network(image, fit: BoxFit.contain),
// //                   ),
// //                 ),

// //                 /// Discount badge
// //                 if (discount > 0)
// //                   Positioned(
// //                     top: 8,
// //                     left: 8,
// //                     child: Container(
// //                       padding: const EdgeInsets.symmetric(
// //                         horizontal: 6,
// //                         vertical: 3,
// //                       ),
// //                       decoration: BoxDecoration(
// //                         color: Colors.green,
// //                         borderRadius: BorderRadius.circular(4),
// //                       ),
// //                       child: Text(
// //                         "${discount.toStringAsFixed(0)}% OFF",
// //                         style: const TextStyle(
// //                           color: Colors.white,
// //                           fontSize: 10,
// //                           fontWeight: FontWeight.bold,
// //                         ),
// //                       ),
// //                     ),
// //                   ),

// //                 /// Wishlist icon
// //                 Positioned(
// //                   top: 8,
// //                   right: 8,
// //                   child: GestureDetector(
// //                     onTap: () {
// //                       setState(() {
// //                         isWishlisted = !isWishlisted;
// //                       });
// //                     },
// //                     child: CircleAvatar(
// //                       radius: 14,
// //                       backgroundColor: Colors.white,
// //                       child: Icon(
// //                         isWishlisted ? Icons.favorite : Icons.favorite_border,
// //                         size: 16,
// //                         color: isWishlisted ? Colors.red : Colors.grey,
// //                       ),
// //                     ),
// //                   ),
// //                 ),
// //               ],
// //             ),

// //             /// ================= DETAILS =================
// //             Padding(
// //               padding: const EdgeInsets.all(10),
// //               child: Column(
// //                 crossAxisAlignment: CrossAxisAlignment.start,
// //                 children: [
// //                   /// Product Name
// //                   Text(
// //                     name,
// //                     maxLines: 2,
// //                     overflow: TextOverflow.ellipsis,
// //                     style: const TextStyle(
// //                       fontSize: 13,
// //                       fontWeight: FontWeight.w600,
// //                     ),
// //                   ),

// //                   const SizedBox(height: 6),

// //                   /// ⭐ Rating Row + Assured
// //                   // Row(
// //                   //   children: [
// //                   //     Container(
// //                   //       padding: const EdgeInsets.symmetric(
// //                   //         horizontal: 6,
// //                   //         vertical: 2,
// //                   //       ),
// //                   //       decoration: BoxDecoration(
// //                   //         color: Colors.green,
// //                   //         borderRadius: BorderRadius.circular(4),
// //                   //       ),
// //                   //       child: Row(
// //                   //         children: [
// //                   //           Text(
// //                   //             rating.toStringAsFixed(1),
// //                   //             style: const TextStyle(
// //                   //               color: Colors.white,
// //                   //               fontSize: 11,
// //                   //             ),
// //                   //           ),
// //                   //           const Icon(
// //                   //             Icons.star,
// //                   //             size: 12,
// //                   //             color: Colors.white,
// //                   //           ),
// //                   //         ],
// //                   //       ),
// //                   //     ),
// //                   //     const SizedBox(width: 6),
// //                   //     const Text(
// //                   //       "Assured",
// //                   //       style: TextStyle(
// //                   //         fontSize: 11,
// //                   //         color: Colors.blue,
// //                   //         fontWeight: FontWeight.w500,
// //                   //       ),
// //                   //     ),
// //                   //   ],
// //                   // ),

// //                   // const SizedBox(height: 6),

// //                   /// Price
// //                   Row(
// //                     children: [
// //                       Text(
// //                         "₹${price.toStringAsFixed(0)}",
// //                         style: const TextStyle(
// //                           fontSize: 15,
// //                           fontWeight: FontWeight.bold,
// //                         ),
// //                       ),
// //                       const SizedBox(width: 6),
// //                       if (mrp > price)
// //                         Text(
// //                           "₹${mrp.toStringAsFixed(0)}",
// //                           style: const TextStyle(
// //                             fontSize: 12,
// //                             color: Colors.grey,
// //                             decoration: TextDecoration.lineThrough,
// //                           ),
// //                         ),
// //                     ],
// //                   ),

// //                   const SizedBox(height: 4),

// //                   /// 🚚 Free Delivery
// //                   // const Text(
// //                   //   "Free Delivery",
// //                   //   style: TextStyle(fontSize: 11, color: Colors.green),
// //                   // ),

// //                   // const SizedBox(height: 8),

// //                   /// 🛒 Animated Cart Section
// //                   AnimatedSwitcher(
// //                     duration: const Duration(milliseconds: 300),
// //                     child: quantity == 0
// //                         ? SizedBox(
// //                             width: double.infinity,
// //                             height: 36,
// //                             child: ElevatedButton(
// //                               style: ElevatedButton.styleFrom(
// //                                 backgroundColor: Colors.orange,
// //                                 shape: RoundedRectangleBorder(
// //                                   borderRadius: BorderRadius.circular(8),
// //                                 ),
// //                               ),
// //                               onPressed: loginStatus
// //                                   ? () => addToCart(1)
// //                                   : null,
// //                               child: const Text(
// //                                 "ADD",
// //                                 style: TextStyle(fontWeight: FontWeight.bold),
// //                               ),
// //                             ),
// //                           )
// //                         : Container(
// //                             key: const ValueKey("stepper"),
// //                             height: 36,
// //                             decoration: BoxDecoration(
// //                               borderRadius: BorderRadius.circular(8),
// //                               border: Border.all(color: Colors.orange),
// //                             ),
// //                             child: Row(
// //                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
// //                               children: [
// //                                 IconButton(
// //                                   icon: const Icon(Icons.remove),
// //                                   onPressed: () {
// //                                     if (quantity > 1) {
// //                                       updateCart(quantity - 1);
// //                                     } else {
// //                                       updateCart(0);
// //                                     }
// //                                   },
// //                                 ),
// //                                 Text(
// //                                   quantity.toStringAsFixed(0),
// //                                   style: const TextStyle(
// //                                     fontWeight: FontWeight.bold,
// //                                   ),
// //                                 ),
// //                                 IconButton(
// //                                   icon: const Icon(Icons.add),
// //                                   onPressed: () => updateCart(quantity + 1),
// //                                 ),
// //                               ],
// //                             ),
// //                           ),
// //                   ),
// //                 ],
// //               ),
// //             ),
// //           ],
// //         ),
// //       ),
// //     );
// //   }
// // }

import 'package:dbt_samridhhi_society/core/utils/session_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:dbt_samridhhi_society/core/api/api_service.dart';
import 'package:dbt_samridhhi_society/core/utils/user_session.dart';

class ProductCard extends StatefulWidget {
  final Map<String, dynamic> product;
  final VoidCallback? onCartUpdated;
  final bool isWide;
  final bool isFeatured;
  final bool isCompact;

  const ProductCard({
    super.key,
    required this.product,
    this.onCartUpdated,
    this.isWide = false,
    this.isFeatured = false,
    this.isCompact = false,
  });

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard>
    with SingleTickerProviderStateMixin {
  double quantity = 0.0;
  bool loading = false;
  bool login_status = false;

  late AnimationController _scaleController;

  @override
  void initState() {
    super.initState();
    quantity = parseDouble(widget.product["quantity"]);
    _checkLogin();
    _scaleController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
      lowerBound: 0.97,
      upperBound: 1.0,
      value: 1.0,
    );
  }

  @override
  void dispose() {
    _scaleController.dispose();
    super.dispose();
  }

  void _checkLogin() async {
    final loggedIn = await SessionManager.isLoggedIn();
    login_status = loggedIn;
    if (mounted) setState(() {});
  }

  double parseDouble(dynamic value) {
    if (value == null) return 0.0;
    if (value is num) return value.toDouble();
    if (value is String) return double.tryParse(value) ?? 0.0;
    return 0.0;
  }

  Future<void> addToCart(double qty) async {
    try {
      HapticFeedback.lightImpact();
      setState(() => loading = true);
      await ApiService.addToCart(
        mobile: UserSession.user['mobile_number'],
        productId: widget.product["product_id"],
        quantity: qty,
      );
      setState(() => quantity = qty);
      widget.onCartUpdated?.call();
    } catch (e) {
      debugPrint("Add to cart error: $e");
    } finally {
      setState(() => loading = false);
    }
  }

  Future<void> updateCart(double qty) async {
    try {
      HapticFeedback.lightImpact();
      setState(() => loading = true);
      await ApiService.updateCart(
        mobile: UserSession.user['mobile_number'],
        productId: widget.product["product_id"],
        quantity: qty,
      );
      setState(() => quantity = qty);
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

    if (widget.isWide) {
      return _buildWideCard(name, image, price, mrp, discount, isDark);
    }
    if (widget.isCompact) {
      return _buildCompactCard(name, image, price, mrp, discount, isDark);
    }
    return _buildStandardCard(name, image, price, mrp, discount, isDark);
  }

  // ═══════════════════════════════════════
  //  STANDARD CARD (2-col grid)
  // ═══════════════════════════════════════
  Widget _buildStandardCard(
    String name,
    String image,
    double price,
    double mrp,
    num discount,
    bool isDark,
  ) {
    return GestureDetector(
      onTapDown: (_) => _scaleController.reverse(),
      onTapUp: (_) => _scaleController.forward(),
      onTapCancel: () => _scaleController.forward(),
      child: ScaleTransition(
        scale: _scaleController,
        child: Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF1C1C28) : Colors.white,
            borderRadius: BorderRadius.circular(18),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(isDark ? 0.2 : 0.06),
                blurRadius: 16,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image section
              Expanded(
                flex: 3,
                child: Stack(
                  children: [
                    Hero(
                      tag: "product_${widget.product["product_id"]}",
                      child: Container(
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: isDark
                              ? Colors.white.withOpacity(0.04)
                              : const Color(0xFFF8F8FA),
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(18),
                          ),
                        ),
                        padding: const EdgeInsets.all(16),
                        child: Image.network(image, fit: BoxFit.contain),
                      ),
                    ),
                    // Discount badge
                    if (discount > 0)
                      Positioned(
                        top: 10,
                        left: 10,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF00B894), Color(0xFF55EFC4)],
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            "${discount.toStringAsFixed(0)} Coins Extra",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    // Brand badge
                    Positioned(
                      top: 10,
                      right: 10,
                      child: Container(
                        width: 28,
                        height: 28,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.08),
                              blurRadius: 6,
                            ),
                          ],
                        ),
                        child: ClipOval(
                          child: Image.network(
                            "https://ik.imagekit.io/dwpsklqy2/dbtsociety.jpeg",
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Details section
              Expanded(
                flex: 2,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: isDark
                              ? Colors.white
                              : const Color(0xFF1A1A2E),
                          height: 1.3,
                        ),
                      ),
                      Row(
                        children: [
                          Text(
                            "₹${price.toStringAsFixed(0)}",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                              color: isDark
                                  ? Colors.white
                                  : const Color(0xFF1A1A2E),
                            ),
                          ),
                          const SizedBox(width: 6),
                          if (mrp > price)
                            Text(
                              "₹${mrp.toStringAsFixed(0)}",
                              style: TextStyle(
                                fontSize: 11,
                                color: isDark ? Colors.white30 : Colors.grey,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                        ],
                      ),
                      _buildCartButton(isDark),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ═══════════════════════════════════════
  //  WIDE/FEATURED CARD (full width)
  // ═══════════════════════════════════════
  Widget _buildWideCard(
    String name,
    String image,
    double price,
    double mrp,
    num discount,
    bool isDark,
  ) {
    return Container(
      height: widget.isFeatured ? 180 : 140,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1C1C28) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.2 : 0.06),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          // Image
          Container(
            width: widget.isFeatured ? 160 : 130,
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withOpacity(0.04)
                  : const Color(0xFFF8F8FA),
              borderRadius: const BorderRadius.horizontal(
                left: Radius.circular(20),
              ),
            ),
            child: Stack(
              children: [
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Hero(
                      tag: "product_${widget.product["product_id"]}",
                      child: Image.network(image, fit: BoxFit.contain),
                    ),
                  ),
                ),
                if (widget.isFeatured)
                  Positioned(
                    top: 10,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFF6B35), Color(0xFFFF8F65)],
                        ),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        "⭐ Featured",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 10,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // Details
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (discount > 0)
                        Container(
                          margin: const EdgeInsets.only(bottom: 6),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF00B894).withOpacity(0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            "${discount.toStringAsFixed(0)} Coins Cashback",
                            style: const TextStyle(
                              color: Color(0xFF00B894),
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      Text(
                        name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: isDark
                              ? Colors.white
                              : const Color(0xFF1A1A2E),
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Text(
                            "₹${price.toStringAsFixed(0)}",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w800,
                              color: isDark
                                  ? Colors.white
                                  : const Color(0xFF1A1A2E),
                            ),
                          ),
                          const SizedBox(width: 6),
                          if (mrp > price)
                            Text(
                              "₹${mrp.toStringAsFixed(0)}",
                              style: TextStyle(
                                fontSize: 12,
                                color: isDark ? Colors.white30 : Colors.grey,
                                decoration: TextDecoration.lineThrough,
                              ),
                            ),
                        ],
                      ),
                      SizedBox(width: 100, child: _buildCartButton(isDark)),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════
  //  COMPACT CARD (3-col grid)
  // ═══════════════════════════════════════
  Widget _buildCompactCard(
    String name,
    String image,
    double price,
    double mrp,
    num discount,
    bool isDark,
  ) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1C1C28) : Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(isDark ? 0.15 : 0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image
          Container(
            height: 90,
            width: double.infinity,
            decoration: BoxDecoration(
              color: isDark
                  ? Colors.white.withOpacity(0.04)
                  : const Color(0xFFF8F8FA),
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(14),
              ),
            ),
            padding: const EdgeInsets.all(10),
            child: Image.network(image, fit: BoxFit.contain),
          ),
          Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                    color: isDark ? Colors.white70 : const Color(0xFF1A1A2E),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "₹${price.toStringAsFixed(0)}",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: isDark ? Colors.white : const Color(0xFF1A1A2E),
                  ),
                ),
                const SizedBox(height: 6),
                SizedBox(
                  height: 26,
                  child: _buildCartButton(isDark, compact: true),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════
  //  CART BUTTON (shared)
  // ═══════════════════════════════════════
  Widget _buildCartButton(bool isDark, {bool compact = false}) {
    if (loading) {
      return SizedBox(
        height: compact ? 22 : 30,
        child: const Center(
          child: SizedBox(
            height: 16,
            width: 16,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: Colors.orange,
            ),
          ),
        ),
      );
    }

    if (quantity == 0) {
      return SizedBox(
        width: double.infinity,
        height: compact ? 26 : 32,
        child: login_status
            ? ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF6B35),
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.zero,
                  minimumSize: Size.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(compact ? 8 : 10),
                  ),
                ),
                onPressed: () => addToCart(1.0),
                child: Text(
                  "ADD",
                  style: TextStyle(
                    fontSize: compact ? 10 : 12,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.5,
                  ),
                ),
              )
            : null,
      );
    }

    return Container(
      height: compact ? 26 : 32,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(compact ? 8 : 10),
        border: Border.all(color: const Color(0xFFFF6B35), width: 1.5),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _stepperBtn(Icons.remove, () {
            if (quantity > 1) {
              updateCart(quantity - 1);
            } else {
              updateCart(0);
            }
          }, compact),
          Text(
            quantity.toStringAsFixed(0),
            style: TextStyle(
              fontSize: compact ? 11 : 13,
              fontWeight: FontWeight.w700,
              color: const Color(0xFFFF6B35),
            ),
          ),
          _stepperBtn(Icons.add, () => updateCart(quantity + 1), compact),
        ],
      ),
    );
  }

  Widget _stepperBtn(IconData icon, VoidCallback onTap, bool compact) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: compact ? 6 : 8),
        child: Icon(
          icon,
          size: compact ? 14 : 16,
          color: const Color(0xFFFF6B35),
        ),
      ),
    );
  }
}
