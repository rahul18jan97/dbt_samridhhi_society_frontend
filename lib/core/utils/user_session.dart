import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class UserSession {
  static Map<String, dynamic> user = {};
  static Map<String, dynamic> userdetails = {};

  static Future<void> loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    String? data = prefs.getString("user_data");
    String? wallet = prefs.getString("wallet_balance");

    if (data != null) {
      user = jsonDecode(data);
      user['wallet_balance'] = wallet ?? '0';
    }
  }

  static Future<void> loadUserDetails() async {
    final prefs1 = await SharedPreferences.getInstance();

    String? masterdata = prefs1.getString("user_master_data");

    if (masterdata != null) {
      print("masterdata : $masterdata");
      userdetails = jsonDecode(masterdata);
      print("userdetails : $userdetails");
    }
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove("user_master_data");
    userdetails = {};
  }
}
