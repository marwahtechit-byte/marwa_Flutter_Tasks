import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static Future<bool> hasAdminAccount() async {
    final prefs = await SharedPreferences.getInstance();

    final username = prefs.getString('admin_username');
    final password = prefs.getString('admin_password');

    return username != null &&
        username.isNotEmpty &&
        password != null &&
        password.isNotEmpty;
  }

  static Future<bool> loginOrCreate({
    required String username,
    required String password,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    final hasAccount = await hasAdminAccount();

    if (!hasAccount) {
      await prefs.setString('admin_username', username);
      await prefs.setString('admin_password', password);
      await prefs.setBool('is_logged_in', true);
      return true;
    }

    final savedUsername = prefs.getString('admin_username');
    final savedPassword = prefs.getString('admin_password');

    if (username == savedUsername && password == savedPassword) {
      await prefs.setBool('is_logged_in', true);
      return true;
    }

    return false;
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool('is_logged_in') ?? false;
  }

  static Future<void> signOut() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('is_logged_in', false);
  }
}