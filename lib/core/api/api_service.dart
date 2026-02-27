import 'package:dbt_samridhhi_society/core/services/push_notification_service.dart';
import 'package:dbt_samridhhi_society/core/utils/user_session.dart';
import 'package:dio/dio.dart';

class ApiService {
  static const String baseUrl =
      "https://super-jacinta-vedbyte-7c008ff0.koyeb.app/api";
  // static const String baseUrl =
  //     "https://dbt-samridhhi-society-backend.onrender.com/api";
  // static const String baseUrl = "http://192.168.1.15:3000/api";

  // static const String baseUrl = "http://localhost:3000/api";
  static final Dio dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  static Future<Map<String, dynamic>> login(
    String mobile,
    String password,
    String mpin,
    Map<String, String> device,
  ) async {
    final response = await dio.post(
      "/auth/login",
      data: {"mobile": mobile, "password": password, "mpin": mpin, ...device},
    );

    return response.data;
  }

  static Future<Map<String, dynamic>> signup({
    required String mobile,
    required String password,
    required String name,
    required String deviceId,
    required String deviceType,
    required String platform,
  }) async {
    try {
      final res = await dio.post(
        "/auth/signup",
        data: {
          "mobile": mobile,
          "password": password,
          "name": name,
          "device_id": deviceId,
          "device_type": deviceType,
          "platform": platform,
        },
      );

      return res.data;
    } catch (e) {
      return {"success": false, "message": "Signup failed"};
    }
  }

  static Future<Map<String, dynamic>> employeeWallet(
    String mobile,
    // Map<String, String> device,
  ) async {
    final response = await dio.post(
      "/auth/employee-wallet",
      data: {"mobile": mobile},
    );
    return response.data;
  }

  static Future<List<dynamic>> banners() async {
    final response = await dio.post("/auth/banners");

    if (response.data is List) {
      return response.data;
    } else {
      throw Exception("Banner API did not return a list");
    }
  }

  static Future<Map<String, dynamic>> createUser({
    required String fullName,
    required String mobileNumber,
    required String password,
    required String role,
    required String type,
    required String email,
    required String area,
    required String address,
    required String pinCode,
    required String city,
    required String state,
    required String lat,
    required String long,
    required String supervisorName,
    required String supervisorMobile,
    required String fatherName,
  }) async {
    final response = await dio.post(
      "/auth/create-new-user",
      data: {
        "full_name": fullName,
        "mobile_number": mobileNumber,
        "password": password,
        "role": role,
        "type": type,
        "email": email,
        "area": area,
        "address": address,
        "pin_code": pinCode,
        "city": city,
        "state": state,
        "lat": lat,
        "long": long,
        "supervisor_name": supervisorName,
        "supervisor_mobile": supervisorMobile,
        "father_name": fatherName,
      },
    );

    return response.data;
  }

  static Future<Map<String, dynamic>> getMyMembers({
    required String supervisorMobile,
    String? search,
  }) async {
    final response = await dio.post(
      "/auth/my-members",
      data: {"supervisor_mobile": supervisorMobile, "search": search},
    );

    return response.data;
  }

  static Future<Map<String, dynamic>> createProduct(
    Map<String, dynamic> data,
  ) async {
    final response = await dio.post("/auth/create-product", data: data);
    return response.data;
  }

  static Future<Map<String, dynamic>> getProductsForUpdate({
    required String supervisorMobile,
    String? search,
  }) async {
    final response = await dio.post(
      "/auth/get-products-update",
      data: {"mobile_number": supervisorMobile},
    );

    return response.data;
  }

  static Future<Map<String, dynamic>> getAllProducts({
    int limit = 20,
    int offset = 0,
    String? productType,
  }) async {
    final response = await dio.post(
      "/auth/get-all-products",
      data: {"limit": limit, "offset": offset, "product_type": productType},
    );

    return response.data;
  }

  static Future addToCart({
    required String mobile,
    required String productId,
    required double quantity,
  }) async {
    final response = await dio.post(
      "/auth/add-to-cart",
      data: {
        "mobile_number": mobile,
        "product_id": productId.toString(),
        "quantity": quantity,
      },
    );
    return response.data;
  }

  static Future viewCart(String mobile) async {
    return await dio.post(
      "/auth/view-cart-items",
      data: {"mobile_number": mobile},
    );
  }

  static Future updateCart({
    required String mobile,
    required String productId,
    required double quantity,
  }) async {
    return await dio.post(
      "/auth/update-cart-items",
      data: {
        "mobile_number": mobile,
        "product_id": productId.toString(),
        "quantity": quantity,
      },
    );
  }

  static Future deleteCart({
    required String mobile,
    required String productId,
  }) async {
    return await dio.post(
      "/auth/delete-cart-items",
      data: {"mobile_number": mobile, "product_id": productId.toString()},
    );
  }

  static Future checkoutCart({
    required String purchaseForMobile,
    required String purchasedByMobile,
    required String purchaseType,
  }) async {
    return await dio.post(
      "/auth/checkout-cart",
      data: {
        "purchase_for_mobile": purchaseForMobile,
        "purchased_by_mobile": purchasedByMobile,
        "purchase_type": purchaseType,
      },
    );
  }

  static Future cancelPurchase({required String productId}) async {
    return await dio.post(
      "/auth/cancel-purchase",
      data: {"purchase_id": productId},
    );
  }

  static Future getPurchaseHistory(String mobile) async {
    return await dio.post(
      "/auth/purchase-history",
      data: {"mobile_number": mobile},
    );
  }

  static Future generateInvoice(int purchaseId) async {
    return await dio.post(
      "/auth/generate-invoice",
      data: {"purchase_id": purchaseId},
    );
  }

  static Future searchMembers({
    required String scope, // TEAM | ALL
    required String searchType, // NAME | MOBILE
    required String searchText,
  }) async {
    return await dio.post(
      "/auth/search-members",
      data: {
        "requester_mobile": UserSession.user['mobile_number'],
        "scope": scope,
        "search_type": searchType,
        "search_text": searchText,
      },
    );
  }

  static Future transferCoin({
    required String receiverMobile,
    required String amount,
  }) async {
    return await dio.post(
      "/auth/transfer-coin",
      data: {
        "sender_mobile_number": UserSession.user['mobile_number'],
        "receiver_mobile_number": receiverMobile,
        "amount": amount,
      },
    );
  }

  static Future<Map<String, dynamic>> getUserDetails(String mobile) async {
    final response = await dio.post(
      "/auth/user-details",
      data: {"mobile": mobile},
    );

    return response.data;
  }

  static Future<Map<String, dynamic>> getHistory({
    required String mobileNumber,
  }) async {
    final response = await dio.post(
      "/auth/get-history",
      data: {"mobile_number": mobileNumber},
    );

    return response.data;
  }

  static Future<Map<String, dynamic>> savePushToken(
    String mobileNumber,
    String pushToken,
  ) async {
    final response = await dio.post(
      "/auth/save-push-token",
      data: {
        "mobile_number": mobileNumber,
        "push_token": pushToken,
        "device_type": PushNotificationService.getDeviceType(),
        "device_id": pushToken.hashCode.toString(),
      },
    );

    return response.data;
  }

  static Future<List> getNotifications() async {
    final res = await dio.post(
      "/auth/notification/list",
      data: {"mobile_number": UserSession.user["mobile_number"]},
    );

    return res.data['data'];
  }

  static Future createLead(Map<String, dynamic> data) async {
    final res = await dio.post("/auth/create-lead", data: data);
    return res.data;
  }

  static Future<Map<String, dynamic>> getLeadsByStatus({
    required String leadStatus,
    required String createdBy,
    String search = "",
  }) async {
    final res = await dio.post(
      "/auth/view-leads",
      data: {
        "lead_status": leadStatus,
        "created_by": createdBy,
        "search": search,
      },
    );

    return res.data;
  }

  static Future updateLead(Map<String, dynamic> data) async {
    final res = await dio.post("/auth/update-lead", data: data);
    return res.data;
  }

  // static Future<Map<String, dynamic>> detectOperator({
  //   required String mobile,
  // }) async {
  //   final res = await dio.post(
  //     "/auth/detect-operator",
  //     data: {"mobile": mobile},
  //   );

  //   return res.data;
  // }

  // /// 🔹 Detect Operator
  // static Future detectOperator(Map<String, dynamic> data) async {
  //   final res = await dio.post("/auth/detect-operator", data: data);
  //   return res.data;
  // }

  // /// 🔹 Get Plans
  // static Future getPlans(Map<String, dynamic> data) async {
  //   final res = await dio.post("/auth/recharge/get-plans", data: data);
  //   return res.data;
  // }

  // /// 🔹 Do Recharge
  // static Future doRecharge(Map<String, dynamic> data) async {
  //   final res = await dio.post("/auth/recharge/do-recharge", data: data);
  //   return res.data;
  // }

  // /// 🔹 Check Status
  // static Future checkStatus(String rechargeId) async {
  //   final res = await dio.get("/auth/recharge/status/$rechargeId");
  //   return res.data;
  // }

  static Future createShopRequest(Map<String, dynamic> data) async {
    final res = await dio.post("/auth/create-shop-request", data: data);
    return res.data;
  }

  static Future<Map<String, dynamic>> getShopsByStatus({
    required String leadStatus,
    required String createdBy,
    String search = "",
  }) async {
    final res = await dio.post(
      "/auth/view-shops",
      data: {
        "lead_status": leadStatus,
        "created_by": createdBy,
        "search": search,
      },
    );

    return res.data;
  }

  static Future getPurchaseRequestApprove(String mobile) async {
    return await dio.post(
      "/auth/purchase-request-approve",
      data: {"mobile_number": mobile},
    );
  }

  static Future updatePurchaseRequestStatus(
    String mobile,
    int purchaseId,
    String status,
  ) async {
    return await dio.post(
      "/auth/purchase-request-update-status",
      data: {
        "mobile_number": mobile,
        "purchase_id": purchaseId,
        "status": status,
      },
    );
  }
}
