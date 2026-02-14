import 'package:dbt_samridhhi_society/features/dashboard/model/my_member_model.dart';
import 'package:flutter/material.dart';
import '../api/api_service.dart';

class MyMembersProvider extends ChangeNotifier {
  List<MyMemberModel> members = [];
  bool isLoading = false;

  Future<void> fetchMembers({
    required String supervisorMobile,
    String? search,
  }) async {
    isLoading = true;
    notifyListeners();

    try {
      final response = await ApiService.getMyMembers(
        supervisorMobile: supervisorMobile,
        search: search,
      );

      if (response['status'] == true && response['data'] != null) {
        members = (response['data'] as List)
            .map((e) => MyMemberModel.fromJson(e))
            .toList();
      } else {
        members = [];
      }
    } catch (e) {
      members = [];
    }

    isLoading = false;
    notifyListeners();
  }
}
