// import 'dart:math';
// import 'package:flutter/material.dart';
// import 'package:dbt_samridhhi_society/core/api/api_service.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/widgets/product_card.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/cart_screen.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/notification_screen.dart';

// class ProductScreen extends StatefulWidget {
//   const ProductScreen({super.key});

//   @override
//   State<ProductScreen> createState() => _ProductScreenState();
// }

// class _ProductScreenState extends State<ProductScreen> {
//   final ScrollController _scrollController = ScrollController();
//   final TextEditingController _searchController = TextEditingController();

//   List<Map<String, dynamic>> products = [];
//   List<Map<String, dynamic>> filteredProducts = [];

//   bool loading = false;
//   bool hasMore = true;
//   int offset = 0;
//   final int limit = 20;
//   String? selectedType;

//   @override
//   void initState() {
//     super.initState();
//     fetchProducts();
//     _scrollController.addListener(_onScroll);
//   }

//   @override
//   void dispose() {
//     _scrollController.dispose();
//     _searchController.dispose();
//     super.dispose();
//   }

//   void _onScroll() {
//     if (_scrollController.position.pixels >
//             _scrollController.position.maxScrollExtent - 200 &&
//         !loading &&
//         hasMore) {
//       fetchProducts();
//     }
//   }

//   Future<void> fetchProducts({bool reset = false}) async {
//     if (loading) return;
//     setState(() => loading = true);

//     if (reset) {
//       products.clear();
//       offset = 0;
//       hasMore = true;
//     }

//     final res = await ApiService.getAllProducts(
//       limit: limit,
//       offset: offset,
//       productType: null,
//     );

//     final List list = res['data'];
//     if (list.length < limit) hasMore = false;

//     products.addAll(List<Map<String, dynamic>>.from(list));
//     offset += limit;
//     _applyFilters();
//     setState(() => loading = false);
//   }

//   void _applyFilters() {
//     final query = _searchController.text.toLowerCase();
//     filteredProducts = products.where((product) {
//       final name = (product['product_name'] ?? '').toString().toLowerCase();
//       final type = (product['product_type'] ?? '').toString().toLowerCase();
//       final matchesSearch = name.contains(query) || type.contains(query);
//       final matchesCategory =
//           selectedType == null || type == selectedType!.toLowerCase();
//       return matchesSearch && matchesCategory;
//     }).toList();
//   }

//   List<String> getCategories() {
//     final types =
//         products
//             .map((e) => e['product_type']?.toString() ?? '')
//             .where((e) => e.isNotEmpty)
//             .toSet()
//             .toList()
//           ..sort();
//     return ["All", ...types];
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final categories = getCategories();

//     return Scaffold(
//       backgroundColor: theme.colorScheme.surface,
//       appBar: AppBar(
//         elevation: 0,
//         scrolledUnderElevation: 0.5,
//         backgroundColor: theme.colorScheme.surface,
//         title: Text(
//           "Discover",
//           style: theme.textTheme.headlineMedium?.copyWith(
//             fontWeight: FontWeight.w800,
//             letterSpacing: -0.5,
//           ),
//         ),
//         actions: [
//           _AppBarIcon(
//             icon: Icons.notifications_outlined,
//             onTap: () => Navigator.push(
//               context,
//               MaterialPageRoute(builder: (_) => const NotificationScreen()),
//             ),
//           ),
//           _AppBarIcon(
//             icon: Icons.shopping_bag_outlined,
//             badge: true,
//             onTap: () => Navigator.pushAndRemoveUntil(
//               context,
//               MaterialPageRoute(builder: (_) => CartScreen()),
//               (_) => false,
//             ),
//           ),
//           const SizedBox(width: 8),
//         ],
//       ),
//       body: Column(
//         children: [
//           // Search Bar
//           Padding(
//             padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
//             child: Container(
//               decoration: BoxDecoration(
//                 color: theme.colorScheme.surfaceContainerHighest.withOpacity(
//                   0.5,
//                 ),
//                 borderRadius: BorderRadius.circular(16),
//               ),
//               child: TextField(
//                 controller: _searchController,
//                 onChanged: (_) => setState(() => _applyFilters()),
//                 style: theme.textTheme.bodyLarge,
//                 decoration: InputDecoration(
//                   hintText: "Search products...",
//                   hintStyle: TextStyle(
//                     color: theme.colorScheme.onSurface.withOpacity(0.4),
//                     fontWeight: FontWeight.w400,
//                   ),
//                   prefixIcon: Icon(
//                     Icons.search_rounded,
//                     color: theme.colorScheme.onSurface.withOpacity(0.4),
//                   ),
//                   border: InputBorder.none,
//                   contentPadding: const EdgeInsets.symmetric(
//                     horizontal: 16,
//                     vertical: 14,
//                   ),
//                 ),
//               ),
//             ),
//           ),

//           // Category Chips
//           SizedBox(
//             height: 40,
//             child: ListView.separated(
//               scrollDirection: Axis.horizontal,
//               padding: const EdgeInsets.symmetric(horizontal: 16),
//               separatorBuilder: (_, __) => const SizedBox(width: 8),
//               itemCount: categories.length,
//               itemBuilder: (context, index) {
//                 final category = categories[index];
//                 final isSelected =
//                     selectedType == category ||
//                     (category == "All" && selectedType == null);

//                 return GestureDetector(
//                   onTap: () {
//                     setState(() {
//                       selectedType = category == "All" ? null : category;
//                       _applyFilters();
//                     });
//                   },
//                   child: AnimatedContainer(
//                     duration: const Duration(milliseconds: 200),
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 20,
//                       vertical: 10,
//                     ),
//                     decoration: BoxDecoration(
//                       color: isSelected
//                           ? const Color.fromARGB(
//                               255,
//                               167,
//                               129,
//                               8,
//                             ).withOpacity(0.9)
//                           : theme.colorScheme.surfaceContainerHighest
//                                 .withOpacity(0.4),
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                     child: Text(
//                       category,
//                       style: TextStyle(
//                         fontSize: 13,
//                         fontWeight: isSelected
//                             ? FontWeight.w700
//                             : FontWeight.w500,
//                         color: isSelected
//                             ? theme.colorScheme.onPrimary
//                             : theme.colorScheme.onSurface.withOpacity(0.7),
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             ),
//           ),

//           const SizedBox(height: 12),

//           // Product Grid
//           Expanded(
//             child: filteredProducts.isEmpty && !loading
//                 ? Center(
//                     child: Column(
//                       mainAxisSize: MainAxisSize.min,
//                       children: [
//                         Icon(
//                           Icons.inventory_2_outlined,
//                           size: 64,
//                           color: theme.colorScheme.onSurface.withOpacity(0.15),
//                         ),
//                         const SizedBox(height: 16),
//                         Text(
//                           "No products found",
//                           style: theme.textTheme.bodyLarge?.copyWith(
//                             color: theme.colorScheme.onSurface.withOpacity(0.4),
//                           ),
//                         ),
//                       ],
//                     ),
//                   )
//                 : GridView.builder(
//                     controller: _scrollController,
//                     padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//                     gridDelegate:
//                         const SliverGridDelegateWithMaxCrossAxisExtent(
//                           maxCrossAxisExtent: 200,
//                           mainAxisSpacing: 12,
//                           crossAxisSpacing: 12,
//                           childAspectRatio: 0.68,
//                         ),
//                     itemCount: filteredProducts.length + (hasMore ? 1 : 0),
//                     itemBuilder: (context, index) {
//                       if (index >= filteredProducts.length) {
//                         return Center(
//                           child: Padding(
//                             padding: const EdgeInsets.all(16),
//                             child: SizedBox(
//                               height: 24,
//                               width: 24,
//                               child: CircularProgressIndicator(
//                                 strokeWidth: 2.5,
//                                 color: theme.colorScheme.primary,
//                               ),
//                             ),
//                           ),
//                         );
//                       }
//                       return ProductCard(product: filteredProducts[index]);
//                     },
//                   ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // Reusable AppBar icon button
// class _AppBarIcon extends StatelessWidget {
//   final IconData icon;
//   final VoidCallback onTap;
//   final bool badge;

//   const _AppBarIcon({
//     required this.icon,
//     required this.onTap,
//     this.badge = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     return Padding(
//       padding: const EdgeInsets.only(right: 4),
//       child: GestureDetector(
//         onTap: onTap,
//         child: Container(
//           width: 40,
//           height: 40,
//           decoration: BoxDecoration(
//             color: theme.colorScheme.surfaceContainerHighest.withOpacity(0.4),
//             shape: BoxShape.circle,
//           ),
//           child: Stack(
//             alignment: Alignment.center,
//             children: [
//               Icon(icon, size: 22, color: theme.colorScheme.onSurface),
//               if (badge)
//                 Positioned(
//                   top: 8,
//                   right: 8,
//                   child: Container(
//                     width: 8,
//                     height: 8,
//                     decoration: BoxDecoration(
//                       color: theme.colorScheme.error,
//                       shape: BoxShape.circle,
//                     ),
//                   ),
//                 ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:dbt_samridhhi_society/core/api/api_service.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/widgets/product_card.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/cart_screen.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/notification_screen.dart';

// class ProductScreen extends StatefulWidget {
//   const ProductScreen({super.key});

//   @override
//   State<ProductScreen> createState() => _ProductScreenState();
// }

// class _ProductScreenState extends State<ProductScreen> {
//   final ScrollController _scrollController = ScrollController();
//   final TextEditingController _searchController = TextEditingController();
//   final PageController _bannerController = PageController();

//   List<Map<String, dynamic>> products = [];
//   List<Map<String, dynamic>> filteredProducts = [];
//   List<Map<String, dynamic>> trendingProducts = [];
//   List<String> categories = ["All"];

//   bool loading = false;
//   bool initialLoading = true;

//   final int limit = 20;
//   String? selectedType;

//   int bannerIndex = 0;
//   Timer? bannerTimer;

//   @override
//   void initState() {
//     super.initState();
//     _initialize();
//     _scrollController.addListener(_onScroll);
//     _startBannerAutoScroll();
//   }

//   Future<void> _initialize() async {
//     await fetchCategories();
//     await fetchTrending();
//     await fetchProducts();
//     setState(() => initialLoading = false);
//   }

//   @override
//   void dispose() {
//     _scrollController.dispose();
//     _searchController.dispose();
//     _bannerController.dispose();
//     bannerTimer?.cancel();
//     super.dispose();
//   }

//   void _startBannerAutoScroll() {
//     bannerTimer = Timer.periodic(const Duration(seconds: 4), (_) {
//       if (_bannerController.hasClients) {
//         bannerIndex++;
//         _bannerController.animateToPage(
//           bannerIndex % 3,
//           duration: const Duration(milliseconds: 500),
//           curve: Curves.easeInOut,
//         );
//       }
//     });
//   }

//   void _onScroll() {
//     if (_scrollController.position.pixels >
//             _scrollController.position.maxScrollExtent - 300 &&
//         !loading) {
//       fetchProducts();
//     }
//   }

//   Future<void> fetchCategories() async {
//     final res = await ApiService.getAllProducts(limit: 200);
//     final List list = res['data'];

//     final types = list.map((e) => e['product_type'].toString()).toSet().toList()
//       ..sort();

//     setState(() {
//       categories = ["All", ...types];
//     });
//   }

//   Future<void> fetchTrending() async {
//     final res = await ApiService.getAllProducts(limit: 8);
//     trendingProducts = List<Map<String, dynamic>>.from(res['data']);
//   }

//   Future<void> fetchProducts({bool reset = false}) async {
//     if (loading) return;

//     setState(() => loading = true);

//     if (reset) products.clear();

//     final res = await ApiService.getAllProducts(
//       limit: limit,
//       productType: selectedType,
//     );

//     final newData = List<Map<String, dynamic>>.from(res['data']);

//     // Avoid duplicates
//     products.addAll(
//       newData.where((item) => !products.any((p) => p['id'] == item['id'])),
//     );

//     _applyFilters();

//     setState(() => loading = false);
//   }

//   void _applyFilters() {
//     final query = _searchController.text.toLowerCase();

//     filteredProducts = products.where((product) {
//       final name = (product['product_name'] ?? '').toLowerCase();
//       return query.isEmpty || name.contains(query);
//     }).toList();
//   }

//   Future<void> _refresh() async {
//     products.clear();
//     await fetchTrending();
//     await fetchProducts(reset: true);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);

//     return Scaffold(
//       backgroundColor: theme.colorScheme.surface,
//       appBar: AppBar(
//         title: const Text("Discover"),
//         actions: [
//           _AppBarIcon(
//             icon: Icons.notifications_outlined,
//             onTap: () => Navigator.push(
//               context,
//               MaterialPageRoute(builder: (_) => const NotificationScreen()),
//             ),
//           ),
//           _AppBarIcon(
//             icon: Icons.shopping_bag_outlined,
//             badge: true,
//             onTap: () => Navigator.push(
//               context,
//               MaterialPageRoute(builder: (_) => CartScreen()),
//             ),
//           ),
//         ],
//       ),
//       body: RefreshIndicator(
//         onRefresh: _refresh,
//         child: initialLoading
//             ? _buildSkeleton()
//             : CustomScrollView(
//                 controller: _scrollController,
//                 slivers: [
//                   SliverToBoxAdapter(child: _buildSearch()),
//                   SliverToBoxAdapter(child: _buildBanner()),
//                   SliverToBoxAdapter(child: _buildTrending()),
//                   SliverToBoxAdapter(child: _buildCategories()),
//                   _buildProductGrid(),
//                 ],
//               ),
//       ),
//     );
//   }

//   Widget _buildSearch() {
//     return Padding(
//       padding: const EdgeInsets.all(16),
//       child: TextField(
//         controller: _searchController,
//         onChanged: (_) => setState(_applyFilters),
//         decoration: InputDecoration(
//           hintText: "Search products...",
//           prefixIcon: const Icon(Icons.search),
//           filled: true,
//           border: OutlineInputBorder(
//             borderRadius: BorderRadius.circular(16),
//             borderSide: BorderSide.none,
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildBanner() {
//     return SizedBox(
//       height: 160,
//       child: PageView(
//         controller: _bannerController,
//         children: List.generate(
//           3,
//           (index) => Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 16),
//             child: Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(20),
//                 color: Colors.orange.shade200,
//               ),
//               child: const Center(
//                 child: Text(
//                   "Mega Sale Up To 50%",
//                   style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildTrending() {
//     return SizedBox(
//       height: 250,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         padding: const EdgeInsets.all(16),
//         itemCount: trendingProducts.length,
//         itemBuilder: (_, index) => SizedBox(
//           width: 160,
//           child: ProductCard(product: trendingProducts[index]),
//         ),
//       ),
//     );
//   }

//   Widget _buildCategories() {
//     return SizedBox(
//       height: 45,
//       child: ListView.separated(
//         scrollDirection: Axis.horizontal,
//         padding: const EdgeInsets.symmetric(horizontal: 16),
//         separatorBuilder: (_, __) => const SizedBox(width: 8),
//         itemCount: categories.length,
//         itemBuilder: (_, index) {
//           final category = categories[index];
//           final isSelected =
//               selectedType == category ||
//               (category == "All" && selectedType == null);

//           return ChoiceChip(
//             label: Text(category),
//             selected: isSelected,
//             onSelected: (_) {
//               setState(() {
//                 selectedType = category == "All" ? null : category;
//                 products.clear();
//                 fetchProducts(reset: true);
//               });
//             },
//           );
//         },
//       ),
//     );
//   }

//   SliverGrid _buildProductGrid() {
//     return SliverGrid(
//       delegate: SliverChildBuilderDelegate((context, index) {
//         if (index >= filteredProducts.length) {
//           return const Center(
//             child: Padding(
//               padding: EdgeInsets.all(16),
//               child: CircularProgressIndicator(),
//             ),
//           );
//         }

//         return ProductCard(product: filteredProducts[index]);
//       }, childCount: filteredProducts.length + (loading ? 1 : 0)),
//       gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 2, // 🔥 2 items per row
//         mainAxisSpacing: 12,
//         crossAxisSpacing: 12,
//         childAspectRatio: 0.70, // adjust if card height looks off
//       ),
//     );
//   }

//   Widget _buildSkeleton() {
//     return ListView.builder(
//       itemCount: 6,
//       itemBuilder: (_, __) => Padding(
//         padding: const EdgeInsets.all(16),
//         child: Container(
//           height: 120,
//           decoration: BoxDecoration(
//             color: Colors.grey.shade300,
//             borderRadius: BorderRadius.circular(16),
//           ),
//         ),
//       ),
//     );
//   }
// }

// class _AppBarIcon extends StatelessWidget {
//   final IconData icon;
//   final VoidCallback onTap;
//   final bool badge;

//   const _AppBarIcon({
//     required this.icon,
//     required this.onTap,
//     this.badge = false,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return IconButton(
//       onPressed: onTap,
//       icon: Stack(
//         children: [
//           Icon(icon),
//           if (badge)
//             const Positioned(
//               right: 0,
//               child: CircleAvatar(radius: 4, backgroundColor: Colors.red),
//             ),
//         ],
//       ),
//     );
//   }
// }

import 'dart:async';
import 'package:dbt_samridhhi_society/features/dashboard/widgets/product_trending_card.dart';
import 'package:flutter/material.dart';
import 'package:dbt_samridhhi_society/core/api/api_service.dart';
import 'package:dbt_samridhhi_society/features/dashboard/widgets/product_card.dart';
import 'package:dbt_samridhhi_society/features/dashboard/screens/cart_screen.dart';
import 'package:dbt_samridhhi_society/features/dashboard/screens/notification_screen.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  final PageController _bannerController = PageController();

  List<Map<String, dynamic>> products = [];
  List<Map<String, dynamic>> filteredProducts = [];
  List<Map<String, dynamic>> trendingProducts = [];

  List<String> categories = ["All"];
  Map<String, int> userInterestScore = {}; // 🧠 AI tracking

  bool initialLoading = true;
  bool loadingMore = false;
  bool hasMore = true;

  int limit = 20;
  int offset = 0;

  String? selectedType;

  Timer? bannerTimer;
  int bannerIndex = 0;

  @override
  void initState() {
    super.initState();
    _initialize();
    _scrollController.addListener(_onScroll);
    _startBannerAutoScroll();
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    _bannerController.dispose();
    bannerTimer?.cancel();
    super.dispose();
  }

  Future<void> _initialize() async {
    await fetchCategories();
    await fetchTrending();
    await fetchProducts(reset: true);
    setState(() => initialLoading = false);
  }

  void _startBannerAutoScroll() {
    bannerTimer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (_bannerController.hasClients) {
        bannerIndex++;
        _bannerController.animateToPage(
          bannerIndex % 3,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
        );
      }
    });
  }

  void _onScroll() {
    if (!_scrollController.hasClients || loadingMore || !hasMore) return;

    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 300) {
      fetchProducts();
    }
  }

  Future<void> fetchCategories() async {
    final res = await ApiService.getAllProducts(limit: 200);
    final List list = res['data'];

    final types = list.map((e) => e['product_type'].toString()).toSet().toList()
      ..sort();

    setState(() => categories = ["All", ...types]);
  }

  Future<void> fetchTrending() async {
    final res = await ApiService.getAllProducts(limit: 8);
    trendingProducts = List<Map<String, dynamic>>.from(res['data']);
  }

  Future<void> fetchProducts({bool reset = false}) async {
    if (loadingMore) return;

    if (reset) {
      offset = 0;
      hasMore = true;
      products.clear();
    }

    setState(() => loadingMore = true);

    final res = await ApiService.getAllProducts(
      limit: limit,
      offset: offset,
      productType: selectedType,
    );

    final newData = List<Map<String, dynamic>>.from(res['data']);

    if (newData.isEmpty) {
      hasMore = false;
    } else {
      offset += limit;
      products.addAll(
        newData.where((item) => !products.any((p) => p['id'] == item['id'])),
      );
    }

    _applyFilters();
    setState(() => loadingMore = false);
  }

  void _applyFilters() {
    final query = _searchController.text.toLowerCase();

    filteredProducts = products.where((product) {
      final name = (product['product_name'] ?? '').toLowerCase();
      return query.isEmpty || name.contains(query);
    }).toList();

    _applyAIRecommendation();
  }

  // 🧠 AI Sorting Logic
  void _applyAIRecommendation() {
    filteredProducts.sort((a, b) {
      final scoreA = userInterestScore[a['product_type']] ?? 0;
      final scoreB = userInterestScore[b['product_type']] ?? 0;
      return scoreB.compareTo(scoreA);
    });
  }

  void _trackUserClick(Map<String, dynamic> product) {
    final type = product['product_type'] ?? "";
    userInterestScore[type] = (userInterestScore[type] ?? 0) + 1;
  }

  Future<void> _refresh() async {
    await fetchTrending();
    await fetchProducts(reset: true);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      appBar: AppBar(
        title: Row(
          children: [
            Expanded(
              flex: 2,
              child: Image.network(
                "https://ik.imagekit.io/dwpsklqy2/dbtsociety.jpeg",
                fit: BoxFit.cover, // 👈 Important
                alignment: Alignment.center, // 👈 Center image
                height: 80,
                width: 120,
              ),
            ),
            Expanded(flex: 8, child: _buildSearch()),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const NotificationScreen()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.shopping_cart_outlined),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => CartScreen()),
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: initialLoading
            ? _buildSkeleton()
            : CustomScrollView(
                controller: _scrollController,
                slivers: [
                  // SliverToBoxAdapter(child: _buildSearch()),
                  SliverToBoxAdapter(child: _buildCategories()),
                  SliverToBoxAdapter(child: _buildBanner()),
                  SliverToBoxAdapter(child: _buildTrending()),

                  _buildProductGrid(),

                  if (loadingMore)
                    const SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 20),
                        child: Center(child: CircularProgressIndicator()),
                      ),
                    ),

                  if (!hasMore)
                    const SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.all(20),
                        child: Center(child: Text("No more products")),
                      ),
                    ),
                ],
              ),
      ),
    );
  }

  Widget _buildSearch() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: TextField(
        controller: _searchController,
        onChanged: (_) => setState(_applyFilters),
        style: const TextStyle(fontSize: 14), // smaller text
        decoration: InputDecoration(
          hintText: "Search products...",
          prefixIcon: const Icon(Icons.search, size: 20),
          isDense: true, // 🔥 makes it compact
          contentPadding: const EdgeInsets.symmetric(
            vertical: 8,
            horizontal: 12,
          ),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }

  Widget _buildBanner() {
    return SizedBox(
      height: 150,
      child: PageView(
        controller: _bannerController,
        children: List.generate(
          3,
          (index) => Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: Colors.orange.shade200,
              ),
              child: const Center(
                child: Text(
                  "Get more Coins with every purchase!",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCategories() {
    return SizedBox(
      height: 45,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemCount: categories.length,
        itemBuilder: (_, index) {
          final category = categories[index];
          final isSelected =
              selectedType == category ||
              (category == "All" && selectedType == null);

          return ChoiceChip(
            label: Text(category),
            selected: isSelected,
            onSelected: (_) {
              setState(() {
                selectedType = category == "All" ? null : category;
              });
              fetchProducts(reset: true);
            },
          );
        },
      ),
    );
  }

  Widget _buildTrending() {
    return SizedBox(
      height: 240,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.all(16),
        itemCount: trendingProducts.length,
        itemBuilder: (_, index) => SizedBox(
          width: 160,
          child: ProductTrendingCard(product: trendingProducts[index]),
        ),
      ),
    );
  }

  SliverGrid _buildProductGrid() {
    return SliverGrid(
      delegate: SliverChildBuilderDelegate((context, index) {
        final product = filteredProducts[index];

        return GestureDetector(
          onTap: () {
            _trackUserClick(product); // 🧠 AI learns
          },
          child: ProductCard(product: product),
        );
      }, childCount: filteredProducts.length),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 0.70,
      ),
    );
  }

  Widget _buildSkeleton() {
    return ListView.builder(
      itemCount: 6,
      itemBuilder: (_, __) => Padding(
        padding: const EdgeInsets.all(16),
        child: Container(
          height: 120,
          decoration: BoxDecoration(
            color: Colors.grey.shade300,
            borderRadius: BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }
}

// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:dbt_samridhhi_society/core/api/api_service.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/widgets/product_card.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/widgets/product_trending_card.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/cart_screen.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/notification_screen.dart';

// class ProductScreen extends StatefulWidget {
//   const ProductScreen({super.key});

//   @override
//   State<ProductScreen> createState() => _ProductScreenState();
// }

// class _ProductScreenState extends State<ProductScreen>
//     with TickerProviderStateMixin {
//   final ScrollController _scrollController = ScrollController();
//   final TextEditingController _searchController = TextEditingController();
//   final PageController _bannerController = PageController(
//     viewportFraction: 0.88,
//   );

//   List<Map<String, dynamic>> products = [];
//   List<Map<String, dynamic>> filteredProducts = [];
//   List<Map<String, dynamic>> trendingProducts = [];

//   List<String> categories = ["All"];
//   Map<String, int> userInterestScore = {};

//   bool initialLoading = true;
//   bool loadingMore = false;
//   bool hasMore = true;
//   bool _searchFocused = false;

//   int limit = 20;
//   int offset = 0;

//   String? selectedType;

//   Timer? bannerTimer;
//   int bannerIndex = 0;

//   late AnimationController _fadeController;
//   late Animation<double> _fadeAnimation;

//   @override
//   void initState() {
//     super.initState();
//     _fadeController = AnimationController(
//       vsync: this,
//       duration: const Duration(milliseconds: 600),
//     );
//     _fadeAnimation = CurvedAnimation(
//       parent: _fadeController,
//       curve: Curves.easeOut,
//     );
//     _initialize();
//     _scrollController.addListener(_onScroll);
//     _startBannerAutoScroll();
//   }

//   @override
//   void dispose() {
//     _scrollController.dispose();
//     _searchController.dispose();
//     _bannerController.dispose();
//     _fadeController.dispose();
//     bannerTimer?.cancel();
//     super.dispose();
//   }

//   Future<void> _initialize() async {
//     await fetchCategories();
//     await fetchTrending();
//     await fetchProducts(reset: true);
//     setState(() => initialLoading = false);
//     _fadeController.forward();
//   }

//   void _startBannerAutoScroll() {
//     bannerTimer = Timer.periodic(const Duration(seconds: 4), (_) {
//       if (_bannerController.hasClients) {
//         bannerIndex++;
//         _bannerController.animateToPage(
//           bannerIndex % 3,
//           duration: const Duration(milliseconds: 500),
//           curve: Curves.easeInOut,
//         );
//       }
//     });
//   }

//   void _onScroll() {
//     if (!_scrollController.hasClients || loadingMore || !hasMore) return;
//     if (_scrollController.position.pixels >=
//         _scrollController.position.maxScrollExtent - 300) {
//       fetchProducts();
//     }
//   }

//   Future<void> fetchCategories() async {
//     final res = await ApiService.getAllProducts(limit: 200);
//     final List list = res['data'];
//     final types = list.map((e) => e['product_type'].toString()).toSet().toList()
//       ..sort();
//     setState(() => categories = ["All", ...types]);
//   }

//   Future<void> fetchTrending() async {
//     final res = await ApiService.getAllProducts(limit: 8);
//     trendingProducts = List<Map<String, dynamic>>.from(res['data']);
//   }

//   Future<void> fetchProducts({bool reset = false}) async {
//     if (loadingMore) return;
//     if (reset) {
//       offset = 0;
//       hasMore = true;
//       products.clear();
//     }
//     setState(() => loadingMore = true);

//     final res = await ApiService.getAllProducts(
//       limit: limit,
//       offset: offset,
//       productType: selectedType,
//     );

//     final newData = List<Map<String, dynamic>>.from(res['data']);
//     if (newData.isEmpty) {
//       hasMore = false;
//     } else {
//       offset += limit;
//       products.addAll(
//         newData.where((item) => !products.any((p) => p['id'] == item['id'])),
//       );
//     }
//     _applyFilters();
//     setState(() => loadingMore = false);
//   }

//   void _applyFilters() {
//     final query = _searchController.text.toLowerCase();
//     filteredProducts = products.where((product) {
//       final name = (product['product_name'] ?? '').toLowerCase();
//       return query.isEmpty || name.contains(query);
//     }).toList();
//     _applyAIRecommendation();
//   }

//   void _applyAIRecommendation() {
//     filteredProducts.sort((a, b) {
//       final scoreA = userInterestScore[a['product_type']] ?? 0;
//       final scoreB = userInterestScore[b['product_type']] ?? 0;
//       return scoreB.compareTo(scoreA);
//     });
//   }

//   void _trackUserClick(Map<String, dynamic> product) {
//     final type = product['product_type'] ?? "";
//     userInterestScore[type] = (userInterestScore[type] ?? 0) + 1;
//   }

//   Future<void> _refresh() async {
//     HapticFeedback.mediumImpact();
//     await fetchTrending();
//     await fetchProducts(reset: true);
//   }

//   // ─── Category icon helper ───
//   IconData _categoryIcon(String cat) {
//     switch (cat.toLowerCase()) {
//       case 'all':
//         return Icons.grid_view_rounded;
//       case 'grocery':
//         return Icons.local_grocery_store;
//       case 'electronics':
//         return Icons.devices;
//       case 'fashion':
//         return Icons.checkroom;
//       case 'beauty':
//         return Icons.spa;
//       case 'home':
//         return Icons.home;
//       default:
//         return Icons.category_rounded;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;
//     final screenW = MediaQuery.of(context).size.width;

//     return Scaffold(
//       backgroundColor: isDark
//           ? const Color(0xFF0F0F14)
//           : const Color(0xFFF5F5F7),
//       body: SafeArea(
//         child: RefreshIndicator(
//           onRefresh: _refresh,
//           color: const Color(0xFFFF6B35),
//           child: initialLoading
//               ? _buildModernSkeleton(isDark)
//               : FadeTransition(
//                   opacity: _fadeAnimation,
//                   child: CustomScrollView(
//                     controller: _scrollController,
//                     physics: const BouncingScrollPhysics(),
//                     slivers: [
//                       // ─── TOP BAR ───
//                       SliverToBoxAdapter(child: _buildTopBar(isDark)),

//                       // ─── SEARCH ───
//                       SliverToBoxAdapter(child: _buildModernSearch(isDark)),

//                       // ─── CATEGORIES ───
//                       SliverToBoxAdapter(child: _buildModernCategories(isDark)),

//                       // ─── BANNER ───
//                       SliverToBoxAdapter(child: _buildModernBanner(isDark)),

//                       // ─── TRENDING SECTION ───
//                       SliverToBoxAdapter(
//                         child: _buildSectionTitle("🔥 Trending Now", isDark),
//                       ),
//                       SliverToBoxAdapter(child: _buildModernTrending(isDark)),

//                       // ─── PRODUCT SECTION TITLE ───
//                       SliverToBoxAdapter(
//                         child: _buildSectionTitle("All Products", isDark),
//                       ),

//                       // ─── MIXED GRID LAYOUT ───
//                       _buildMixedProductGrid(isDark, screenW),

//                       if (loadingMore)
//                         SliverToBoxAdapter(
//                           child: Padding(
//                             padding: const EdgeInsets.symmetric(vertical: 24),
//                             child: Center(
//                               child: SizedBox(
//                                 width: 28,
//                                 height: 28,
//                                 child: CircularProgressIndicator(
//                                   strokeWidth: 2.5,
//                                   color: const Color(0xFFFF6B35),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),

//                       if (!hasMore)
//                         SliverToBoxAdapter(
//                           child: Padding(
//                             padding: const EdgeInsets.all(24),
//                             child: Center(
//                               child: Container(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 20,
//                                   vertical: 10,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: isDark
//                                       ? Colors.white.withOpacity(0.06)
//                                       : Colors.black.withOpacity(0.04),
//                                   borderRadius: BorderRadius.circular(20),
//                                 ),
//                                 child: Text(
//                                   "You've seen it all ✨",
//                                   style: TextStyle(
//                                     color: isDark
//                                         ? Colors.white54
//                                         : Colors.black45,
//                                     fontSize: 13,
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),

//                       const SliverToBoxAdapter(child: SizedBox(height: 80)),
//                     ],
//                   ),
//                 ),
//         ),
//       ),
//     );
//   }

//   // ═══════════════════════════════════════════
//   //  TOP BAR
//   // ═══════════════════════════════════════════
//   Widget _buildTopBar(bool isDark) {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(20, 12, 12, 0),
//       child: Row(
//         children: [
//           // Logo
//           ClipRRect(
//             borderRadius: BorderRadius.circular(12),
//             child: Image.network(
//               "https://ik.imagekit.io/dwpsklqy2/dbtsociety.jpeg",
//               height: 40,
//               width: 40,
//               fit: BoxFit.cover,
//             ),
//           ),
//           const SizedBox(width: 12),
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   "Samridhi Society",
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.w800,
//                     color: isDark ? Colors.white : const Color(0xFF1A1A2E),
//                     letterSpacing: -0.5,
//                   ),
//                 ),
//                 Text(
//                   "Discover amazing deals",
//                   style: TextStyle(
//                     fontSize: 12,
//                     color: isDark ? Colors.white38 : Colors.black38,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           _buildIconBtn(Icons.notifications_outlined, isDark, () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (_) => const NotificationScreen()),
//             );
//           }),
//           const SizedBox(width: 4),
//           _buildIconBtn(Icons.shopping_bag_outlined, isDark, () {
//             Navigator.push(
//               context,
//               MaterialPageRoute(builder: (_) => CartScreen()),
//             );
//           }, badge: true),
//         ],
//       ),
//     );
//   }

//   Widget _buildIconBtn(
//     IconData icon,
//     bool isDark,
//     VoidCallback onTap, {
//     bool badge = false,
//   }) {
//     return GestureDetector(
//       onTap: onTap,
//       child: Container(
//         height: 42,
//         width: 42,
//         decoration: BoxDecoration(
//           color: isDark ? Colors.white.withOpacity(0.07) : Colors.white,
//           borderRadius: BorderRadius.circular(14),
//           boxShadow: isDark
//               ? []
//               : [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.04),
//                     blurRadius: 8,
//                     offset: const Offset(0, 2),
//                   ),
//                 ],
//         ),
//         child: Stack(
//           alignment: Alignment.center,
//           children: [
//             Icon(
//               icon,
//               size: 22,
//               color: isDark ? Colors.white70 : Colors.black87,
//             ),
//             if (badge)
//               Positioned(
//                 top: 8,
//                 right: 8,
//                 child: Container(
//                   width: 8,
//                   height: 8,
//                   decoration: const BoxDecoration(
//                     color: Color(0xFFFF6B35),
//                     shape: BoxShape.circle,
//                   ),
//                 ),
//               ),
//           ],
//         ),
//       ),
//     );
//   }

//   // ═══════════════════════════════════════════
//   //  SEARCH
//   // ═══════════════════════════════════════════
//   Widget _buildModernSearch(bool isDark) {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
//       child: AnimatedContainer(
//         duration: const Duration(milliseconds: 250),
//         decoration: BoxDecoration(
//           color: isDark ? Colors.white.withOpacity(0.07) : Colors.white,
//           borderRadius: BorderRadius.circular(16),
//           border: Border.all(
//             color: _searchFocused
//                 ? const Color(0xFFFF6B35).withOpacity(0.5)
//                 : Colors.transparent,
//             width: 1.5,
//           ),
//           boxShadow: _searchFocused
//               ? [
//                   BoxShadow(
//                     color: const Color(0xFFFF6B35).withOpacity(0.08),
//                     blurRadius: 20,
//                     spreadRadius: 0,
//                   ),
//                 ]
//               : [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.03),
//                     blurRadius: 8,
//                     offset: const Offset(0, 2),
//                   ),
//                 ],
//         ),
//         child: TextField(
//           controller: _searchController,
//           onChanged: (_) => setState(_applyFilters),
//           onTap: () => setState(() => _searchFocused = true),
//           onEditingComplete: () => setState(() => _searchFocused = false),
//           style: TextStyle(
//             fontSize: 14,
//             color: isDark ? Colors.white : Colors.black87,
//           ),
//           decoration: InputDecoration(
//             hintText: "Search for products, brands...",
//             hintStyle: TextStyle(
//               color: isDark ? Colors.white30 : Colors.black26,
//               fontSize: 14,
//             ),
//             prefixIcon: Icon(
//               Icons.search_rounded,
//               size: 22,
//               color: _searchFocused
//                   ? const Color(0xFFFF6B35)
//                   : (isDark ? Colors.white30 : Colors.black26),
//             ),
//             suffixIcon: _searchController.text.isNotEmpty
//                 ? GestureDetector(
//                     onTap: () {
//                       _searchController.clear();
//                       setState(_applyFilters);
//                     },
//                     child: Icon(
//                       Icons.close_rounded,
//                       size: 18,
//                       color: isDark ? Colors.white30 : Colors.black26,
//                     ),
//                   )
//                 : null,
//             border: InputBorder.none,
//             contentPadding: const EdgeInsets.symmetric(
//               vertical: 14,
//               horizontal: 16,
//             ),
//           ),
//         ),
//       ),
//     );
//   }

//   // ═══════════════════════════════════════════
//   //  CATEGORIES (scrollable pills with icons)
//   // ═══════════════════════════════════════════
//   Widget _buildModernCategories(bool isDark) {
//     return SizedBox(
//       height: 52,
//       child: ListView.separated(
//         scrollDirection: Axis.horizontal,
//         padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
//         separatorBuilder: (_, __) => const SizedBox(width: 8),
//         itemCount: categories.length,
//         itemBuilder: (_, index) {
//           final category = categories[index];
//           final isSelected =
//               selectedType == category ||
//               (category == "All" && selectedType == null);

//           return GestureDetector(
//             onTap: () {
//               HapticFeedback.selectionClick();
//               setState(() {
//                 selectedType = category == "All" ? null : category;
//               });
//               fetchProducts(reset: true);
//             },
//             child: AnimatedContainer(
//               duration: const Duration(milliseconds: 250),
//               padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
//               decoration: BoxDecoration(
//                 gradient: isSelected
//                     ? const LinearGradient(
//                         colors: [Color(0xFFFF6B35), Color(0xFFFF8F65)],
//                       )
//                     : null,
//                 color: isSelected
//                     ? null
//                     : isDark
//                     ? Colors.white.withOpacity(0.06)
//                     : Colors.white,
//                 borderRadius: BorderRadius.circular(14),
//                 boxShadow: isSelected
//                     ? [
//                         BoxShadow(
//                           color: const Color(0xFFFF6B35).withOpacity(0.3),
//                           blurRadius: 12,
//                           offset: const Offset(0, 4),
//                         ),
//                       ]
//                     : [],
//               ),
//               child: Row(
//                 children: [
//                   Icon(
//                     _categoryIcon(category),
//                     size: 16,
//                     color: isSelected
//                         ? Colors.white
//                         : isDark
//                         ? Colors.white54
//                         : Colors.black45,
//                   ),
//                   const SizedBox(width: 6),
//                   Text(
//                     category,
//                     style: TextStyle(
//                       fontSize: 13,
//                       fontWeight: isSelected
//                           ? FontWeight.w700
//                           : FontWeight.w500,
//                       color: isSelected
//                           ? Colors.white
//                           : isDark
//                           ? Colors.white70
//                           : Colors.black54,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   // ═══════════════════════════════════════════
//   //  BANNER (carousel with gradient overlays)
//   // ═══════════════════════════════════════════
//   Widget _buildModernBanner(bool isDark) {
//     final banners = [
//       {
//         'text': 'Get more Coins\nwith every purchase!',
//         'gradient': [const Color(0xFFFF6B35), const Color(0xFFFF8F65)],
//         'icon': Icons.monetization_on_rounded,
//       },
//       {
//         'text': 'Free delivery on\norders above ₹499',
//         'gradient': [const Color(0xFF6C63FF), const Color(0xFF8B83FF)],
//         'icon': Icons.local_shipping_rounded,
//       },
//       {
//         'text': 'Exclusive member\nrewards await!',
//         'gradient': [const Color(0xFF00B894), const Color(0xFF55EFC4)],
//         'icon': Icons.star_rounded,
//       },
//     ];

//     return SizedBox(
//       height: 160,
//       child: PageView.builder(
//         controller: _bannerController,
//         itemCount: banners.length,
//         itemBuilder: (_, index) {
//           final banner = banners[index];
//           return AnimatedBuilder(
//             animation: _bannerController,
//             builder: (_, child) {
//               double scale = 1.0;
//               if (_bannerController.position.haveDimensions) {
//                 final page = _bannerController.page ?? 0;
//                 scale = (1 - (page - index).abs() * 0.08).clamp(0.92, 1.0);
//               }
//               return Transform.scale(scale: scale, child: child);
//             },
//             child: Container(
//               margin: const EdgeInsets.symmetric(horizontal: 6, vertical: 14),
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: banner['gradient'] as List<Color>,
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//                 borderRadius: BorderRadius.circular(22),
//                 boxShadow: [
//                   BoxShadow(
//                     color: (banner['gradient'] as List<Color>)[0].withOpacity(
//                       0.3,
//                     ),
//                     blurRadius: 20,
//                     offset: const Offset(0, 8),
//                   ),
//                 ],
//               ),
//               child: Stack(
//                 children: [
//                   // Background pattern
//                   Positioned(
//                     right: -20,
//                     bottom: -20,
//                     child: Icon(
//                       banner['icon'] as IconData,
//                       size: 120,
//                       color: Colors.white.withOpacity(0.15),
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.all(24),
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Text(
//                           banner['text'] as String,
//                           style: const TextStyle(
//                             fontSize: 20,
//                             fontWeight: FontWeight.w800,
//                             color: Colors.white,
//                             height: 1.2,
//                           ),
//                         ),
//                         const SizedBox(height: 10),
//                         Container(
//                           padding: const EdgeInsets.symmetric(
//                             horizontal: 14,
//                             vertical: 6,
//                           ),
//                           decoration: BoxDecoration(
//                             color: Colors.white.withOpacity(0.25),
//                             borderRadius: BorderRadius.circular(20),
//                           ),
//                           child: const Text(
//                             "Shop Now →",
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: 12,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }

//   // ═══════════════════════════════════════════
//   //  SECTION TITLE
//   // ═══════════════════════════════════════════
//   Widget _buildSectionTitle(String title, bool isDark) {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text(
//             title,
//             style: TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.w800,
//               color: isDark ? Colors.white : const Color(0xFF1A1A2E),
//               letterSpacing: -0.3,
//             ),
//           ),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
//             decoration: BoxDecoration(
//               color: isDark
//                   ? Colors.white.withOpacity(0.06)
//                   : const Color(0xFFFF6B35).withOpacity(0.08),
//               borderRadius: BorderRadius.circular(10),
//             ),
//             child: Text(
//               "See All",
//               style: TextStyle(
//                 fontSize: 12,
//                 fontWeight: FontWeight.w600,
//                 color: const Color(0xFFFF6B35),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   // ═══════════════════════════════════════════
//   //  TRENDING (horizontal cards)
//   // ═══════════════════════════════════════════
//   Widget _buildModernTrending(bool isDark) {
//     return SizedBox(
//       height: 220,
//       child: ListView.builder(
//         scrollDirection: Axis.horizontal,
//         padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
//         physics: const BouncingScrollPhysics(),
//         itemCount: trendingProducts.length,
//         itemBuilder: (_, index) => Container(
//           width: 155,
//           margin: const EdgeInsets.only(right: 12),
//           child: ProductTrendingCard(product: trendingProducts[index]),
//         ),
//       ),
//     );
//   }

//   // ═══════════════════════════════════════════
//   //  MIXED PRODUCT GRID (industry-style layout)
//   //  Pattern: 2-col row, 1-col wide, 2-col row, 3-col row
//   // ═══════════════════════════════════════════
//   SliverList _buildMixedProductGrid(bool isDark, double screenW) {
//     final items = filteredProducts;
//     final List<Widget> rows = [];
//     int i = 0;
//     int patternIndex = 0;

//     while (i < items.length) {
//       switch (patternIndex % 4) {
//         case 0: // 2-column standard row
//           if (i + 1 < items.length) {
//             rows.add(_buildTwoColRow(items[i], items[i + 1], isDark, screenW));
//             i += 2;
//           } else {
//             rows.add(_buildSingleWide(items[i], isDark, screenW));
//             i += 1;
//           }
//           break;

//         case 1: // 1-column wide/featured card
//           rows.add(_buildSingleWide(items[i], isDark, screenW, featured: true));
//           i += 1;
//           break;

//         case 2: // 2-column standard row
//           if (i + 1 < items.length) {
//             rows.add(_buildTwoColRow(items[i], items[i + 1], isDark, screenW));
//             i += 2;
//           } else {
//             rows.add(_buildSingleWide(items[i], isDark, screenW));
//             i += 1;
//           }
//           break;

//         case 3: // 3-column compact row
//           final count = (items.length - i).clamp(1, 3);
//           final rowItems = items.sublist(i, i + count);
//           rows.add(_buildThreeColRow(rowItems, isDark, screenW));
//           i += count;
//           break;
//       }
//       patternIndex++;
//     }

//     return SliverList(
//       delegate: SliverChildBuilderDelegate(
//         (context, index) => rows[index],
//         childCount: rows.length,
//       ),
//     );
//   }

//   Widget _buildTwoColRow(
//     Map<String, dynamic> a,
//     Map<String, dynamic> b,
//     bool isDark,
//     double screenW,
//   ) {
//     final cardW = (screenW - 52) / 2;
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(20, 6, 20, 6),
//       child: Row(
//         children: [
//           SizedBox(
//             width: cardW,
//             child: GestureDetector(
//               onTap: () => _trackUserClick(a),
//               child: ProductCard(product: a),
//             ),
//           ),
//           const SizedBox(width: 12),
//           SizedBox(
//             width: cardW,
//             child: GestureDetector(
//               onTap: () => _trackUserClick(b),
//               child: ProductCard(product: b),
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildSingleWide(
//     Map<String, dynamic> product,
//     bool isDark,
//     double screenW, {
//     bool featured = false,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(20, 6, 20, 6),
//       child: GestureDetector(
//         onTap: () => _trackUserClick(product),
//         child: ProductCard(
//           product: product,
//           // isWide: true,
//           // isFeatured: featured,
//         ),
//       ),
//     );
//   }

//   Widget _buildThreeColRow(
//     List<Map<String, dynamic>> items,
//     bool isDark,
//     double screenW,
//   ) {
//     final cardW = (screenW - 60) / 3;
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(20, 6, 20, 6),
//       child: Row(
//         children: items.asMap().entries.map((entry) {
//           return Padding(
//             padding: EdgeInsets.only(
//               right: entry.key < items.length - 1 ? 10 : 0,
//             ),
//             child: SizedBox(
//               width: cardW,
//               child: GestureDetector(
//                 onTap: () => _trackUserClick(entry.value),
//                 child: ProductCard(product: entry.value),
//               ),
//             ),
//           );
//         }).toList(),
//       ),
//     );
//   }

//   // ═══════════════════════════════════════════
//   //  SKELETON LOADING
//   // ═══════════════════════════════════════════
//   Widget _buildModernSkeleton(bool isDark) {
//     return SingleChildScrollView(
//       padding: const EdgeInsets.all(20),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Top bar skeleton
//           Row(
//             children: [
//               _skeletonBox(40, 40, 12, isDark),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     _skeletonBox(14, 120, 6, isDark),
//                     const SizedBox(height: 6),
//                     _skeletonBox(10, 80, 6, isDark),
//                   ],
//                 ),
//               ),
//               _skeletonBox(42, 42, 14, isDark),
//               const SizedBox(width: 8),
//               _skeletonBox(42, 42, 14, isDark),
//             ],
//           ),
//           const SizedBox(height: 20),
//           // Search skeleton
//           _skeletonBox(48, double.infinity, 16, isDark),
//           const SizedBox(height: 16),
//           // Categories skeleton
//           Row(
//             children: List.generate(
//               4,
//               (i) => Padding(
//                 padding: const EdgeInsets.only(right: 8),
//                 child: _skeletonBox(36, 80, 14, isDark),
//               ),
//             ),
//           ),
//           const SizedBox(height: 20),
//           // Banner skeleton
//           _skeletonBox(140, double.infinity, 22, isDark),
//           const SizedBox(height: 24),
//           // Product grid skeleton
//           Row(
//             children: [
//               Expanded(child: _skeletonBox(200, double.infinity, 16, isDark)),
//               const SizedBox(width: 12),
//               Expanded(child: _skeletonBox(200, double.infinity, 16, isDark)),
//             ],
//           ),
//           const SizedBox(height: 12),
//           _skeletonBox(160, double.infinity, 16, isDark),
//           const SizedBox(height: 12),
//           Row(
//             children: [
//               Expanded(child: _skeletonBox(200, double.infinity, 16, isDark)),
//               const SizedBox(width: 12),
//               Expanded(child: _skeletonBox(200, double.infinity, 16, isDark)),
//             ],
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _skeletonBox(double h, double w, double r, bool isDark) {
//     return Container(
//       height: h,
//       width: w,
//       decoration: BoxDecoration(
//         color: isDark ? Colors.white.withOpacity(0.06) : Colors.grey.shade200,
//         borderRadius: BorderRadius.circular(r),
//       ),
//     );
//   }
// }

// // Small helper for animated banner
// class AnimatedBuilder extends StatelessWidget {
//   final Listenable animation;
//   final Widget Function(BuildContext, Widget?) builder;
//   final Widget? child;
//   const AnimatedBuilder({
//     super.key,
//     required this.animation,
//     required this.builder,
//     this.child,
//   });
//   @override
//   Widget build(BuildContext context) =>
//       AnimatedBuilder2(animation: animation, builder: builder, child: child);
// }

// // Use AnimatedBuilder from Flutter
// typedef AnimatedBuilder2 = AnimatedBuilder;
