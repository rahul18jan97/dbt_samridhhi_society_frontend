import 'package:dbt_samridhhi_society/core/api/api_service.dart';
import 'package:flutter/material.dart';

class HistoryScreen extends StatefulWidget {
  final String mobileNumber;

  const HistoryScreen({super.key, required this.mobileNumber});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<Map<String, dynamic>> history = [];
  List<Map<String, dynamic>> filteredHistory = [];
  String selectedCategory = "ALL";
  bool loading = true;

  @override
  void initState() {
    super.initState();
    fetchHistory();
  }

  Future<void> fetchHistory() async {
    final res = await ApiService.getHistory(mobileNumber: widget.mobileNumber);

    history = List<Map<String, dynamic>>.from(res['data']);
    _applyFilter();
    setState(() => loading = false);
  }

  void _applyFilter() {
    if (selectedCategory == "ALL") {
      filteredHistory = history;
    } else {
      filteredHistory = history
          .where((e) => e['category'] == selectedCategory)
          .toList();
    }
  }

  List<String> getCategories() {
    final categories = history
        .map((e) => e['category']?.toString() ?? '')
        .toSet()
        .toList();

    categories.sort();
    return [...categories, "ALL"];
  }

  IconData getCategoryIcon(String category) {
    switch (category.toUpperCase()) {
      case "PRODUCT":
        return Icons.inventory_2;
      case "WALLET":
        return Icons.account_balance_wallet;
      case "USER":
        return Icons.person;
      case "ORDER":
        return Icons.shopping_cart;
      default:
        return Icons.notifications;
    }
  }

  @override
  Widget build(BuildContext context) {
    if (loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final categories = getCategories();

    return Scaffold(
      appBar: AppBar(title: const Text("History")),
      body: Column(
        children: [
          // 🔹 Horizontal Category Scroll
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                final isSelected = selectedCategory == category;

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedCategory = category;
                      _applyFilter();
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 8,
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: isSelected ? Colors.blue : Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: Text(
                        category,
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.black,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // 🔹 History List
          Expanded(
            child: ListView.builder(
              itemCount: filteredHistory.length,
              itemBuilder: (context, index) {
                final item = filteredHistory[index];

                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  elevation: 2,
                  child: ListTile(
                    leading: Icon(
                      getCategoryIcon(item['category'] ?? ''),
                      color: Colors.blue,
                    ),
                    title: Text(
                      item['title'] ?? '',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(item['message'] ?? ''),
                        const SizedBox(height: 4),
                        Text(
                          item['created_at'] ?? '',
                          style: const TextStyle(
                            fontSize: 12,
                            color: Colors.grey,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
