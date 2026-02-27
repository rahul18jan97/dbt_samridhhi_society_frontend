import 'dart:convert';
import 'package:http/http.dart' as http;

class PushTokenService {
  static Future<void> savePushTokenToServer({
    required String mobileNumber,
    required String token,
  }) async {
    final url = Uri.parse("https://your-api-url/save-push-token");

    await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"mobile_number": mobileNumber, "push_token": token}),
    );
  }
}
