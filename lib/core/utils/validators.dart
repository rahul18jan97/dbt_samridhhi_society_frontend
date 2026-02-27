// class Validators {
//   /// Required field validator
//   static String? requiredField(String? value) {
//     if (value == null || value.trim().isEmpty) {
//       return "This field is required";
//     }
//     return null;
//   }

//   /// Mobile number validator (India - 10 digits)
//   static String? mobile(String? value) {
//     if (value == null || value.trim().isEmpty) {
//       return "Mobile number required";
//     }

//     final mobileRegex = RegExp(r'^[0-9]{10}$');
//     if (!mobileRegex.hasMatch(value)) {
//       return "Enter valid 10 digit mobile number";
//     }

//     return null;
//   }

//   /// Password validator
//   static String? password(String? value) {
//     if (value == null || value.isEmpty) {
//       return "Password required";
//     }
//     if (value.length < 6) {
//       return "Minimum 6 characters required";
//     }
//     return null;
//   }

//   /// Optional email validator (future-proof)
//   static String? email(String? value) {
//     if (value == null || value.isEmpty) return null;

//     final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

//     if (!emailRegex.hasMatch(value)) {
//       return "Enter valid email address";
//     }
//     return null;
//   }
// }
class Validators {
  static String? requiredField(String? v) {
    if (v == null || v.trim().isEmpty) return "Required field";
    return null;
  }

  static String? mobile(String? v) {
    if (v == null || !RegExp(r'^[0-9]{10}$').hasMatch(v)) {
      return "Enter valid 10 digit mobile";
    }
    return null;
  }

  /// Password validator
  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return "Password required";
    }
    if (value.length < 6) {
      return "Minimum 6 characters required";
    }
    return null;
  }
}
