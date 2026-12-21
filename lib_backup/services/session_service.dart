
import 'package:shared_preferences/shared_preferences.dart';

import '../models/user_role.dart';

class SessionService {
  static const String _tokenKey = 'auth_token';
  static const String _roleKey = 'user_role';

  static Future<void> saveSession({
    required String token,
    required UserRole role,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
    await prefs.setString(_roleKey, role.name);
  }

  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString(_tokenKey);
    if (token == null || token.trim().isEmpty) return null;
    return token;
  }

  static Future<UserRole?> getRole() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getString(_roleKey);
    if (value == null) return null;

    for (final role in UserRole.values) {
      if (role.name == value) return role;
    }
    // A stale/unknown role should never crash app startup.
    return null;
  }

  static Future<bool> hasValidSession() async {
    final token = await getToken();
    final role = await getRole();
    if (token == null || role == null) {
      await clearSession();
      return false;
    }
    return true;
  }

  static Future<void> clearSession() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    await prefs.remove(_roleKey);
  }
}

