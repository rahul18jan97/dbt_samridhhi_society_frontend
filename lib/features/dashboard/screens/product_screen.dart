import 'dart:math';
import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
import 'package:dbt_samridhhi_society/features/auth/widgets/wallet_balance.dart';
import 'package:dbt_samridhhi_society/features/dashboard/screens/cart_screen.dart';
import 'package:flutter/material.dart';
import 'package:dbt_samridhhi_society/core/api/api_service.dart';
import 'package:dbt_samridhhi_society/features/auth/widgets/product_card.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();

  List<Map<String, dynamic>> products = [];
  List<Map<String, dynamic>> filteredProducts = [];

  bool loading = false;
  bool hasMore = true;
  int offset = 0;
  final int limit = 20;

  String? selectedType;

  @override
  void initState() {
    super.initState();
    fetchProducts();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.position.pixels >
            _scrollController.position.maxScrollExtent - 200 &&
        !loading &&
        hasMore) {
      fetchProducts();
    }
  }

  Future<void> fetchProducts({bool reset = false}) async {
    if (loading) return;

    setState(() => loading = true);

    if (reset) {
      products.clear();
      offset = 0;
      hasMore = true;
    }

    final res = await ApiService.getAllProducts(
      limit: limit,
      offset: offset,
      productType: null, // fetch all, filter in flutter
    );

    final List list = res['data'];

    if (list.length < limit) hasMore = false;

    products.addAll(List<Map<String, dynamic>>.from(list));
    offset += limit;

    _applyFilters();

    setState(() => loading = false);
  }

  void _applyFilters() {
    final query = _searchController.text.toLowerCase();

    filteredProducts = products.where((product) {
      final name = (product['product_name'] ?? '').toString().toLowerCase();
      final type = (product['product_type'] ?? '').toString().toLowerCase();

      final matchesSearch = name.contains(query) || type.contains(query);

      final matchesCategory =
          selectedType == null || type == selectedType!.toLowerCase();

      return matchesSearch && matchesCategory;
    }).toList();
  }

  List<String> getCategories() {
    final types = products
        .map((e) => e['product_type']?.toString() ?? '')
        .toSet()
        .toList();

    types.sort();
    return ["ALL", ...types];
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    /// FIXED CARD WIDTH (~170px)
    final crossAxisCount = max(2, screenWidth ~/ 170);

    final categories = getCategories();

    return Scaffold(
      // appBar: AppBar(title: const Text("Shop")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(flex: 1, child: Icon(Icons.shop_2)),
                Expanded(
                  flex: 7,
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: "Search here",
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onChanged: (_) {
                      setState(() => _applyFilters());
                    },
                  ),
                ),

                // const Spacer(),
                Expanded(
                  flex: 2,
                  child: TextButton.icon(
                    onPressed: () {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (_) => CartScreen()),
                        (_) => false,
                      );
                    },
                    label: Text('Cart'),
                  ),
                ),
              ],
            ),
          ),
          // const SizedBox(height: 20),

          /// 🔍 SEARCH BAR

          /// 🔹 CATEGORY CHIPS (DYNAMIC FROM DB)
          SizedBox(
            height: 35,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              children: categories.map((category) {
                final isSelected =
                    selectedType == category ||
                    (category == "ALL" && selectedType == null);

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Text(category),
                    selected: isSelected,
                    onSelected: (_) {
                      setState(() {
                        selectedType = category == "ALL" ? null : category;
                        _applyFilters();
                      });
                    },
                  ),
                );
              }).toList(),
            ),
          ),

          const SizedBox(height: 8),

          /// 🔹 PRODUCTS GRID
          Expanded(
            child: GridView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(8),
              gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                maxCrossAxisExtent: 200, // 🔥 card max width
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 0.72,
              ),

              itemCount: filteredProducts.length + (hasMore ? 1 : 0),
              itemBuilder: (context, index) {
                if (index >= filteredProducts.length) {
                  return const Center(child: CircularProgressIndicator());
                }

                final product = filteredProducts[index];

                return ProductCard(product: product);
              },
            ),
          ),
        ],
      ),
    );
  }
}
