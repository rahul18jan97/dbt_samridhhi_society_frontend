// // recharge_screen.dart - Modern BillHub-style Mobile Recharge Screen
// import 'package:dbt_samridhhi_society/features/dashboard/screens/confirm_recharge_screen.dart';
// import 'package:flutter/material.dart';

// class MobileRechargeScreen extends StatefulWidget {
//   const MobileRechargeScreen({super.key});

//   @override
//   State<MobileRechargeScreen> createState() => _MobileRechargeScreenState();
// }

// class _MobileRechargeScreenState extends State<MobileRechargeScreen> {
//   final TextEditingController _phoneController = TextEditingController();
//   final TextEditingController _amountController = TextEditingController();
//   String? _selectedOperator;
//   String? _selectedPlan;
//   bool _isLoading = false;

//   // Demo operators and plans
//   final List<Map<String, dynamic>> operators = [
//     {'id': 'jio', 'name': 'Jio', 'icon': '📱', 'color': Colors.blue},
//     {'id': 'airtel', 'name': 'Airtel', 'icon': '📶', 'color': Colors.red},
//     {'id': 'vi', 'name': 'Vi', 'icon': '📡', 'color': Colors.purple},
//     {'id': 'bsnl', 'name': 'BSNL', 'icon': '📞', 'color': Colors.green},
//   ];

//   final List<Map<String, dynamic>> plans = [
//     {
//       'name': '₹28 (2GB/Day)',
//       'amount': 28,
//       'validity': '28 Days',
//       'cashback': 2.0,
//     },
//     {'name': '₹48 (3GB)', 'amount': 48, 'validity': '14 Days', 'cashback': 3.0},
//     {
//       'name': '₹149 (2GB/Day)',
//       'amount': 149,
//       'validity': '24 Days',
//       'cashback': 8.0,
//     },
//     {
//       'name': '₹209 (1.5GB/Day)',
//       'amount': 209,
//       'validity': '28 Days',
//       'cashback': 12.0,
//     },
//     {
//       'name': '₹299 (1.5GB/Day)',
//       'amount': 299,
//       'validity': '28 Days',
//       'cashback': 18.0,
//     },
//     {'name': 'Custom', 'amount': 0, 'validity': 'Custom', 'cashback': 0},
//   ];

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[50],
//       body: SafeArea(
//         child: Column(
//           children: [
//             // Modern App Bar
//             Container(
//               padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
//               decoration: BoxDecoration(
//                 gradient: LinearGradient(
//                   colors: [Colors.green.shade600, Colors.green.shade400],
//                   begin: Alignment.topLeft,
//                   end: Alignment.bottomRight,
//                 ),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.green.shade200,
//                     blurRadius: 20,
//                     offset: const Offset(0, 5),
//                   ),
//                 ],
//               ),
//               child: Row(
//                 children: [
//                   IconButton(
//                     onPressed: () => Navigator.of(context).pop(),
//                     icon: const Icon(Icons.arrow_back, color: Colors.white),
//                   ),
//                   Expanded(
//                     child: Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           'Mobile Recharge',
//                           style: TextStyle(
//                             color: Colors.white,
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                         Text(
//                           'Enter number to get plans',
//                           style: TextStyle(
//                             color: Colors.white.withOpacity(0.8),
//                             fontSize: 14,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   Stack(
//                     children: [
//                       IconButton(
//                         onPressed: () {},
//                         icon: const Icon(
//                           Icons.notifications,
//                           color: Colors.white,
//                         ),
//                       ),
//                       Positioned(
//                         top: 8,
//                         right: 8,
//                         child: Container(
//                           width: 12,
//                           height: 12,
//                           decoration: const BoxDecoration(
//                             color: Colors.red,
//                             shape: BoxShape.circle,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),

//             // Main Content
//             Expanded(
//               child: SingleChildScrollView(
//                 padding: const EdgeInsets.all(20),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Phone Number Input
//                     Container(
//                       width: double.infinity,
//                       padding: const EdgeInsets.all(20),
//                       decoration: BoxDecoration(
//                         gradient: LinearGradient(
//                           colors: [Colors.white, Colors.grey[50]!],
//                         ),
//                         borderRadius: BorderRadius.circular(20),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.05),
//                             blurRadius: 20,
//                             offset: const Offset(0, 10),
//                           ),
//                         ],
//                       ),
//                       child: Column(
//                         children: [
//                           Row(
//                             children: [
//                               Container(
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 15,
//                                   vertical: 12,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: Colors.green.shade50,
//                                   borderRadius: BorderRadius.circular(15),
//                                 ),
//                                 child: const Text(
//                                   '+91',
//                                   style: TextStyle(
//                                     fontSize: 18,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                 ),
//                               ),
//                               const SizedBox(width: 15),
//                               Expanded(
//                                 child: TextField(
//                                   controller: _phoneController,
//                                   keyboardType: TextInputType.phone,
//                                   style: const TextStyle(
//                                     fontSize: 20,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                   decoration: InputDecoration(
//                                     hintText: 'Enter mobile number',
//                                     hintStyle: TextStyle(
//                                       color: Colors.grey[400],
//                                       fontSize: 16,
//                                     ),
//                                     border: InputBorder.none,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                           const SizedBox(height: 15),
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Text(
//                                 'Balance: ₹${_selectedPlan != null ? (plans.firstWhere((p) => p['name'] == _selectedPlan)['amount'] ?? 0).toStringAsFixed(0) : '0'}',
//                                 style: TextStyle(
//                                   fontSize: 16,
//                                   fontWeight: FontWeight.bold,
//                                   color: Colors.green.shade600,
//                                 ),
//                               ),
//                               ElevatedButton.icon(
//                                 onPressed: _detectNumber,
//                                 icon: const Icon(Icons.refresh, size: 18),
//                                 label: const Text('Detect'),
//                                 style: ElevatedButton.styleFrom(
//                                   backgroundColor: Colors.green.shade600,
//                                   foregroundColor: Colors.white,
//                                   shape: RoundedRectangleBorder(
//                                     borderRadius: BorderRadius.circular(20),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),

//                     const SizedBox(height: 25),

//                     // Operator Selection
//                     if (_phoneController.text.isNotEmpty) ...[
//                       Text(
//                         'Select Operator',
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.grey[800],
//                         ),
//                       ),
//                       const SizedBox(height: 15),
//                       SizedBox(
//                         height: 60,
//                         child: ListView.builder(
//                           scrollDirection: Axis.horizontal,
//                           itemCount: operators.length,
//                           itemBuilder: (context, index) {
//                             final op = operators[index];
//                             final isSelected = _selectedOperator == op['id'];
//                             return GestureDetector(
//                               onTap: () => setState(() {
//                                 _selectedOperator = op['id'];
//                               }),
//                               child: Container(
//                                 margin: const EdgeInsets.only(right: 12),
//                                 padding: const EdgeInsets.symmetric(
//                                   horizontal: 20,
//                                   vertical: 12,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: isSelected
//                                       ? op['color']
//                                       : Colors.white,
//                                   borderRadius: BorderRadius.circular(25),
//                                   border: Border.all(
//                                     color: isSelected
//                                         ? Colors.transparent
//                                         : Colors.grey.shade300,
//                                   ),
//                                   boxShadow: [
//                                     BoxShadow(
//                                       color:
//                                           (isSelected
//                                                   ? op['color']
//                                                   : Colors.grey)[200]!
//                                               .withOpacity(0.3),
//                                       blurRadius: 10,
//                                     ),
//                                   ],
//                                 ),
//                                 child: Row(
//                                   mainAxisSize: MainAxisSize.min,
//                                   children: [
//                                     Text(
//                                       op['icon'],
//                                       style: const TextStyle(fontSize: 20),
//                                     ),
//                                     const SizedBox(width: 8),
//                                     Text(
//                                       op['name'],
//                                       style: TextStyle(
//                                         color: isSelected
//                                             ? Colors.white
//                                             : Colors.grey[800],
//                                         fontWeight: FontWeight.w600,
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             );
//                           },
//                         ),
//                       ),
//                       const SizedBox(height: 25),
//                     ],

//                     // Plans Grid
//                     if (_selectedOperator != null) ...[
//                       Text(
//                         'Choose Plan',
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                           color: Colors.grey[800],
//                         ),
//                       ),
//                       const SizedBox(height: 15),
//                       GridView.builder(
//                         shrinkWrap: true,
//                         physics: const NeverScrollableScrollPhysics(),
//                         gridDelegate:
//                             const SliverGridDelegateWithFixedCrossAxisCount(
//                               crossAxisCount: 2,
//                               childAspectRatio: 1.2,
//                               crossAxisSpacing: 15,
//                               mainAxisSpacing: 15,
//                             ),
//                         itemCount: plans.length,
//                         itemBuilder: (context, index) {
//                           final plan = plans[index];
//                           final isSelected = _selectedPlan == plan['name'];
//                           return GestureDetector(
//                             onTap: () => setState(() {
//                               _selectedPlan = plan['name'];
//                               if (plan['name'] != 'Custom') {
//                                 _amountController.text = plan['amount']
//                                     .toString();
//                               }
//                             }),
//                             child: Container(
//                               padding: const EdgeInsets.all(15),
//                               decoration: BoxDecoration(
//                                 gradient: isSelected
//                                     ? LinearGradient(
//                                         colors: [
//                                           Colors.green.shade500,
//                                           Colors.green.shade600,
//                                         ],
//                                       )
//                                     : LinearGradient(
//                                         colors: [
//                                           Colors.white,
//                                           Colors.grey[50]!,
//                                         ],
//                                       ),
//                                 borderRadius: BorderRadius.circular(20),
//                                 border: Border.all(
//                                   color: isSelected
//                                       ? Colors.green.shade400
//                                       : Colors.grey.shade200,
//                                   width: 2,
//                                 ),
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: isSelected
//                                         ? Colors.green.shade200
//                                         : Colors.black.withOpacity(0.05),
//                                     blurRadius: 15,
//                                     offset: const Offset(0, 5),
//                                   ),
//                                 ],
//                               ),
//                               child: Column(
//                                 mainAxisAlignment:
//                                     MainAxisAlignment.spaceBetween,
//                                 children: [
//                                   Text(
//                                     plan['name'],
//                                     style: TextStyle(
//                                       fontSize: 14,
//                                       fontWeight: FontWeight.bold,
//                                       color: isSelected
//                                           ? Colors.white
//                                           : Colors.grey[800],
//                                     ),
//                                     maxLines: 1,
//                                     overflow: TextOverflow.ellipsis,
//                                   ),
//                                   Text(
//                                     plan['validity'],
//                                     style: TextStyle(
//                                       fontSize: 12,
//                                       color: isSelected
//                                           ? Colors.white.withOpacity(0.9)
//                                           : Colors.grey[500],
//                                     ),
//                                   ),
//                                   Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       Text(
//                                         '₹${plan['amount']}',
//                                         style: TextStyle(
//                                           fontSize: 18,
//                                           fontWeight: FontWeight.bold,
//                                           color: isSelected
//                                               ? Colors.white
//                                               : Colors.green.shade600,
//                                         ),
//                                       ),
//                                       if (plan['cashback'] > 0)
//                                         Container(
//                                           padding: const EdgeInsets.symmetric(
//                                             horizontal: 6,
//                                             vertical: 3,
//                                           ),
//                                           decoration: BoxDecoration(
//                                             color: Colors.orange.shade500,
//                                             borderRadius: BorderRadius.circular(
//                                               10,
//                                             ),
//                                           ),
//                                           child: Text(
//                                             '+₹${plan['cashback'].toStringAsFixed(1)}',
//                                             style: TextStyle(
//                                               color: Colors.white,
//                                               fontSize: 11,
//                                               fontWeight: FontWeight.bold,
//                                             ),
//                                           ),
//                                         ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//                       const SizedBox(height: 20),

//                       // Custom Amount
//                       if (_selectedPlan == 'Custom') ...[
//                         TextField(
//                           controller: _amountController,
//                           keyboardType: TextInputType.number,
//                           decoration: InputDecoration(
//                             prefixText: '₹ ',
//                             prefixStyle: TextStyle(
//                               color: Colors.green.shade600,
//                               fontSize: 20,
//                               fontWeight: FontWeight.bold,
//                             ),
//                             hintText: 'Enter custom amount',
//                             border: OutlineInputBorder(
//                               borderRadius: BorderRadius.circular(15),
//                               borderSide: BorderSide(
//                                 color: Colors.grey.shade300,
//                               ),
//                             ),
//                             filled: true,
//                             fillColor: Colors.grey[50],
//                           ),
//                         ),
//                         const SizedBox(height: 25),
//                       ],
//                     ],

//                     // Pay Button
//                     if (_selectedPlan != null &&
//                         _phoneController.text.isNotEmpty)
//                       SizedBox(
//                         width: double.infinity,
//                         height: 60,
//                         child: ElevatedButton(
//                           onPressed: _isLoading ? null : _handleRecharge,
//                           style: ElevatedButton.styleFrom(
//                             backgroundColor: Colors.green.shade600,
//                             foregroundColor: Colors.white,
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(20),
//                             ),
//                             elevation: 10,
//                             shadowColor: Colors.green.shade300,
//                           ),
//                           child: _isLoading
//                               ? const SizedBox(
//                                   height: 24,
//                                   width: 24,
//                                   child: CircularProgressIndicator(
//                                     color: Colors.white,
//                                     strokeWidth: 2,
//                                   ),
//                                 )
//                               : Row(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     Text(
//                                       'Recharge Now',
//                                       style: TextStyle(
//                                         fontSize: 18,
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                     ),
//                                     const SizedBox(width: 10),
//                                     const Icon(Icons.arrow_forward),
//                                   ],
//                                 ),
//                         ),
//                       ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   void _detectNumber() {
//     setState(() {
//       // Simulate operator detection
//       if (_phoneController.text.startsWith('9')) {
//         _selectedOperator = 'jio';
//       } else if (_phoneController.text.startsWith('8')) {
//         _selectedOperator = 'airtel';
//       }
//     });
//   }

//   Future<void> _handleRecharge() async {
//     setState(() => _isLoading = true);

//     // Simulate API call
//     await Future.delayed(const Duration(seconds: 2));

//     if (mounted) {
//       // ScaffoldMessenger.of(context).showSnackBar(
//       //   SnackBar(
//       //     content: Text(
//       //       'Recharge successful! +₹${plans.firstWhere((p) => p['name'] == _selectedPlan)['cashback'].toStringAsFixed(1)} cashback',
//       //     ),
//       //     backgroundColor: Colors.green,
//       //   ),
//       // );
//       // Navigator.of(context).pop();
//       // In RechargeScreen _handleRecharge():
//       Navigator.push(
//         context,
//         MaterialPageRoute(
//           builder: (context) => ConfirmRechargeScreen(
//             phoneNumber: _phoneController.text,
//             operator: _selectedOperator!,
//             planName: _selectedPlan!,
//             amount: double.parse(_amountController.text),
//             cashback: 12.0, // From API response
//           ),
//         ),
//       );
//     }

//     setState(() => _isLoading = false);
//   }
// }
// Updated recharge_screen.dart - Real-time Operator Detection + Provider Plans
import 'package:dbt_samridhhi_society/features/dashboard/screens/recharge_result_screen.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'package:http/http.dart' as http;
import 'dart:convert';

class MobileRechargeScreen extends StatefulWidget {
  const MobileRechargeScreen({super.key});

  @override
  State<MobileRechargeScreen> createState() => _MobileRechargeScreenState();
}

class _MobileRechargeScreenState extends State<MobileRechargeScreen> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  String? _selectedOperator;
  String? _selectedPlan;
  String? _detectedOperator;
  bool _isLoading = false;
  bool _isDetecting = false;

  // Operator mapping
  final List<Map<String, dynamic>> operators = [
    {'id': 'jio', 'name': 'Jio', 'icon': '📱', 'color': Colors.red},
    {'id': 'airtel', 'name': 'Airtel', 'icon': '📶', 'color': Colors.blue},
    {'id': 'vi', 'name': 'Vi', 'icon': '📡', 'color': Colors.purple},
    {'id': 'bsnl', 'name': 'BSNL', 'icon': '📞', 'color': Colors.green},
  ];

  // Operator-specific plans (will be updated by API)
  List<Map<String, dynamic>> plans = [];

  Timer? _debounce;

  @override
  void initState() {
    super.initState();
    // Real-time detection on typing
    _phoneController.addListener(_onPhoneChanged);
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _phoneController.dispose();
    _amountController.dispose();
    super.dispose();
  }

  void _onPhoneChanged() {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    _debounce = Timer(const Duration(milliseconds: 800), () {
      if (_phoneController.text.length == 10) {
        _detectOperator();
      } else {
        setState(() {
          _detectedOperator = null;
          _selectedOperator = null;
          plans = [];
        });
      }
    });
  }

  // Real API call to detect operator
  Future<void> _detectOperator() async {
    if (_phoneController.text.length != 10) return;

    setState(() {
      _isDetecting = true;
      _detectedOperator = null;
    });

    try {
      // Replace with your backend API endpoint
      final response = await http
          .post(
            Uri.parse('https://your-api.com/api/detect-operator'),
            headers: {'Content-Type': 'application/json'},
            body: json.encode({'phone': '+91${_phoneController.text}'}),
          )
          .timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        setState(() {
          _detectedOperator = data['operator'] ?? 'unknown';
          _selectedOperator = data['operator'] ?? 'jio'; // Auto-select
          _fetchPlans(_selectedOperator!);
        });
      } else {
        // Fallback to prefix detection
        _fallbackDetection();
      }
    } catch (e) {
      // Fallback to prefix detection
      _fallbackDetection();
    } finally {
      if (mounted) {
        setState(() => _isDetecting = false);
      }
    }
  }

  void _fallbackDetection() {
    setState(() {
      if (_phoneController.text.startsWith('7') ||
          _phoneController.text.startsWith('8') ||
          _phoneController.text.startsWith('9')) {
        _detectedOperator = 'jio';
        _selectedOperator = 'jio';
      } else {
        _detectedOperator = 'bsnl';
        _selectedOperator = 'bsnl';
      }
      _fetchPlans(_selectedOperator!);
    });
  }

  // Fetch operator-specific plans from API
  Future<void> _fetchPlans(String operatorId) async {
    setState(() => _isLoading = true);

    try {
      // Mock API response - Replace with real API
      await Future.delayed(const Duration(milliseconds: 1000));

      final operatorPlans = {
        'jio': [
          {
            'name': '₹299 (2GB/Day)',
            'amount': 299,
            'validity': '28 Days',
            'cashback': 18.0,
          },
          {
            'name': '₹719 (2GB/Day)',
            'amount': 719,
            'validity': '84 Days',
            'cashback': 40.0,
          },
          {
            'name': '₹1029 (2GB/Day)',
            'amount': 1029,
            'validity': '84 Days',
            'cashback': 60.0,
          },
          {
            'name': '₹3599 (2.5GB/Day)',
            'amount': 3599,
            'validity': '365 Days',
            'cashback': 200.0,
          },
        ],
        'airtel': [
          {
            'name': '₹265 (2GB/Day)',
            'amount': 265,
            'validity': '28 Days',
            'cashback': 15.0,
          },
          {
            'name': '₹699 (2GB/Day)',
            'amount': 699,
            'validity': '84 Days',
            'cashback': 38.0,
          },
          {
            'name': '₹359 (1.5GB/Day)',
            'amount': 359,
            'validity': '28 Days',
            'cashback': 20.0,
          },
        ],
        'vi': [
          {
            'name': '₹299 (1.5GB/Day)',
            'amount': 299,
            'validity': '28 Days',
            'cashback': 16.0,
          },
          {
            'name': '₹719 (1.5GB/Day)',
            'amount': 719,
            'validity': '84 Days',
            'cashback': 42.0,
          },
          {
            'name': '₹366 (1GB/Day)',
            'amount': 366,
            'validity': '28 Days',
            'cashback': 22.0,
          },
        ],
        'bsnl': [
          {
            'name': '₹199 (2GB/Day)',
            'amount': 199,
            'validity': '18 Days',
            'cashback': 12.0,
          },
          {
            'name': '₹299 (2GB)',
            'amount': 299,
            'validity': '30 Days',
            'cashback': 18.0,
          },
          {
            'name': '₹797 (2GB)',
            'amount': 797,
            'validity': '90 Days',
            'cashback': 45.0,
          },
        ],
      };

      setState(() {
        plans = operatorPlans[operatorId] ?? [];
        plans.add({
          'name': 'Custom',
          'amount': 0,
          'validity': 'Custom',
          'cashback': 0,
        });
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      body: SafeArea(
        child: Column(
          children: [
            // App Bar (same as before)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.green.shade600, Colors.green.shade400],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.green.shade200,
                    blurRadius: 20,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Mobile Recharge',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Enter number to get plans',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.8),
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Phone Input with Auto Detection
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Colors.white, Colors.grey[50]!],
                        ),
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 15,
                                  vertical: 12,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.green.shade50,
                                  borderRadius: BorderRadius.circular(15),
                                ),
                                child: const Text(
                                  '+91',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 15),
                              Expanded(
                                child: TextField(
                                  controller: _phoneController,
                                  keyboardType: TextInputType.phone,
                                  style: const TextStyle(
                                    fontSize: 20,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  decoration: InputDecoration(
                                    hintText: 'Enter 10 digit mobile number',
                                    border: InputBorder.none,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 15),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              if (_detectedOperator != null) ...[
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Colors.green.shade100,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        _getOperatorName(_detectedOperator!),
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: Colors.green.shade700,
                                        ),
                                      ),
                                      IconButton(
                                        onPressed: () => setState(() {
                                          _detectedOperator = null;
                                          _selectedOperator = null;
                                          plans = [];
                                        }),
                                        icon: const Icon(Icons.close, size: 18),
                                        padding: EdgeInsets.zero,
                                        constraints: const BoxConstraints(),
                                      ),
                                    ],
                                  ),
                                ),
                              ] else if (_isDetecting)
                                const SizedBox(
                                  height: 20,
                                  width: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                ),
                              ElevatedButton.icon(
                                onPressed: _phoneController.text.length == 10
                                    ? _detectOperator
                                    : null,
                                icon: _isDetecting
                                    ? const SizedBox(
                                        height: 16,
                                        width: 16,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 2,
                                        ),
                                      )
                                    : const Icon(Icons.refresh),
                                label: const Text('Detect'),
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green.shade600,
                                  foregroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    // Operator Selection (if changed)
                    if (_detectedOperator != null &&
                        _selectedOperator != null) ...[
                      Text(
                        'Select Operator',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[800],
                        ),
                      ),
                      const SizedBox(height: 15),
                      SizedBox(
                        height: 65,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: operators.length,
                          itemBuilder: (context, index) {
                            final op = operators[index];
                            final isSelected = _selectedOperator == op['id'];
                            final isDetected = _detectedOperator == op['id'];
                            return GestureDetector(
                              onTap: () {
                                setState(() {
                                  _selectedOperator = op['id'];
                                  _fetchPlans(op['id']);
                                });
                              },
                              child: Container(
                                margin: const EdgeInsets.only(right: 12),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                  vertical: 15,
                                ),
                                decoration: BoxDecoration(
                                  color: isSelected
                                      ? op['color']
                                      : (isDetected
                                            ? Colors.green.shade50
                                            : Colors.white),
                                  borderRadius: BorderRadius.circular(25),
                                  border: Border.all(
                                    color: isSelected
                                        ? Colors.transparent
                                        : (isDetected
                                              ? Colors.green.shade300
                                              : Colors.grey.shade300),
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color:
                                          (isSelected
                                                  ? op['color']
                                                  : Colors.grey)[200]!
                                              .withOpacity(0.3),
                                      blurRadius: 10,
                                    ),
                                  ],
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Text(
                                      op['icon'],
                                      style: const TextStyle(fontSize: 20),
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      op['name'],
                                      style: TextStyle(
                                        color: isSelected
                                            ? Colors.white
                                            : Colors.grey[800],
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    if (isDetected)
                                      Container(
                                        margin: const EdgeInsets.only(left: 5),
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 4,
                                          vertical: 2,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.green.shade600,
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),
                                        child: const Text(
                                          'AUTO',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(height: 25),
                    ],

                    // Plans Grid
                    if (_selectedOperator != null && !_isLoading) ...[
                      Text(
                        '${_getOperatorName(_selectedOperator!)} Offers',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[800],
                        ),
                      ),
                      const SizedBox(height: 15),
                      GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 2,
                              childAspectRatio: 1.2,
                              crossAxisSpacing: 15,
                              mainAxisSpacing: 15,
                            ),
                        itemCount: plans.length,
                        itemBuilder: (context, index) {
                          final plan = plans[index];
                          final isSelected = _selectedPlan == plan['name'];
                          return GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedPlan = plan['name'];
                                if (plan['name'] != 'Custom') {
                                  _amountController.text = plan['amount']
                                      .toString();
                                }
                              });
                            },
                            child: Container(
                              padding: const EdgeInsets.all(15),
                              decoration: BoxDecoration(
                                gradient: isSelected
                                    ? LinearGradient(
                                        colors: [
                                          Colors.green.shade500,
                                          Colors.green.shade600,
                                        ],
                                      )
                                    : LinearGradient(
                                        colors: [
                                          Colors.white,
                                          Colors.grey[50]!,
                                        ],
                                      ),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: isSelected
                                      ? Colors.green.shade400
                                      : Colors.grey.shade200,
                                  width: 2,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: isSelected
                                        ? Colors.green.shade200
                                        : Colors.black.withOpacity(0.05),
                                    blurRadius: 15,
                                    offset: const Offset(0, 5),
                                  ),
                                ],
                              ),
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    plan['name'],
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.bold,
                                      color: isSelected
                                          ? Colors.white
                                          : Colors.grey[800],
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  Text(
                                    plan['validity'],
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: isSelected
                                          ? Colors.white.withOpacity(0.9)
                                          : Colors.grey[500],
                                    ),
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        '₹${plan['amount']}',
                                        style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                          color: isSelected
                                              ? Colors.white
                                              : Colors.green.shade600,
                                        ),
                                      ),
                                      if (plan['cashback'] > 0)
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 6,
                                            vertical: 3,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.orange.shade500,
                                            borderRadius: BorderRadius.circular(
                                              10,
                                            ),
                                          ),
                                          child: Text(
                                            '+₹${plan['cashback'].toStringAsFixed(1)}',
                                            style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 11,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],

                    if (_isLoading) ...[
                      const SizedBox(height: 50),
                      Center(
                        child: Column(
                          children: [
                            const CircularProgressIndicator(),
                            const SizedBox(height: 16),
                            Text(
                              'Loading ${_getOperatorName(_selectedOperator ?? 'Jio')} plans...',
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                          ],
                        ),
                      ),
                    ],

                    // Pay Button (same as before)
                    if (_selectedPlan != null &&
                        _phoneController.text.length == 10 &&
                        !_isLoading)
                      const SizedBox(height: 25),
                    SizedBox(
                      width: double.infinity,
                      height: 60,
                      child: ElevatedButton(
                        onPressed: _handleRecharge,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green.shade600,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          elevation: 10,
                        ),
                        child: const Text(
                          'Recharge Now',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getOperatorName(String operatorId) {
    return operators.firstWhere((op) => op['id'] == operatorId)['name'] ??
        'Unknown';
  }

  Future<void> _handleRecharge() async {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RechargeResultScreen(
          phoneNumber: '+91${_phoneController.text}',
          operator: _selectedOperator!,
          planName: _selectedPlan!,
          amount: double.parse(_amountController.text),
          cashback: plans.firstWhere(
            (p) => p['name'] == _selectedPlan,
          )['cashback'],
          isSuccess: true,
        ),
      ),
    );
  }
}
