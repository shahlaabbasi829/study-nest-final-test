
class AuthController {
  static String? userName;
  static String? userEmail;
  static String? userPassword;

  static bool register(
    String name,
    String email,
    String password,
  ) {
    userName = name;
    userEmail = email;
    userPassword = password;

    return true;
  }

  static bool login(String email, String password) {
    if (email == userEmail && password == userPassword) {
      return true;
    }

    return false;
  }
}
