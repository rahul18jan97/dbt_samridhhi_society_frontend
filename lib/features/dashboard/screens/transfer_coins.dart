// import 'package:dbt_samridhhi_society/core/api/api_service.dart';
// import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
// import 'package:flutter/material.dart';

// class TransferCoinScreen extends StatefulWidget {
//   const TransferCoinScreen({super.key});

//   @override
//   State<TransferCoinScreen> createState() => _TransferCoinScreenState();
// }

// class _TransferCoinScreenState extends State<TransferCoinScreen> {
//   final _formKey = GlobalKey<FormState>();
//   // final receiverController = TextEditingController();
//   final amountController = TextEditingController();
//   List<dynamic> members = [];
//   bool loadingMembers = false;
//   final TextEditingController searchCtrl = TextEditingController();

//   bool isLoading = false;
//   String? selectedMobile;
//   dynamic selectedMember;

//   Future<void> transfer() async {
//     if (!_formKey.currentState!.validate()) return;

//     setState(() => isLoading = true);

//     try {
//       final res = await ApiService.transferCoin(
//         receiverMobile: searchCtrl.text.trim(),
//         amount: amountController.text.trim(),
//       );

//       final data = res.data;

//       showDialog(
//         context: context,
//         builder: (_) => AlertDialog(
//           title: Text(data['status'] ? "Success" : "Error"),
//           content: Text(data['message']),
//           actions: [
//             TextButton(
//               onPressed: () {
//                 Navigator.pop(context);
//                 if (data['status'] == true) Navigator.pop(context);
//               },
//               child: const Text("OK"),
//             ),
//           ],
//         ),
//       );
//     } catch (e) {
//       showDialog(
//         context: context,
//         builder: (_) =>
//             const AlertDialog(content: Text("Something went wrong")),
//       );
//     }

//     setState(() => isLoading = false);
//   }

//   // 🔍 SEARCH MEMBERS (TEAM / ALL)
//   Future<void> searchMembers(String text) async {
//     if (text.length < 2) {
//       setState(() => members = []);
//       return;
//     }

//     setState(() => loadingMembers = true);

//     final res = await ApiService.searchMembers(
//       scope: "ALL",
//       searchType: "MOBILE",
//       searchText: text,
//     );

//     setState(() {
//       members = res.data['data'] ?? [];
//       loadingMembers = false;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     final isDark = Theme.of(context).brightness == Brightness.dark;

//     return Scaffold(
//       appBar: AppBar(title: const Text("Transfer Coin")),
//       body: Container(
//         padding: const EdgeInsets.all(20),
//         child: Form(
//           key: _formKey,
//           child: Column(
//             children: [
//               const SizedBox(height: 30),

//               // Receiver Mobile
//               TextFormField(
//                 controller: searchCtrl,
//                 keyboardType: TextInputType.phone,
//                 onChanged: searchMembers,
//                 maxLength: 10,
//                 decoration: InputDecoration(
//                   labelText: "Receiver Mobile Number",
//                   prefixIcon: const Icon(Icons.phone),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                 ),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return "Enter receiver mobile number";
//                   }
//                   if (value.length != 10) {
//                     return "Enter valid 10 digit number";
//                   }
//                   if (value == UserSession.user['mobile_number']) {
//                     return "You cannot transfer to yourself";
//                   }
//                   return null;
//                 },
//               ),
//               const SizedBox(height: 20),

//               if (loadingMembers)
//                 SizedBox(
//                   height: 15,
//                   child: const Center(child: CircularProgressIndicator()),
//                 ),

//               // if (!loadingMembers && members.isNotEmpty)
//               Container(
//                 height: 100,
//                 decoration: BoxDecoration(
//                   border: Border.all(color: Colors.grey.shade300),
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//                 child: ListView.builder(
//                   itemCount: members.length,
//                   itemBuilder: (ctx, i) {
//                     final m = members[i];
//                     return ListTile(
//                       title: Text(m['full_name']),
//                       subtitle: Text(m['mobile_number']),
//                       trailing: selectedMember == m
//                           ? const Icon(Icons.check_circle, color: Colors.green)
//                           : null,
//                       onTap: () {
//                         setState(() {
//                           selectedMember = m;
//                           selectedMobile = m['mobile_number'];
//                           searchCtrl.text = m['mobile_number'];
//                           members.clear();
//                         });
//                       },
//                     );
//                   },
//                 ),
//               ),
//               const SizedBox(height: 20),

//               // Amount
//               TextFormField(
//                 controller: amountController,
//                 keyboardType: TextInputType.number,
//                 decoration: InputDecoration(
//                   labelText: "Amount",
//                   prefixIcon: const Icon(Icons.currency_rupee),
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                 ),
//                 validator: (value) {
//                   if (value == null || value.isEmpty) {
//                     return "Enter amount";
//                   }
//                   final amount = double.tryParse(value);
//                   if (amount == null || amount <= 0) {
//                     return "Enter valid amount";
//                   }
//                   return null;
//                 },
//               ),

//               const SizedBox(height: 40),

//               SizedBox(
//                 width: double.infinity,
//                 height: 50,
//                 child: ElevatedButton(
//                   onPressed: isLoading ? null : transfer,
//                   style: ElevatedButton.styleFrom(
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(12),
//                     ),
//                   ),
//                   child: isLoading
//                       ? const CircularProgressIndicator(color: Colors.white)
//                       : const Text("Transfer", style: TextStyle(fontSize: 16)),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'package:dbt_samridhhi_society/core/api/api_service.dart';
import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
import 'package:flutter/material.dart';

class TransferCoinScreen extends StatefulWidget {
  const TransferCoinScreen({super.key});

  @override
  State<TransferCoinScreen> createState() => _TransferCoinScreenState();
}

class _TransferCoinScreenState extends State<TransferCoinScreen> {
  final _formKey = GlobalKey<FormState>();
  final amountController = TextEditingController();
  final TextEditingController searchCtrl = TextEditingController();

  List<dynamic> members = [];
  bool loadingMembers = false;
  bool isLoading = false;

  String? selectedMobile;
  dynamic selectedMember;

  Future<void> transfer() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    try {
      final res = await ApiService.transferCoin(
        receiverMobile: searchCtrl.text.trim(),
        amount: amountController.text.trim(),
      );

      final data = res.data;

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            data['status'] ? "Transfer Successful 🎉" : "Transfer Failed",
          ),
          content: Text(data['message']),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                if (data['status'] == true) Navigator.pop(context);
              },
              child: const Text("OK"),
            ),
          ],
        ),
      );
    } catch (e) {
      showDialog(
        context: context,
        builder: (_) =>
            const AlertDialog(content: Text("Something went wrong")),
      );
    }

    setState(() => isLoading = false);
  }

  Future<void> searchMembers(String text) async {
    if (text.length < 2) {
      setState(() => members = []);
      return;
    }

    setState(() => loadingMembers = true);

    final res = await ApiService.searchMembers(
      scope: "ALL",
      searchType: "MOBILE",
      searchText: text,
    );

    setState(() {
      members = res.data['data'] ?? [];
      loadingMembers = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Transfer Coins"),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              /// 💎 MAIN CARD
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 15,
                      spreadRadius: 2,
                    ),
                  ],
                  color: Theme.of(context).cardColor,
                ),
                child: Column(
                  children: [
                    /// Receiver Field
                    TextFormField(
                      controller: searchCtrl,
                      keyboardType: TextInputType.phone,
                      onChanged: searchMembers,
                      maxLength: 10,
                      decoration: InputDecoration(
                        labelText: "Receiver Mobile Number",
                        prefixIcon: const Icon(Icons.phone_android),
                        filled: true,
                        fillColor: Colors.grey.shade100,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Enter receiver mobile number";
                        }
                        if (value.length != 10) {
                          return "Enter valid 10 digit number";
                        }
                        if (value == UserSession.user['mobile_number']) {
                          return "You cannot transfer to yourself";
                        }
                        return null;
                      },
                    ),

                    const SizedBox(height: 10),

                    if (loadingMembers)
                      const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: CircularProgressIndicator(),
                      ),

                    if (!loadingMembers && members.isNotEmpty)
                      Container(
                        height: 120,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: ListView.builder(
                          itemCount: members.length,
                          itemBuilder: (ctx, i) {
                            final m = members[i];
                            return ListTile(
                              leading: const CircleAvatar(
                                child: Icon(Icons.person),
                              ),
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

                    const SizedBox(height: 20),

                    /// Amount Field
                    TextFormField(
                      controller: amountController,
                      keyboardType: TextInputType.number,
                      decoration: InputDecoration(
                        labelText: "Amount",
                        prefixIcon: const Icon(Icons.currency_rupee),
                        filled: true,
                        fillColor: Colors.grey.shade100,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "Enter amount";
                        }
                        final amount = double.tryParse(value);
                        if (amount == null || amount <= 0) {
                          return "Enter valid amount";
                        }
                        return null;
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 40),

              /// 🚀 MODERN GRADIENT BUTTON
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: isLoading ? null : transfer,
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.zero,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Ink(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Colors.blue, Colors.deepPurple],
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Container(
                      alignment: Alignment.center,
                      child: isLoading
                          ? const CircularProgressIndicator(color: Colors.white)
                          : const Text(
                              "Transfer Coins",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
