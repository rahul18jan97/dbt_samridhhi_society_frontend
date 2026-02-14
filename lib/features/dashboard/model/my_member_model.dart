class MyMemberModel {
  final int employeeId;
  final String empCode;
  final String fullName;
  final String mobileNumber;
  final String role;
  final String status;
  final String city;
  final String state;
  final double monthlySpend;
  final double mainBalance;
  final double teamCashback;
  final double purchaseCashback;
  final double otherCashback;

  MyMemberModel({
    required this.employeeId,
    required this.empCode,
    required this.fullName,
    required this.mobileNumber,
    required this.role,
    required this.status,
    required this.city,
    required this.state,
    required this.monthlySpend,
    required this.mainBalance,
    required this.teamCashback,
    required this.purchaseCashback,
    required this.otherCashback,
  });

  factory MyMemberModel.fromJson(Map<String, dynamic> json) {
    return MyMemberModel(
      employeeId: json['employee_id'],
      empCode: json['emp_code'] ?? '',
      fullName: json['full_name'] ?? '',
      mobileNumber: json['mobile_number'] ?? '',
      role: json['role'] ?? '',
      status: json['status'] ?? '',
      city: json['city'] ?? '',
      state: json['state'] ?? '',
      monthlySpend: (json['monthly_spend'] ?? 0).toDouble(),
      mainBalance: (json['main_balance'] ?? 0).toDouble(),
      teamCashback: (json['team_cashback'] ?? 0).toDouble(),
      purchaseCashback: (json['purchase_cashback'] ?? 0).toDouble(),
      otherCashback: (json['other_cashback'] ?? 0).toDouble(),
    );
  }
}
