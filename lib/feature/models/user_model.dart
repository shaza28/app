import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class UserModel {
  // 🎯 إضافة حقل التوكن
  String? token;

  String? id;
  String? name;
  String? email;
  String? imageUrl;

  UserModel({
    this.token,
    this.id,
    this.name,
    this.email,
    this.imageUrl
  });

  // يتم استخدامه لجلب البيانات من الـ API والتحويل في الريبوزيتوري
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      token: map['token'] as String?, // يجب أن يتضمن الـ API حقل token
      id: map['id'] as String?,
      name: map['name'] as String?,
      email: map['email'] as String?,
      imageUrl: map['imageUrl'] as String?,
    );
  }

  // يتم استخدامه لحفظ البيانات محلياً (Save to Storage)
  Map<String, dynamic> toJson() {
    return {
      'token': token,
      'id': id,
      'name': name,
      'email': email,
      'imageUrl': imageUrl,
    };
  }

  static UserModel? currentUser;
  static const String _userKey = 'user_data';

  // 💾 دالة لحفظ كائن المستخدم كاملاً في الذاكرة المحلية
  static Future<void> saveUserData(UserModel user) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String userJson = jsonEncode(user.toJson());
    await prefs.setString(_userKey, userJson);
    currentUser = user;
  }

  // 📤 دالة لتحميل كائن المستخدم من الذاكرة المحلية
  static Future<UserModel?> loadUserData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? userJson = prefs.getString(_userKey);

    if (userJson != null) {
      Map<String, dynamic> userMap = jsonDecode(userJson);
      final user = UserModel.fromMap(userMap);
      currentUser = user;
      return user;
    }
    return null;
  }

  // 🗑️ دالة لحذف بيانات المستخدم
  static Future<void> clearUserData() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
    // 💡 يجب عليك إضافة دالة لمسح الـ Token من StorageService إذا كنت تستخدمينه
    currentUser = null;
  }
}/*

class UserModel {
  String? id;
  String? name;
  String? email;

  String? imageUrl;

  UserModel({this.id, this.name, this.email, this.imageUrl});

  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      name: map['name'],
      email: map['email'],
      imageUrl: map['imageUrl'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'imageUrl': imageUrl,
    };
  }

  static UserModel? currentUser;
}












*/
