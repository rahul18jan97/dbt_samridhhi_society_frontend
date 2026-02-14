// import 'package:dbt_samridhhi_society/core/api/api_service.dart';
// import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/dashboard_screen.dart';
// import 'package:flutter/material.dart';

// class CreateProductScreen extends StatefulWidget {
//   const CreateProductScreen({super.key});

//   @override
//   State<CreateProductScreen> createState() => _CreateProductScreenState();
// }

// class _CreateProductScreenState extends State<CreateProductScreen> {
//   final _formKey = GlobalKey<FormState>();

//   final nameController = TextEditingController();
//   final typeController = TextEditingController();
//   final priceController = TextEditingController();
//   final mrpController = TextEditingController();
//   final gstPercentController = TextEditingController();
//   final discountController = TextEditingController();
//   final quantityController = TextEditingController();
//   final text1Controller = TextEditingController();
//   final text2Controller = TextEditingController();
//   final text3Controller = TextEditingController();
//   final text4Controller = TextEditingController();
//   final productbrandController = TextEditingController();
//   final productsubbrandController = TextEditingController();
//   final productareaController = TextEditingController();
//   final productgstController = TextEditingController();
//   final productimageController = TextEditingController();
//   final productimage2Controller = TextEditingController();
//   final productimage3Controller = TextEditingController();

//   bool isLoading = false;

//   Future<void> submit() async {
//     if (!_formKey.currentState!.validate()) return;

//     setState(() => isLoading = true);

//     final response = await ApiService.createProduct({
//       "product_name": nameController.text,
//       "product_type": typeController.text,
//       "product_quantity": quantityController.text,
//       "product_price": priceController.text,
//       "product_mrp": mrpController.text,
//       "product_gst_percent": gstPercentController.text,
//       "product_discount": discountController.text,
//       "mobile_number": UserSession.user['mobile_number'],
//       "text_1": text1Controller.text,
//       "text_2": text2Controller.text,
//       "text_3": text3Controller.text,
//       "text_4": text4Controller.text,
//       "product_brand": productbrandController.text,
//       "product_sub_brand": productsubbrandController.text,
//       "product_area": productareaController.text,
//       "product_gst": productgstController.text,
//       "product_image": productimageController.text,
//       "product_image2": productimage2Controller.text,
//       "product_image3": productimage3Controller.text,
//     });

//     setState(() => isLoading = false);
//     print(response.toString());

//     ScaffoldMessenger.of(
//       context,
//     ).showSnackBar(SnackBar(content: Text(response["message"])));
//     Navigator.pushReplacement(
//       context,
//       MaterialPageRoute(builder: (_) => const DashboardScreen()),
//     );
//   }

//   Widget buildField(
//     String label,
//     TextEditingController controller, {
//     bool number = false,
//   }) {
//     return TextFormField(
//       controller: controller,
//       keyboardType: number ? TextInputType.number : TextInputType.text,
//       validator: (value) =>
//           value == null || value.isEmpty ? "$label required" : null,
//       decoration: InputDecoration(
//         labelText: label,
//         border: OutlineInputBorder(),
//       ),
//     );
//   }

//   Widget buildField2(
//     String label,
//     TextEditingController controller, {
//     bool number = false,
//   }) {
//     return TextFormField(
//       controller: controller,
//       keyboardType: number ? TextInputType.number : TextInputType.text,

//       decoration: InputDecoration(
//         labelText: label,
//         border: OutlineInputBorder(),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Create Product")),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Form(
//           key: _formKey,
//           child: ListView(
//             children: [
//               buildField("Product Name*", nameController, number: false),
//               buildField("Product Type*", typeController, number: false),
//               buildField(
//                 "Quantity(for 1Litre, 1KG, 1Meter etc.)",
//                 quantityController,
//                 number: true,
//               ),
//               buildField("Price*", priceController, number: true),
//               buildField("MRP*", mrpController, number: true),
//               buildField("GST %*", gstPercentController, number: true),
//               buildField("Discount*", discountController, number: true),
//               Text('Not the mandatory - Skip if not required'),

//               Row(
//                 children: [
//                   Expanded(
//                     child: buildField2("product_brand", productbrandController),
//                   ),
//                   Expanded(
//                     child: buildField2(
//                       "product_sub_brand",
//                       productsubbrandController,
//                     ),
//                   ),
//                 ],
//               ),

//               Row(
//                 children: [
//                   Expanded(
//                     child: buildField2("product_area", productareaController),
//                   ),
//                   Expanded(
//                     child: buildField2("product_gst", productgstController),
//                   ),
//                 ],
//               ),

//               Row(
//                 children: [
//                   Expanded(child: buildField2("Text 1", text1Controller)),
//                   Expanded(child: buildField2("Text 2", text2Controller)),
//                 ],
//               ),
//               Row(
//                 children: [
//                   Expanded(child: buildField2("Text 3", text3Controller)),
//                   Expanded(child: buildField2("Text 4", text4Controller)),
//                 ],
//               ),

//               Row(
//                 children: [
//                   Expanded(
//                     child: buildField2("product_image", productimageController),
//                   ),
//                   Expanded(
//                     child: buildField2(
//                       "product_image2",
//                       productimage2Controller,
//                     ),
//                   ),
//                   Expanded(
//                     child: buildField2(
//                       "product_image3",
//                       productimage3Controller,
//                     ),
//                   ),
//                 ],
//               ),

//               const SizedBox(height: 20),

//               ElevatedButton(
//                 onPressed: isLoading ? null : submit,
//                 child: isLoading
//                     ? const CircularProgressIndicator(color: Colors.white)
//                     : const Text("Create Product"),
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
import 'package:dbt_samridhhi_society/features/dashboard/dashboard_screen.dart';
import 'package:flutter/material.dart';

class CreateProductScreen extends StatefulWidget {
  const CreateProductScreen({super.key});

  @override
  State<CreateProductScreen> createState() => _CreateProductScreenState();
}

class _CreateProductScreenState extends State<CreateProductScreen> {
  final _formKey = GlobalKey<FormState>();

  /// Controllers
  final nameController = TextEditingController();
  final typeController = TextEditingController();
  final priceController = TextEditingController();
  final mrpController = TextEditingController();
  final gstPercentController = TextEditingController();
  final discountController = TextEditingController();
  final quantityController = TextEditingController();
  final text1Controller = TextEditingController();
  final text2Controller = TextEditingController();
  final text3Controller = TextEditingController();
  final text4Controller = TextEditingController();
  final productbrandController = TextEditingController();
  final productsubbrandController = TextEditingController();
  final productareaController = TextEditingController();
  final productgstController = TextEditingController();
  final productimageController = TextEditingController();
  final productimage2Controller = TextEditingController();
  final productimage3Controller = TextEditingController();

  bool isLoading = false;

  /// DATA
  List<Map<String, dynamic>> products = [];
  List<String> productTypes = [];
  Map<String, dynamic>? selectedProduct;
  int typeAutoCompleteKey = 0;

  @override
  void initState() {
    super.initState();
    loadProducts();
  }

  /// 🔹 LOAD PRODUCTS
  Future<void> loadProducts() async {
    final res = await ApiService.getProductsForUpdate(
      supervisorMobile: UserSession.user['mobile_number'],
    );

    products = List<Map<String, dynamic>>.from(res['data']);

    productTypes = products
        .map((e) => e['product_type'].toString())
        .toSet()
        .toList();

    setState(() {});
  }

  /// 🔹 PREFILL FORM
  void fillForm(Map<String, dynamic> p) {
    nameController.text = p['product_name'] ?? '';
    typeController.text = p['product_type'] ?? '';
    quantityController.text = p['product_quantity'] ?? '';
    priceController.text = p['product_price'] ?? '';
    mrpController.text = p['product_mrp'] ?? '';
    gstPercentController.text = p['product_gst_percent'] ?? '';
    discountController.text = p['product_discount'] ?? '';
    productbrandController.text = p['product_brand'] ?? '';
    productsubbrandController.text = p['product_sub_brand'] ?? '';
    productareaController.text = p['product_area'] ?? '';
    productgstController.text = p['product_gst'] ?? '';
    text1Controller.text = p['text_1'] ?? '';
    text2Controller.text = p['text_2'] ?? '';
    text3Controller.text = p['text_3'] ?? '';
    text4Controller.text = p['text_4'] ?? '';
    productimageController.text = p['product_image'] ?? '';
    productimage2Controller.text = p['product_image2'] ?? '';
    productimage3Controller.text = p['product_image3'] ?? '';

    /// 🔥 FORCE Product Type dropdown rebuild
    setState(() {});
  }

  /// 🔹 SUBMIT (UNCHANGED)
  Future<void> submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => isLoading = true);

    final response = await ApiService.createProduct({
      "product_name": "${nameController.text} ($selectedUnit)",
      "product_type": typeController.text,
      "product_quantity": quantityController.text,
      "product_price": priceController.text,
      "product_mrp": mrpController.text,
      "product_gst_percent": gstPercentController.text,
      "product_discount": discountController.text,
      "mobile_number": UserSession.user['mobile_number'],
      "text_1": text1Controller.text,
      "text_2": text2Controller.text,
      "text_3": text3Controller.text,
      "text_4": text4Controller.text,
      "product_brand": productbrandController.text,
      "product_sub_brand": productsubbrandController.text,
      "product_area": productareaController.text,
      "product_gst": productgstController.text,
      "product_image": productimageController.text,
      "product_image2": productimage2Controller.text,
      "product_image3": productimage3Controller.text,
    });

    setState(() => isLoading = false);

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(response['message'])));
    // print(response['message'].toString());
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const DashboardScreen()),
    );
  }

  /// 🔹 TEXT FIELD
  Widget field(String label, TextEditingController c, {bool req = true}) {
    return TextFormField(
      controller: c,
      validator: req ? (v) => v!.isEmpty ? "$label required" : null : null,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(),
      ),
    );
  }

  /// 🔹 AUTOCOMPLETE
  Widget autoComplete({
    required String label,
    required TextEditingController controller,
    required List<String> options,
    required Function(String) onSelected,
  }) {
    return Autocomplete<String>(
      optionsBuilder: (textEditingValue) {
        return options.where(
          (e) => e.toLowerCase().contains(textEditingValue.text.toLowerCase()),
        );
      },
      onSelected: (value) {
        controller.text = value;
        onSelected(value);
      },
      fieldViewBuilder: (context, textController, focusNode, onFieldSubmitted) {
        // Sync external controller → internal controller
        if (textController.text != controller.text) {
          textController.text = controller.text;
          textController.selection = TextSelection.fromPosition(
            TextPosition(offset: textController.text.length),
          );
        }

        textController.addListener(() {
          controller.text = textController.text;
        });

        return TextFormField(
          controller: textController,
          focusNode: focusNode,
          decoration: InputDecoration(
            labelText: label,
            border: OutlineInputBorder(),
          ),
          validator: (v) => (label.contains('*') && (v == null || v.isEmpty))
              ? "$label required"
              : null,
        );
      },
    );
  }

  final List<String> siUnits = [
    "KG",
    "Gram",
    "Liter",
    "Milliliter",
    "Meter",
    "Centimeter",
    "Piece",
    "Dozen",
    "Packet",
  ];
  String selectedUnit = "KG";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Create/Update Product (उत्पाद बनाएं/अपडेट करें)"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              /// 🔹 PRODUCT NAME
              autoComplete(
                label: "Product Name (प्रोडक्ट का नाम)*",
                controller: nameController,
                options: products
                    .map((e) => e['product_name'].toString())
                    .toList(),
                onSelected: (value) {
                  selectedProduct = products.firstWhere(
                    (p) => p['product_name'] == value,
                  );
                  fillForm(selectedProduct!);
                },
              ),

              // autoComplete(
              //   label: "Product Name*",
              //   controller: nameController,
              //   options: productNames,
              //   onSelected: onProductSelected,
              // ),
              const SizedBox(height: 12),

              /// 🔹 PRODUCT TYPE
              autoComplete(
                label: "Product Category (उत्पाद श्रेणी)*",
                controller: typeController,
                options: productTypes,
                onSelected: (_) {},
              ),

              const SizedBox(height: 12),
              Row(
                children: [
                  // Quantity Field
                  Expanded(
                    flex: 2,
                    child: field(
                      "Quantity मात्रा (मात्रा 1 का गुणज)*",
                      quantityController,
                    ),
                  ),

                  const SizedBox(width: 12),

                  // SI Unit Dropdown
                  Expanded(
                    flex: 1,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade400),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: selectedUnit,
                          isExpanded: true,
                          items: siUnits.map((unit) {
                            return DropdownMenuItem(
                              value: unit,
                              child: Text(unit),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              selectedUnit = value!;
                            });
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),
              field("Selling Price (विक्रय मूल्य)*", priceController),
              const SizedBox(height: 12),
              field("MRP (एमआरपी)*", mrpController),
              const SizedBox(height: 12),
              field(
                "Discount as coins (कॉइन के रूप में छूट)*",
                discountController,
              ),
              const SizedBox(height: 12),
              field("GST % (जीएसटी %)*", gstPercentController),
              const SizedBox(height: 12),

              Text(
                'Not the mandatory - Skip if not required \nअनिवार्य नहीं - यदि आवश्यक न हो तो इसे छोड़ दें',
              ),

              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: field(
                      "Product Brand (उत्पाद का ब्रांड)",
                      productbrandController,
                      req: false,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: field(
                      "Product Sub Brand (उत्पाद उप ब्रांड)",
                      productsubbrandController,
                      req: false,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: field(
                      "Product Area (उत्पाद क्षेत्र)",
                      productareaController,
                      req: false,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: field(
                      "Product Image URL (उत्पाद छवि यूआरएल)",
                      productimageController,
                      req: false,
                    ),
                  ),
                  const SizedBox(width: 10),
                  // Expanded(
                  //   child: field(
                  //     "product_gst",
                  //     productgstController,
                  //     req: false,
                  //   ),
                  // ),
                ],
              ),

              const SizedBox(height: 12),

              // Row(
              //   children: [
              //     Expanded(child: field("Text 1", text1Controller, req: false)),

              //     const SizedBox(width: 10),
              //     Expanded(child: field("Text 2", text2Controller, req: false)),
              //   ],
              // ),
              // const SizedBox(height: 12),
              // Row(
              //   children: [
              //     Expanded(child: field("Text 3", text3Controller, req: false)),
              //     const SizedBox(width: 10),
              //     Expanded(child: field("Text 4", text4Controller, req: false)),
              //   ],
              // ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: field(
                      "Product Image2",
                      productimage2Controller,
                      req: false,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: field(
                      "Product Image3",
                      productimage3Controller,
                      req: false,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              ElevatedButton(
                onPressed: isLoading ? null : submit,
                child: isLoading
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Create/Update Product (उत्पाद सहेजें)"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
