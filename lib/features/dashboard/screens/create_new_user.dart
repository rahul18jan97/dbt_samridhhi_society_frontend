import 'package:dbt_samridhhi_society/core/api/api_service.dart';
import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
import 'package:dbt_samridhhi_society/features/dashboard/dashboard_screen.dart';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class CreateUserScreen extends StatefulWidget {
  const CreateUserScreen({super.key});

  @override
  State<CreateUserScreen> createState() => _CreateUserScreenState();
}

class _CreateUserScreenState extends State<CreateUserScreen> {
  final _formKey = GlobalKey<FormState>();
  // final dio = Dio(BaseOptions(baseUrl: "http://your-api-url"));

  final controllers = {
    "full_name": TextEditingController(),
    "mobile_number": TextEditingController(),
    "password": TextEditingController(text: "dbt12345"),
    "email": TextEditingController(),
    "area": TextEditingController(),
    "address": TextEditingController(),
    "pin_code": TextEditingController(),
    "city": TextEditingController(),
    "state": TextEditingController(),
    "lat": TextEditingController(),
    "long": TextEditingController(),
    "supervisor_name": TextEditingController(),

    "supervisor_mobile": TextEditingController(
      text: UserSession.user['mobile_number']?.toString() ?? '',
    ),
    "father_name": TextEditingController(),
  };

  bool loading = false;

  InputDecoration deco(String label) => InputDecoration(
    labelText: label,
    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
  );
  Future<void> createUser() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => loading = true);

    try {
      final data = await ApiService.createUser(
        fullName: controllers["full_name"]!.text.trim(),
        mobileNumber: controllers["mobile_number"]!.text.trim(),
        password: controllers["password"]!.text.trim(),
        role: "MEMBER",
        type: "CUSTOMER",
        email: controllers["email"]!.text.trim(),
        area: controllers["area"]!.text.trim(),
        address: controllers["address"]!.text.trim(),
        pinCode: controllers["pin_code"]!.text.trim(),
        city: controllers["city"]!.text.trim(),
        state: controllers["state"]!.text.trim(),
        lat: controllers["lat"]!.text.trim(),
        long: controllers["long"]!.text.trim(),
        supervisorName: controllers["supervisor_name"]!.text.trim(),
        supervisorMobile: controllers["supervisor_mobile"]!.text.trim(),
        fatherName: controllers["father_name"]!.text.trim(),
      );

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(data['message']),
          backgroundColor: data['status'] ? Colors.green : Colors.red,
        ),
      );

      if (data['status']) {
        _formKey.currentState!.reset();
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const DashboardScreen()),
        );
      } else {}
    } catch (e) {
      print(e.toString());
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Server error ${e.toString()}"),
          backgroundColor: Colors.red,
        ),
      );
    }

    setState(() => loading = false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Create New Member नया सदस्य बनाएं")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: controllers["full_name"],
                decoration: deco("Member Name (पूरा नाम)"),
                validator: (v) => v!.isEmpty ? "Required" : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: controllers["mobile_number"],
                keyboardType: TextInputType.phone,
                maxLength: 10,
                decoration: deco("Mobile Number"),
                validator: (v) {
                  if (v!.isEmpty) return "Required";
                  if (v.length != 10)
                    return "Enter 10 digit mobile (सदस्य का 10 अंकों का मोबाइल नंबर दर्ज करें)";
                  return null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: controllers["password"],
                decoration: deco("Password"),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: controllers["father_name"],
                decoration: deco("Father's Name (सदस्य का पिता का नाम)"),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: controllers["supervisor_name"],
                decoration: deco("Supervisor Name (पर्यवेक्षक का नाम)"),
              ),
              // const SizedBox(height: 12),
              // TextFormField(
              //   controller: controllers["supervisor_mobile"],
              //   decoration: deco("Supervisor Mobile"),
              // ),
              const SizedBox(height: 12),
              TextFormField(
                controller: controllers["email"],
                decoration: deco("Email (ईमेल)"),
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: controllers["address"],
                decoration: deco("Address (पता)"),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: loading ? null : createUser,
                child: loading
                    ? const CircularProgressIndicator()
                    : const Text("Create Member (सदस्य बनाएं)"),
              ),

              Row(
                children: [
                  Expanded(
                    child: Text(
                      'On creating new member 200 coins are deducted from your account and you will get 50 coin cashback for onboarding new member to aur dbt society team, and 25 coin you will get when month end bill generate.\nनया सदस्य बनाने पर आपके खाते से 200 सिक्के काट लिए जाएंगे और आपको ऑवर डीबीटी सोसाइटी टीम में नए सदस्य को शामिल करने के लिए 50 सिक्कों का कैशबैक मिलेगा।',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
