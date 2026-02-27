import 'package:dbt_samridhhi_society/core/navigation/app_navigator.dart';
import 'package:dbt_samridhhi_society/core/provider/my_member_provider.dart';
import 'package:dbt_samridhhi_society/core/services/push_notification_service.dart';
import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
import 'package:dbt_samridhhi_society/features/dashboard/dashboard_screen.dart';
import 'package:dbt_samridhhi_society/firebase_options.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';

import 'core/theme/theme_controller.dart';
import 'core/theme/app_theme.dart';
import 'features/auth/splash/splash_screen.dart';

void main() async {
  // ✅ REQUIRED for Firebase
  WidgetsFlutterBinding.ensureInitialized();

  // ✅ INITIALIZE FIREBASE (THIS WAS MISSING)
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ThemeController()),
        ChangeNotifierProvider(create: (_) => MyMembersProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // PushNotificationService.setupListeners();
    PushNotificationService.setupListeners();
    final theme = context.watch<ThemeController>();

    // ✅ Load user once app starts
    UserSession.loadUser();

    return ScreenUtilInit(
      designSize: const Size(390, 844),
      builder: (_, __) => MaterialApp(
        navigatorKey: navigatorKey,
        debugShowCheckedModeBanner: false,
        theme: AppTheme.light,
        darkTheme: AppTheme.dark,
        themeMode: theme.mode,
        home: const DashboardScreen(),
      ),
    );
  }
}
