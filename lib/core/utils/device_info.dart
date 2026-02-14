import 'package:flutter/foundation.dart';
import 'package:device_info_plus/device_info_plus.dart';

class DeviceInfoUtil {
  static Future<Map<String, String>> getDeviceInfo() async {
    final deviceInfo = DeviceInfoPlugin();

    if (kIsWeb) {
      final webInfo = await deviceInfo.webBrowserInfo;
      return {
        "device_type": "web",
        "device_id": webInfo.userAgent ?? "web",
        "platform": webInfo.browserName.name,
      };
    }

    final base = <String, String>{};

    try {
      if (defaultTargetPlatform == TargetPlatform.android) {
        final android = await deviceInfo.androidInfo;
        base.addAll({
          "device_type": "android",
          "device_id": android.id,
          "platform": "android",
        });
      } else if (defaultTargetPlatform == TargetPlatform.iOS) {
        final ios = await deviceInfo.iosInfo;
        base.addAll({
          "device_type": "ios",
          "device_id": ios.identifierForVendor ?? "ios",
          "platform": "ios",
        });
      } else {
        base.addAll({
          "device_type": "unknown",
          "device_id": "unknown",
          "platform": "unknown",
        });
      }
    } catch (e) {
      base.addAll({
        "device_type": "error",
        "device_id": "error",
        "platform": "error",
      });
    }

    return base;
  }
}
