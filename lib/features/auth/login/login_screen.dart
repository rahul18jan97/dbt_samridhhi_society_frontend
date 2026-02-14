import 'dart:convert';

import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
import 'package:dbt_samridhhi_society/features/auth/signup/signup_screen.dart';
import 'package:dbt_samridhhi_society/features/auth/widgets/glass_container.dart';
import 'package:dbt_samridhhi_society/features/dashboard/dashboard_screen.dart';
import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/widgets/responsive_wrapper.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/utils/session_manager.dart';
import '../../../../core/api/api_service.dart';
import '../../../../core/utils/device_info.dart';
import '../../home/home_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  final mobileCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  bool loading = false;

  void login() async {
    if (!formKey.currentState!.validate()) return;

    setState(() => loading = true);

    final device = await DeviceInfoUtil.getDeviceInfo();
    final res = await ApiService.login(mobileCtrl.text, passCtrl.text, device);

    setState(() => loading = false);

    if (res["success"] == true) {
      if (res["success"] == true) {
        await SessionManager.saveUserSession(res);

        if (!mounted) return;

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const DashboardScreen()),
        );
        SessionManager.isLoggedIn().then((loggedIn) {
          // print("Is Logged In: $loggedIn");
        });
        // print(res);
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString("user_data", jsonEncode(res));
        await UserSession.loadUser();
        // print("Full Name: ${UserSession.user["full_name"]}");
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(res["message"])));
      }
    }

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(res["message"])));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Center(
          child: GlassContainer(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: formKey,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    InkWell(
                      onTap: () => Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const DashboardScreen(),
                        ),
                        (_) => false,
                      ),
                      borderRadius: BorderRadius.circular(30),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 172, 185, 173),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.arrow_back),
                      ),
                    ),
                    const SizedBox(height: 36),
                    Image.asset("lottie/dbtsociety.jpeg", height: 250),
                    const SizedBox(height: 36),
                    // Lottie.asset("assets/lottie/login.json", height: 140),
                    Text("Please enter the login details"),
                    const SizedBox(height: 20),
                    TextFormField(
                      controller: mobileCtrl,
                      validator: Validators.mobile,
                      decoration: const InputDecoration(labelText: "Mobile"),
                    ),
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: passCtrl,
                      validator: Validators.password,
                      obscureText: true,
                      decoration: const InputDecoration(labelText: "Password"),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton(
                      onPressed: loading ? null : login,
                      child: loading
                          ? const CircularProgressIndicator()
                          : const Text("LOGIN"),
                    ),
                    // TextButton(
                    //   onPressed: () {
                    //     Navigator.pushReplacement(
                    //       context,
                    //       MaterialPageRoute(
                    //         builder: (_) => const SignupScreen(),
                    //       ),
                    //     );
                    //   },
                    //   child: Text('Go to Signup'),
                    // ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
