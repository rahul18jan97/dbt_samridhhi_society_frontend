import 'package:dbt_samridhhi_society/core/api/api_service.dart';
import 'package:dbt_samridhhi_society/core/utils/user_session.dart';

import '../services/push_notification_service.dart';

class NotificationApi {
  static Future<Map<String, dynamic>> savePushToken(
    String mobileNumber,
    String pushToken,
  ) async {
    final response = await ApiService.savePushToken(mobileNumber, pushToken);

    return response;
  }
}
