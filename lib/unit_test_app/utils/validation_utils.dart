class ValidationUtils {
  static bool isEmailValid(String email) {
    return email.contains('@');
  }

  static bool isPasswordValid(String password) {
    return password.length >= 6;
  }
}
