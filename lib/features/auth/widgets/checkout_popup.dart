import 'package:flutter/material.dart';
import 'package:dbt_samridhhi_society/core/api/api_service.dart';
import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
import 'package:dbt_samridhhi_society/features/dashboard/dashboard_screen.dart';

enum PurchaseFor { self, team, others }

class CheckoutPopup extends StatefulWidget {
  final double totalMrp, totalSelling, totalDiscount, totalGst, totalPayable;

  const CheckoutPopup({
    super.key,
    required this.totalMrp,
    required this.totalSelling,
    required this.totalDiscount,
    required this.totalGst,
    required this.totalPayable,
  });

  @override
  State<CheckoutPopup> createState() => _CheckoutPopupState();
}

class _CheckoutPopupState extends State<CheckoutPopup> {
  PurchaseFor selected = PurchaseFor.self;

  String? selectedMobile;
  dynamic selectedMember;

  final TextEditingController searchCtrl = TextEditingController();

  List<dynamic> members = [];
  bool loadingMembers = false;

  @override
  void initState() {
    super.initState();
    selectedMobile = UserSession.user['mobile_number'];
  }

  // 🔍 SEARCH MEMBERS (TEAM / ALL)
  Future<void> searchMembers(String text) async {
    if (text.length < 2) {
      setState(() => members = []);
      return;
    }

    setState(() => loadingMembers = true);

    final res = await ApiService.searchMembers(
      scope: selected == PurchaseFor.team ? "TEAM" : "ALL",
      searchType: "MOBILE",
      searchText: text,
    );

    setState(() {
      members = res.data['data'] ?? [];
      loadingMembers = false;
    });
  }

  void resetSelection() {
    searchCtrl.clear();
    members.clear();
    selectedMember = null;
    selectedMobile = null;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Order Summary",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),
            _price("Total MRP", widget.totalMrp),
            _price("Selling Price", widget.totalSelling),
            _price("Discount", widget.totalDiscount),
            _price("GST", widget.totalGst),
            const Divider(),
            _price("Final Payable", widget.totalPayable, bold: true),

            const SizedBox(height: 16),
            const Text(
              "Purchase For",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            RadioListTile(
              title: const Text("Self"),
              value: PurchaseFor.self,
              groupValue: selected,
              onChanged: (val) {
                setState(() {
                  selected = val!;
                  resetSelection();
                  selectedMobile = UserSession.user['mobile_number'];
                });
              },
            ),

            RadioListTile(
              title: const Text("Team"),
              value: PurchaseFor.team,
              groupValue: selected,
              onChanged: (val) {
                setState(() {
                  selected = val!;
                  resetSelection();
                });
              },
            ),

            RadioListTile(
              title: const Text("Others"),
              value: PurchaseFor.others,
              groupValue: selected,
              onChanged: (val) {
                setState(() {
                  selected = val!;
                  resetSelection();
                });
              },
            ),

            // 🔽 SEARCH DROPDOWN (TEAM / OTHERS)
            if (selected != PurchaseFor.self) ...[
              const SizedBox(height: 8),

              TextField(
                controller: searchCtrl,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  hintText: selected == PurchaseFor.team
                      ? "Search team member by mobile"
                      : "Search user by mobile",
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onChanged: searchMembers,
              ),

              const SizedBox(height: 8),

              if (loadingMembers)
                const Center(child: CircularProgressIndicator()),

              if (!loadingMembers && members.isNotEmpty)
                Container(
                  height: 200,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListView.builder(
                    itemCount: members.length,
                    itemBuilder: (ctx, i) {
                      final m = members[i];
                      return ListTile(
                        title: Text(m['full_name']),
                        subtitle: Text(m['mobile_number']),
                        trailing: selectedMember == m
                            ? const Icon(
                                Icons.check_circle,
                                color: Colors.green,
                              )
                            : null,
                        onTap: () {
                          setState(() {
                            selectedMember = m;
                            selectedMobile = m['mobile_number'];
                            searchCtrl.text = m['mobile_number'];
                            members.clear();
                          });
                        },
                      );
                    },
                  ),
                ),
            ],

            const SizedBox(height: 16),

            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                child: const Text("Confirm Purchase"),
                onPressed: () async {
                  if (selected != PurchaseFor.self && selectedMobile == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Please select a member")),
                    );
                    return;
                  }

                  final res = await ApiService.checkoutCart(
                    purchaseForMobile: selectedMobile!,
                    purchasedByMobile: UserSession.user['mobile_number'],
                    purchaseType: selected.name.toUpperCase(),
                  );

                  if (res.data['status'] == true) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Purchase Successful")),
                    );

                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const DashboardScreen(),
                      ),
                      (_) => false,
                    );
                  } else {
                    // print(res.data['message'].toString());

                    showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          title: const Text("Message"),
                          content: Text(res.data['message'].toString()),
                          actions: [
                            TextButton(
                              onPressed: () {
                                Navigator.pop(context);
                              },
                              child: const Text("OK"),
                            ),
                          ],
                        );
                      },
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _price(String title, double value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title),
          Text(
            "₹${value.toStringAsFixed(2)}",
            style: TextStyle(fontWeight: bold ? FontWeight.bold : null),
          ),
        ],
      ),
    );
  }
}
