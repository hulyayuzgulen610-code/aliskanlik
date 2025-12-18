import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const _loggedInKey = 'is_logged_in';
  static const _emailKey = 'current_user_email';
  static const _usersKey = 'users';

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_loggedInKey) ?? false;
  }

  static Future<String?> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_emailKey);
  }

  static Future<bool> login(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final users = prefs.getStringList(_usersKey) ?? [];

    final exists = users.any((u) => u == '$email:$password');

    if (exists) {
      await prefs.setBool(_loggedInKey, true);
      await prefs.setString(_emailKey, email);
      return true;
    }
    return false;
  }

  static Future<bool> register(String email, String password) async {
    final prefs = await SharedPreferences.getInstance();
    final users = prefs.getStringList(_usersKey) ?? [];

    final alreadyExists = users.any((u) => u.startsWith('$email:'));

    if (alreadyExists) return false;

    users.add('$email:$password');
    await prefs.setStringList(_usersKey, users);
    await prefs.setBool(_loggedInKey, true);
    await prefs.setString(_emailKey, email);
    return true;
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_loggedInKey, false);
    await prefs.remove(_emailKey);
  }
}
