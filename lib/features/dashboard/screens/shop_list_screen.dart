import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:dbt_samridhhi_society/core/api/api_service.dart';
import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
import 'lead_update_edit.dart';

class ShopListScreen extends StatefulWidget {
  final String status;
  const ShopListScreen({super.key, required this.status});

  @override
  State<ShopListScreen> createState() => _ShopListScreenState();
}

class _ShopListScreenState extends State<ShopListScreen> {
  List<Map<String, dynamic>> leads = [];
  final searchCtrl = TextEditingController();
  bool loading = false;

  Future<void> load() async {
    setState(() => loading = true);

    final res = await ApiService.getShopsByStatus(
      leadStatus: "NEW",
      createdBy: UserSession.user['mobile_number'],
      search: searchCtrl.text,
    );

    final data = res['data'];
    // print("Leads loaded: ${data}");

    setState(() {
      leads = (data is List)
          ? data.map((e) => Map<String, dynamic>.from(e)).toList()
          : [];
      loading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Shops")),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              controller: searchCtrl,
              decoration: const InputDecoration(
                hintText: "Search by name or mobile",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
              onChanged: (_) => load(),
            ),
          ),
          Expanded(
            child: loading
                ? const Center(child: CircularProgressIndicator())
                : leads.isEmpty
                ? const Center(child: Text("No leads found"))
                : ListView.builder(
                    itemCount: leads.length,
                    itemBuilder: (_, i) {
                      final lead = leads[i];

                      final name = (lead['name'] ?? '').toString().trim();
                      final mobile =
                          ("Mobile: " + (lead['mobile_number'] ?? ''))
                              .toString()
                              .trim();
                      final status = (lead['lead_status'] ?? '').toString();
                      final lead_id = ("ID: " + lead['lead_id'] ?? '')
                          .toString();
                      final meeting_datetime =
                          ("Date: " + lead['meeting_datetime'] ?? '')
                              .toString();
                      Map<String, dynamic> objectData = {};
                      try {
                        objectData = lead['object_data'] ?? '{}';
                      } catch (_) {}

                      final city = objectData['city'] ?? '';
                      final state = objectData['state'] ?? '';
                      final product =
                          "Required: ${objectData['product'] ?? ''}";
                      // final probability = objectData['probability'] ?? '';
                      // final callType = objectData['call_type'] ?? '';
                      final remarks = "Remark: ${objectData['remarks'] ?? ''}";
                      final address = objectData['address'] ?? '';
                      return Card(
                        elevation: 4,
                        margin: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 8,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: InkWell(
                          borderRadius: BorderRadius.circular(16),
                          onTap: () => {},
                          // Navigator.push(
                          //   context,
                          //   MaterialPageRoute(
                          //     builder: (_) => LeadEditScreen(lead: lead),
                          //   ),
                          // ).then((_) => load())
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                /// HEADER ROW
                                Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 24,
                                      child: Text(
                                        name.isNotEmpty
                                            ? name[0].toUpperCase()
                                            : "?",
                                        style: const TextStyle(fontSize: 20),
                                      ),
                                    ),
                                    const SizedBox(width: 12),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            name.isEmpty
                                                ? "Unnamed Lead"
                                                : name,
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  mobile.isEmpty
                                                      ? "No mobile"
                                                      : mobile,
                                                  style: const TextStyle(
                                                    color: Colors.grey,
                                                  ),
                                                ),
                                              ),
                                              // Expanded(
                                              //   child: Text(
                                              //     meeting_datetime.isEmpty
                                              //         ? "No Meeting datetime"
                                              //         : meeting_datetime,
                                              //     style: const TextStyle(
                                              //       color: Colors.grey,
                                              //     ),
                                              //   ),
                                              // ),
                                            ],
                                          ),

                                          // const SizedBox(height: 4),
                                          // const SizedBox(height: 4),
                                          // Text(
                                          //   lead_id.isEmpty
                                          //       ? "No lead ID"
                                          //       : lead_id,
                                          //   style: const TextStyle(
                                          //     color: Colors.grey,
                                          //   ),
                                          // ),
                                          const SizedBox(height: 4),
                                          Text(
                                            product.isEmpty
                                                ? "No product"
                                                : product,
                                            style: const TextStyle(
                                              color: Colors.grey,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            address.isEmpty
                                                ? "No address"
                                                : 'Address: $address, $city, $state',
                                            style: const TextStyle(
                                              color: Colors.grey,
                                            ),
                                          ),
                                          const SizedBox(height: 4),
                                          Text(
                                            remarks.isEmpty
                                                ? "No remarks"
                                                : remarks,
                                            style: const TextStyle(
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 10,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        // color: Colors.blue.shade50,
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        status,
                                        style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 14),

                                /// DETAILS GRID
                                // Wrap(
                                //   spacing: 10,
                                //   runSpacing: 8,
                                //   children: [
                                //     _infoChip("📍 $city, $state"),
                                //     _infoChip("📦 $product"),
                                //     _infoChip("🔥 $probability"),
                                //     _infoChip("📞 $callType"),
                                //   ],
                                // ),
                              ],
                            ),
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

  Widget _infoChip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text, style: const TextStyle(fontSize: 12)),
    );
  }
}
