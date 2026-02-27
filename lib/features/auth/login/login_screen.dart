import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:dbt_samridhhi_society/core/services/notification_api.dart';
import 'package:dbt_samridhhi_society/core/services/push_notification_service.dart';
import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
import 'package:dbt_samridhhi_society/features/dashboard/dashboard_screen.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/utils/session_manager.dart';
import '../../../../core/api/api_service.dart';
import '../../../../core/utils/device_info.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _mobileCtrl = TextEditingController();
  final _passCtrl = TextEditingController();

  bool _loading = false;
  bool _obscurePassword = true;

  // MPIN controllers
  final List<TextEditingController> _mpinCtrls = List.generate(
    4,
    (_) => TextEditingController(),
  );
  final List<TextEditingController> _confirmMpinCtrls = List.generate(
    4,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _mpinFocus = List.generate(4, (_) => FocusNode());
  final List<FocusNode> _confirmMpinFocus = List.generate(
    4,
    (_) => FocusNode(),
  );

  late AnimationController _animCtrl;
  late Animation<double> _fadeIn;

  Map user = {};

  @override
  void initState() {
    super.initState();
    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeIn = CurvedAnimation(parent: _animCtrl, curve: Curves.easeOut);
    _animCtrl.forward();
  }

  @override
  void dispose() {
    _mobileCtrl.dispose();
    _passCtrl.dispose();
    for (final c in [..._mpinCtrls, ..._confirmMpinCtrls]) {
      c.dispose();
    }
    for (final f in [..._mpinFocus, ..._confirmMpinFocus]) {
      f.dispose();
    }
    _animCtrl.dispose();
    super.dispose();
  }

  String _getMpin() => _mpinCtrls.map((c) => c.text).join();
  String _getConfirmMpin() => _confirmMpinCtrls.map((c) => c.text).join();

  void _clearMpinFields() {
    for (final c in [..._mpinCtrls, ..._confirmMpinCtrls]) {
      c.clear();
    }
  }

  void _showSnack(String msg, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        backgroundColor: isError ? Colors.red.shade600 : null,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }

  // ================= LOGIN =================
  Future<void> login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    final device = await DeviceInfoUtil.getDeviceInfo();
    final res = await ApiService.login(
      _mobileCtrl.text,
      _passCtrl.text,
      _getMpin(),
      device,
    );

    setState(() => _loading = false);

    if (res["success"] == true) {
      await SessionManager.saveUserSession(res);
      await Future.delayed(const Duration(milliseconds: 500));
      await UserSession.loadUser();

      if (!mounted) return;

      _showSnack(res["message"]);

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString("user_data", jsonEncode(res));
      UserSession.user["mobile_number"] = _mobileCtrl.text;
      await fetchAndStoreUserDetails();
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const DashboardScreen()),
      );

      Future.microtask(() async {
        try {
          final token = await PushNotificationService.getToken();
          if (token != null) {
            final mobile = res["mobile_number"]?.toString();
            if (mobile != null && mobile.isNotEmpty) {
              await NotificationApi.savePushToken(mobile, token);
            }
          }
        } catch (_) {}
      });
    } else {
      _showSnack(res["message"], isError: true);
    }
  }

  Future<void> fetchAndStoreUserDetails() async {
    try {
      final mobile = UserSession.user['mobile_number'];
      print("Fetching details for mobile: $mobile");
      final res = await ApiService.getUserDetails(mobile);
      if (res['success'] == true) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString("user_master_data", jsonEncode(res));
        await UserSession.loadUserDetails();
        setState(() {
          user = UserSession.userdetails ?? {};
        });
      }
    } catch (e) {
      debugPrint("User details fetch error: $e");
    }
  }

  // ================= MPIN DIALOG =================
  void _showMpinDialog() {
    _clearMpinFields();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setStateSheet) {
            return Container(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(ctx).viewInsets.bottom,
              ),
              decoration: BoxDecoration(
                color: Theme.of(ctx).scaffoldBackgroundColor,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(28),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 16, 24, 32),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Drag handle
                    Container(
                      width: 40,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 20),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),

                    Text(
                      "Enter M-PIN",
                      style: Theme.of(ctx).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Set a 4-digit security PIN",
                      style: Theme.of(ctx).textTheme.bodyMedium?.copyWith(
                        color: Colors.grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 24),

                    _buildPinRow(
                      _mpinCtrls,
                      _mpinFocus,
                      _confirmMpinFocus[0],
                      setStateSheet,
                    ),

                    const SizedBox(height: 24),

                    Text(
                      "Confirm M-PIN",
                      style: Theme.of(ctx).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 12),

                    _buildPinRow(
                      _confirmMpinCtrls,
                      _confirmMpinFocus,
                      null,
                      setStateSheet,
                    ),

                    const SizedBox(height: 32),

                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: FilledButton(
                        onPressed: () {
                          final mpin = _getMpin();
                          final confirmMpin = _getConfirmMpin();

                          if (mpin.length != 4 || confirmMpin.length != 4) {
                            _showSnack("M-PIN must be 4 digits", isError: true);
                            return;
                          }
                          if (mpin != confirmMpin) {
                            _showSnack("M-PIN does not match", isError: true);
                            return;
                          }

                          Navigator.pop(ctx);
                          login();
                        },
                        style: FilledButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text(
                          "Confirm & Login",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 26),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildPinRow(
    List<TextEditingController> controllers,
    List<FocusNode> focusNodes,
    FocusNode? nextRowFocus,
    StateSetter setStateSheet,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(4, (i) {
        return Container(
          width: 56,
          height: 56,
          margin: const EdgeInsets.symmetric(horizontal: 6),
          child: TextField(
            controller: controllers[i],
            focusNode: focusNodes[i],
            keyboardType: TextInputType.number,
            textAlign: TextAlign.center,
            maxLength: 1,
            obscureText: true,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(
              counterText: "",
              filled: true,
              fillColor: Colors.grey.shade100,
              contentPadding: EdgeInsets.zero,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                  color: Theme.of(context).colorScheme.primary,
                  width: 2,
                ),
              ),
            ),
            onChanged: (value) {
              if (value.isNotEmpty) {
                if (i < 3) {
                  focusNodes[i + 1].requestFocus();
                } else {
                  nextRowFocus?.requestFocus();
                  focusNodes[i].unfocus();
                }
              } else if (i > 0) {
                focusNodes[i - 1].requestFocus();
              }
            },
          ),
        );
      }),
    );
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      // appBar: AppBar(
      //   title: const Text("Login"),
      //   elevation: 0,
      //   backgroundColor: Colors.transparent,
      //   foregroundColor: theme.colorScheme.onSurface,
      // ),
      body: SafeArea(
        child: FadeTransition(
          opacity: _fadeIn,
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 32),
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
                  // Logo
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Image.network(
                        "https://ik.imagekit.io/dwpsklqy2/dbtsociety.jpeg",
                        height: 140,
                        width: 140,
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Title
                  Text(
                    "Welcome Back",
                    textAlign: TextAlign.center,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "Sign in to continue",
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: Colors.grey.shade500,
                    ),
                  ),

                  const SizedBox(height: 40),

                  // Mobile field
                  TextFormField(
                    controller: _mobileCtrl,
                    keyboardType: TextInputType.phone,
                    validator: Validators.mobile,
                    maxLength: 10,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      labelText: "Mobile Number",
                      counterText: "",
                      prefixIcon: const Icon(Icons.phone_outlined),
                      filled: true,
                      fillColor: Colors.grey.shade50,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(
                          color: theme.colorScheme.primary,
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Password field
                  TextFormField(
                    controller: _passCtrl,
                    validator: Validators.password,
                    obscureText: _obscurePassword,
                    decoration: InputDecoration(
                      labelText: "Password",
                      prefixIcon: const Icon(Icons.lock_outline),
                      filled: true,
                      fillColor: Colors.grey.shade50,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide(
                          color: theme.colorScheme.primary,
                          width: 1.5,
                        ),
                      ),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off_outlined
                              : Icons.visibility_outlined,
                          color: Colors.grey.shade500,
                        ),
                        onPressed: () => setState(
                          () => _obscurePassword = !_obscurePassword,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 36),

                  // Login button
                  SizedBox(
                    height: 54,
                    child: FilledButton(
                      onPressed: _loading ? null : _showMpinDialog,
                      style: FilledButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      child: _loading
                          ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                strokeWidth: 2.5,
                                color: Colors.white,
                              ),
                            )
                          : const Text("LOGIN"),
                    ),
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// import 'dart:convert';

// import 'package:dbt_samridhhi_society/core/services/notification_api.dart';
// import 'package:dbt_samridhhi_society/core/services/push_notification_service.dart';
// import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
// import 'package:dbt_samridhhi_society/features/auth/signup/signup_screen.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/widgets/glass_container.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/dashboard_screen.dart';
// import 'package:flutter/material.dart';
// import 'package:lottie/lottie.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import '../../../../core/widgets/responsive_wrapper.dart';
// import '../../../../core/utils/validators.dart';
// import '../../../../core/utils/session_manager.dart';
// import '../../../../core/api/api_service.dart';
// import '../../../../core/utils/device_info.dart';
// import '../../home/home_screen.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final formKey = GlobalKey<FormState>();
//   final mobileCtrl = TextEditingController();
//   final passCtrl = TextEditingController();
//   bool loading = false;

//   void login() async {
//     if (!formKey.currentState!.validate()) return;

//     setState(() => loading = true);

//     final device = await DeviceInfoUtil.getDeviceInfo();
//     final res = await ApiService.login(mobileCtrl.text, passCtrl.text, device);

//     setState(() => loading = false);

//     if (res["success"] == true) {
//       print("Login successful: ${res["success"]}, Message: ${res["message"]}");
//       // 1️⃣ Save session
//       await SessionManager.saveUserSession(res);
//       await Future.delayed(const Duration(seconds: 1));
//       await UserSession.loadUser();

//       if (!mounted) return;

//       // 3️⃣ Success message
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text(res["message"])));

//       // 4️⃣ Save locally
//       final prefs = await SharedPreferences.getInstance();
//       await prefs.setString("user_data", jsonEncode(res));
//       // 2️⃣ Navigate immediately (fast UX)
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const DashboardScreen()),
//       );
//       // 5️⃣ 🔔 Push token (background – NEVER block UI)
//       Future.microtask(() async {
//         try {
//           final token = await PushNotificationService.getToken();

//           if (token != null) {
//             final mobile = res["mobile_number"]?.toString();
//             debugPrint("Push token generated : $mobile, $token");

//             if (mobile != null && mobile.isNotEmpty) {
//               await NotificationApi.savePushToken(mobile, token);
//               debugPrint("Push token saved successfully: $mobile, $token");
//             }
//           }
//         } catch (e) {
//           debugPrint("Push token save failed: $e");
//         }
//       });
//     }

//     ScaffoldMessenger.of(
//       context,
//     ).showSnackBar(SnackBar(content: Text(res["message"])));
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Login")),
//       body: SingleChildScrollView(
//         child: Center(
//           child: GlassContainer(
//             child: Padding(
//               padding: const EdgeInsets.all(24),
//               child: Form(
//                 key: formKey,
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     InkWell(
//                       onTap: () => Navigator.pushAndRemoveUntil(
//                         context,
//                         MaterialPageRoute(
//                           builder: (_) => const DashboardScreen(),
//                         ),
//                         (_) => false,
//                       ),
//                       borderRadius: BorderRadius.circular(30),
//                       child: Container(
//                         padding: const EdgeInsets.all(8),
//                         decoration: BoxDecoration(
//                           color: const Color.fromARGB(255, 172, 185, 173),
//                           shape: BoxShape.circle,
//                         ),
//                         child: const Icon(Icons.arrow_back),
//                       ),
//                     ),
//                     const SizedBox(height: 36),
//                     Image.network(
//                       "https://ik.imagekit.io/dwpsklqy2/dbtsociety.jpeg",
//                       fit: BoxFit.contain, // 👈 Important
//                       alignment: Alignment.center, // 👈 Center image
//                       height: 250,
//                     ),
//                     const SizedBox(height: 36),
//                     // Lottie.asset("assets/lottie/login.json", height: 140),
//                     Text("Please enter the login details"),
//                     const SizedBox(height: 20),
//                     TextFormField(
//                       controller: mobileCtrl,
//                       keyboardType: TextInputType.phone,
//                       validator: Validators.mobile,
//                       maxLength: 10,
//                       decoration: const InputDecoration(labelText: "Mobile"),
//                     ),
//                     const SizedBox(height: 16),
//                     TextFormField(
//                       controller: passCtrl,
//                       validator: Validators.password,
//                       obscureText: true,
//                       decoration: const InputDecoration(labelText: "Password"),
//                     ),
//                     const SizedBox(height: 24),
//                     ElevatedButton(
//                       onPressed: loading ? null : login,
//                       child: loading
//                           ? const CircularProgressIndicator()
//                           : const Text(" LOGIN "),
//                     ),
//                     // TextButton(
//                     //   onPressed: () {
//                     //     Navigator.pushReplacement(
//                     //       context,
//                     //       MaterialPageRoute(
//                     //         builder: (_) => const SignupScreen(),
//                     //       ),
//                     //     );
//                     //   },
//                     //   child: Text('Go to Signup'),
//                     // ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:dbt_samridhhi_society/core/services/notification_api.dart';
// import 'package:dbt_samridhhi_society/core/services/push_notification_service.dart';
// import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/widgets/glass_container.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/dashboard_screen.dart';
// import '../../../../core/utils/validators.dart';
// import '../../../../core/utils/session_manager.dart';
// import '../../../../core/api/api_service.dart';
// import '../../../../core/utils/device_info.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({super.key});

//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final formKey = GlobalKey<FormState>();
//   final mobileCtrl = TextEditingController();
//   final passCtrl = TextEditingController();

//   bool loading = false;
//   bool obscurePassword = true;
//   bool obscureMpin = true;

//   // MPIN controllers
//   final TextEditingController mpin1 = TextEditingController();
//   final TextEditingController mpin2 = TextEditingController();
//   final TextEditingController mpin3 = TextEditingController();
//   final TextEditingController mpin4 = TextEditingController();

//   final TextEditingController cMpin1 = TextEditingController();
//   final TextEditingController cMpin2 = TextEditingController();
//   final TextEditingController cMpin3 = TextEditingController();
//   final TextEditingController cMpin4 = TextEditingController();

//   final List<FocusNode> mpinFocus = List.generate(4, (_) => FocusNode());

//   final List<FocusNode> confirmMpinFocus = List.generate(4, (_) => FocusNode());

//   // ================= LOGIN FUNCTION (UNCHANGED) =================
//   void login() async {
//     if (!formKey.currentState!.validate()) return;

//     setState(() => loading = true);

//     final device = await DeviceInfoUtil.getDeviceInfo();
//     final res = await ApiService.login(
//       mobileCtrl.text,
//       passCtrl.text,
//       mpin1.text + mpin2.text + mpin3.text + mpin4.text,
//       device,
//     );

//     setState(() => loading = false);

//     if (res["success"] == true) {
//       await SessionManager.saveUserSession(res);
//       await Future.delayed(const Duration(milliseconds: 500));
//       await UserSession.loadUser();

//       if (!mounted) return;

//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text(res["message"])));

//       final prefs = await SharedPreferences.getInstance();
//       await prefs.setString("user_data", jsonEncode(res));

//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (_) => const DashboardScreen()),
//       );

//       Future.microtask(() async {
//         try {
//           final token = await PushNotificationService.getToken();
//           if (token != null) {
//             final mobile = res["mobile_number"]?.toString();
//             if (mobile != null && mobile.isNotEmpty) {
//               await NotificationApi.savePushToken(mobile, token);
//             }
//           }
//         } catch (_) {}
//       });
//     } else {
//       ScaffoldMessenger.of(
//         context,
//       ).showSnackBar(SnackBar(content: Text(res["message"])));
//     }
//   }

//   // ================= SHOW MPIN DIALOG =================
//   void _showMpinDialog() {
//     showDialog(
//       context: context,
//       barrierDismissible: false,
//       builder: (context) {
//         return Dialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(20),
//           ),
//           child: StatefulBuilder(
//             builder: (context, setStateDialog) {
//               return Padding(
//                 padding: const EdgeInsets.all(24),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     const Text(
//                       "Enter M-PIN",
//                       style: TextStyle(
//                         fontSize: 20,
//                         fontWeight: FontWeight.bold,
//                       ),
//                     ),
//                     const SizedBox(height: 20),

//                     // MPIN BOXES
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: List.generate(4, (index) {
//                         return _buildOtpBox(
//                           controller: index == 0
//                               ? mpin1
//                               : index == 1
//                               ? mpin2
//                               : index == 2
//                               ? mpin3
//                               : mpin4,
//                           focusNode: mpinFocus[index],
//                           nextFocus: index < 3 ? mpinFocus[index + 1] : null,
//                           prevFocus: index > 0 ? mpinFocus[index - 1] : null,
//                           setStateDialog: setStateDialog,
//                         );
//                       }),
//                     ),

//                     const SizedBox(height: 20),

//                     const Text("Confirm M-PIN"),

//                     const SizedBox(height: 12),

//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: List.generate(4, (index) {
//                         return _buildOtpBox(
//                           controller: index == 0
//                               ? cMpin1
//                               : index == 1
//                               ? cMpin2
//                               : index == 2
//                               ? cMpin3
//                               : cMpin4,
//                           focusNode: confirmMpinFocus[index],
//                           nextFocus: index < 3
//                               ? confirmMpinFocus[index + 1]
//                               : null,
//                           prevFocus: index > 0
//                               ? confirmMpinFocus[index - 1]
//                               : null,
//                           setStateDialog: setStateDialog,
//                         );
//                       }),
//                     ),

//                     const SizedBox(height: 25),

//                     ElevatedButton(
//                       onPressed: () {
//                         String mpin =
//                             mpin1.text + mpin2.text + mpin3.text + mpin4.text;
//                         String confirmMpin =
//                             cMpin1.text +
//                             cMpin2.text +
//                             cMpin3.text +
//                             cMpin4.text;

//                         if (mpin.length != 4 || confirmMpin.length != 4) {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             const SnackBar(
//                               content: Text("M-PIN must be 4 digits"),
//                             ),
//                           );
//                           return;
//                         }

//                         if (mpin != confirmMpin) {
//                           ScaffoldMessenger.of(context).showSnackBar(
//                             const SnackBar(
//                               content: Text("M-PIN does not match"),
//                             ),
//                           );
//                           return;
//                         }

//                         Navigator.pop(context);
//                         login();
//                       },
//                       style: ElevatedButton.styleFrom(
//                         minimumSize: const Size(double.infinity, 50),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                       ),
//                       child: const Text("Confirm"),
//                     ),
//                   ],
//                 ),
//               );
//             },
//           ),
//         );
//       },
//     );
//   }

//   // ================= OTP BOX WIDGET =================
//   Widget _buildOtpBox({
//     required TextEditingController controller,
//     required FocusNode focusNode,
//     FocusNode? nextFocus,
//     FocusNode? prevFocus,
//     required StateSetter setStateDialog,
//   }) {
//     return SizedBox(
//       width: 55,
//       child: TextField(
//         controller: controller,
//         focusNode: focusNode,
//         keyboardType: TextInputType.number,
//         textAlign: TextAlign.center,
//         maxLength: 1,
//         obscureText: obscureMpin,
//         decoration: InputDecoration(
//           counterText: "",
//           border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//         ),
//         onChanged: (value) {
//           if (value.isNotEmpty) {
//             nextFocus?.requestFocus();
//           } else {
//             prevFocus?.requestFocus();
//           }
//         },
//       ),
//     );
//   }

//   // ================= UI =================
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Login")),
//       body: SingleChildScrollView(
//         child: Center(
//           child: GlassContainer(
//             child: Padding(
//               padding: const EdgeInsets.all(24),
//               child: Form(
//                 key: formKey,
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     const SizedBox(height: 20),

//                     Image.network(
//                       "https://ik.imagekit.io/dwpsklqy2/dbtsociety.jpeg",
//                       height: 200,
//                     ),

//                     const SizedBox(height: 30),

//                     TextFormField(
//                       controller: mobileCtrl,
//                       keyboardType: TextInputType.phone,
//                       validator: Validators.mobile,
//                       maxLength: 10,
//                       decoration: const InputDecoration(labelText: "Mobile"),
//                     ),

//                     const SizedBox(height: 16),

//                     TextFormField(
//                       controller: passCtrl,
//                       validator: Validators.password,
//                       obscureText: obscurePassword,
//                       decoration: InputDecoration(
//                         labelText: "Password",
//                         suffixIcon: IconButton(
//                           icon: Icon(
//                             obscurePassword
//                                 ? Icons.visibility_off
//                                 : Icons.visibility,
//                           ),
//                           onPressed: () {
//                             setState(() {
//                               obscurePassword = !obscurePassword;
//                             });
//                           },
//                         ),
//                       ),
//                     ),

//                     const SizedBox(height: 30),

//                     ElevatedButton(
//                       onPressed: loading ? null : _showMpinDialog,
//                       style: ElevatedButton.styleFrom(
//                         minimumSize: const Size(double.infinity, 50),
//                         shape: RoundedRectangleBorder(
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                       ),
//                       child: loading
//                           ? const CircularProgressIndicator(color: Colors.white)
//                           : const Text("LOGIN"),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }
