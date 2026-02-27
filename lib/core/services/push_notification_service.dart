import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:firebase_messaging/firebase_messaging.dart';

import '../navigation/app_navigator.dart';
import 'package:dbt_samridhhi_society/features/dashboard/screens/transfer_coins.dart';

class PushNotificationService {
  static final FirebaseMessaging _fcm = FirebaseMessaging.instance;

  /// 🔹 GET REAL TOKEN (Production)
  static Future<String?> getToken() async {
    try {
      debugPrint("========== FCM TOKEN PROCESS START ==========");

      // Request permission (needed for iOS & Android 13+)
      NotificationSettings settings = await _fcm.requestPermission(
        alert: true,
        badge: true,
        sound: true,
      );

      debugPrint("Permission status: ${settings.authorizationStatus}");

      if (settings.authorizationStatus == AuthorizationStatus.denied) {
        debugPrint("❌ Notification permission denied");
        return null;
      }

      // Get real FCM token
      String? token = await _fcm.getToken();

      if (token == null) {
        debugPrint("❌ FCM TOKEN IS NULL");
        return null;
      }

      debugPrint("✅ REAL FCM TOKEN GENERATED:");
      debugPrint(token);

      debugPrint("========== FCM TOKEN PROCESS END ==========");

      return token;
    } catch (e) {
      debugPrint("❌ ERROR GETTING FCM TOKEN");
      debugPrint(e.toString());
      return null;
    }
  }

  /// 🔹 DEVICE TYPE
  static String getDeviceType() {
    if (kIsWeb) return "WEB";
    if (Platform.isAndroid) return "ANDROID";
    if (Platform.isIOS) return "IOS";
    return "UNKNOWN";
  }

  /// 🔹 SETUP LISTENERS
  static Future<void> setupListeners() async {
    debugPrint("========== SETTING UP FCM LISTENERS ==========");

    // Foreground
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      debugPrint("🔔 FOREGROUND NOTIFICATION RECEIVED");
      debugPrint("Title: ${message.notification?.title}");
      debugPrint("Body: ${message.notification?.body}");
      debugPrint("Data: ${message.data}");
    });

    // Background opened
    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      debugPrint("🔔 BACKGROUND NOTIFICATION CLICKED");
      debugPrint("Data: ${message.data}");

      _handleNavigation(message.data);
    });

    // Terminated
    RemoteMessage? initialMessage = await FirebaseMessaging.instance
        .getInitialMessage();

    if (initialMessage != null) {
      debugPrint("🔔 APP OPENED FROM TERMINATED STATE");
      debugPrint("Data: ${initialMessage.data}");

      _handleNavigation(initialMessage.data);
    }

    debugPrint("========== FCM LISTENERS READY ==========");
  }

  /// 🔹 HANDLE NAVIGATION
  static void _handleNavigation(Map<String, dynamic> data) {
    debugPrint("Handling navigation with data: $data");

    final type = data['type'];

    if (type == "WALLET") {
      navigatorKey.currentState?.push(
        MaterialPageRoute(builder: (_) => const TransferCoinScreen()),
      );
    }
  }
}

// import 'dart:io';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/transfer_coins.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/material.dart';

// import '../navigation/app_navigator.dart';
// // 👆 import screens you want to open

// class PushNotificationService {
//   static final FirebaseMessaging _fcm = FirebaseMessaging.instance;

//   // 🔹 CALL AFTER LOGIN SUCCESS
//   static Future<String?> getToken() async {
//     await _fcm.requestPermission(alert: true, badge: true, sound: true);

//     String? token = await _fcm.getToken();
//     print("FCM TOKEN => $token");
//     return token;
//   }

//   static String getDeviceType() {
//     if (Platform.isAndroid) return "ANDROID";
//     if (Platform.isIOS) return "IOS";
//     return "WEB";
//   }

//   // 🔹 CALL ON APP START
//   static Future<void> setupListeners() async {
//     // 1️⃣ FOREGROUND
//     FirebaseMessaging.onMessage.listen((message) {
//       print("🔔 FOREGROUND NOTIFICATION");
//       print(message.notification?.title);
//     });

//     // 2️⃣ BACKGROUND (APP OPENED)
//     FirebaseMessaging.onMessageOpenedApp.listen((message) {
//       _handleNavigation(message.data);
//     });

//     // 3️⃣ TERMINATED
//     final initialMessage = await FirebaseMessaging.instance.getInitialMessage();

//     if (initialMessage != null) {
//       _handleNavigation(initialMessage.data);
//     }
//   }

//   // 🔹 NAVIGATION HANDLER (NO NAMED ROUTES)
//   static void _handleNavigation(Map<String, dynamic> data) {
//     final type = data['type'];

//     if (type == "WALLET") {
//       navigatorKey.currentState?.push(
//         MaterialPageRoute(builder: (_) => const TransferCoinScreen()),
//       );
//     }

//     // You can add more
//     // if (type == "ORDER") { ... }
//   }
// }
// import 'dart:math';
// import 'package:flutter/foundation.dart';
// import 'package:flutter/material.dart';

// import '../navigation/app_navigator.dart';
// import 'package:dbt_samridhhi_society/features/dashboard/screens/transfer_coins.dart';

// class PushNotificationService {
//   /// 🔹 DUMMY TOKEN ONLY (Chrome / Dev mode)
//   /// CALL AFTER LOGIN SUCCESS
//   static Future<String> getToken() async {
//     final dummyToken =
//         "DUMMY_TOKEN_${DateTime.now().millisecondsSinceEpoch}_${Random().nextInt(9999)}";

//     debugPrint("🧪 USING DUMMY PUSH TOKEN => $dummyToken");
//     return dummyToken;
//   }

//   /// 🔹 Device type
//   static String getDeviceType() {
//     return kIsWeb ? "WEB" : "UNKNOWN";
//   }

//   /// 🔹 NO REAL LISTENERS (SAFE FOR CHROME)
//   /// Keep method so app doesn’t break
//   static Future<void> setupListeners() async {
//     debugPrint("ℹ️ Push listeners disabled (dummy mode)");
//   }

//   /// 🔹 MANUAL NAVIGATION HANDLER (FOR TESTING)
//   static void simulateNotificationClick(String type) {
//     _handleNavigation({"type": type});
//   }

//   /// 🔹 NAVIGATION HANDLER (USED LATER FOR REAL FCM)
//   static void _handleNavigation(Map<String, dynamic> data) {
//     final type = data['type'];

//     if (type == "WALLET") {
//       navigatorKey.currentState?.push(
//         MaterialPageRoute(builder: (_) => const TransferCoinScreen()),
//       );
//     }
//   }
// }
