class Validators {
  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required!';
    }
    if (!value.contains('@')) {
      return 'Please enter a correct email format!';
    }
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required!';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters!';
    }
    return null;
  }
  static String? required(String? value, String fieldName) {
    if (value == null || value.isEmpty) {
      return '$fieldName is required!';
    }
    return null;
  }
}




