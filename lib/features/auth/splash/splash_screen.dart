import 'package:dbt_samridhhi_society/features/dashboard/dashboard_screen.dart';
import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import '../../../core/utils/session_manager.dart';
import '../login/login_screen.dart';
import '../../home/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _checkLogin();
  }

  void _checkLogin() async {
    final loggedIn = await SessionManager.isLoggedIn();

    await Future.delayed(const Duration(seconds: 2));

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => DashboardScreen()),
    );
  }

  // @override
  // Widget build(BuildContext context) {
  //   return Scaffold(
  //     backgroundColor: Colors.black,
  //     body: Center(
  //       child: ZoomIn(
  //         child: const Text(
  //           "Secure Auth",
  //           style: TextStyle(
  //             fontSize: 28,
  //             fontWeight: FontWeight.bold,
  //             color: Colors.white,
  //           ),
  //         ),
  //       ),
  //     ),
  //   );
  // }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          /// 🔹 CENTER CONTENT
          Center(
            child: ZoomIn(
              duration: const Duration(milliseconds: 1200),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // const SizedBox(height: 20),
                  Text(
                    "DBT Samridhhi Society",
                    style: TextStyle(fontSize: 24, color: Colors.amberAccent),
                  ),
                  const SizedBox(height: 20),

                  /// 🔹 LOGO IMAGE
                  Image.network(
                    "https://ik.imagekit.io/dwpsklqy2/dbtsociety.jpeg",
                    fit: BoxFit.contain, // 👈 Important
                    alignment: Alignment.center, // 👈 Center image
                    height: 200,
                  ),

                  const SizedBox(height: 20),

                  /// 🔹 APP NAME
                  const Text(
                    "Secure Auth",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),

          /// 🔹 BOTTOM RIGHT TEXT
          Positioned(
            bottom: 20,
            right: 20,
            child: FadeInUp(
              duration: const Duration(milliseconds: 1500),
              child: const Text(
                "Powered by VedByte India",
                style: TextStyle(color: Colors.white70, fontSize: 14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
