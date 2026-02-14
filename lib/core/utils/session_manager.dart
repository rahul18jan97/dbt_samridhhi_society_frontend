import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class SessionManager {
  static const _isLoggedIn = "is_logged_in";

  static const _authId = "auth_id";
  static const _employeeId = "employee_id";
  static const _mobile = "mobile";
  static const _status = "status";
  static const _type = "type";
  static const _lastLogin = "last_login_at";

  /// ✅ SAVE FULL USER SESSION
  static Future<void> saveUserSession(Map<String, dynamic> data) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool(_isLoggedIn, true);

    await prefs.setInt(_authId, int.parse(data['auth_id'].toString()));

    await prefs.setInt(_employeeId, int.parse(data['employee_id'].toString()));

    await prefs.setString(_mobile, data['mobile_number'].toString());
    await prefs.setString(_status, data['status'].toString());
    await prefs.setString(_type, data['type'].toString());

    await prefs.setString(_lastLogin, data['last_login_at']?.toString() ?? '');
  }

  /// ✅ LOGIN CHECK
  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_isLoggedIn) ?? false;
  }

  /// ✅ GETTERS (USE ANYWHERE)
  static Future<String?> getMobile() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_mobile);
  }

  static Future<int?> getEmployeeId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_employeeId);
  }

  static Future<String?> getUserType() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_type);
  }

  /// ✅ LOGOUT
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}

// import 'package:shared_preferences/shared_preferences.dart';

// class Prefs {
//   static Future<void> saveLogin(bool value) async {
//     final p = await SharedPreferences.getInstance();
//     p.setBool("logged_in", value);
//   }

//   static Future<bool> isLoggedIn() async {
//     final p = await SharedPreferences.getInstance();
//     return p.getBool("logged_in") ?? false;
//   }

//   static Future<void> logout() async {
//     final p = await SharedPreferences.getInstance();
//     p.clear();
//   }
// }
