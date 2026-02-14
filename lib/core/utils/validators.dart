class Validators {
  static String? mobile(String? value) {
    if (value == null || value.isEmpty) {
      return "Mobile number required";
    }
    if (value.length != 10) {
      return "Enter valid 10 digit number";
    }
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.length < 6) {
      return "Minimum 6 characters";
    }
    return null;
  }
}
