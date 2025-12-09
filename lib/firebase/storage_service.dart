import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  // المفتاح المستخدم لتخزين الـ Token
  static const String _tokenKey = 'user_auth_token';

  // 🔑 حفظ الـ Token
  static Future<void> saveToken(String token) async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setString(_tokenKey, token);
      print('Token saved successfully.');
    } catch (e) {
      print('Error saving token: $e');
    }
  }

  // 🚪 جلب الـ Token
  static Future<String?> getToken() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      return prefs.getString(_tokenKey);
    } catch (e) {
      print('Error retrieving token: $e');
      return null;
    }
  }

  // ❌ حذف الـ Token عند تسجيل الخروج
  static Future<void> removeToken() async {
    try {
      final SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.remove(_tokenKey);
      print('Token removed successfully.');
    } catch (e) {
      print('Error removing token: $e');
    }
  }
}