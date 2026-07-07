import 'package:hive_flutter/hive_flutter.dart';

class LocalStorageService {
  static const String authBoxName = 'auth_box';
  static const String tokenKey = 'auth_token';
  static const String userKey = 'user_data';

  late Box _box;

  Future<void> init() async {
    await Hive.initFlutter();
    _box = await Hive.openBox(authBoxName);
  }

  Future<void> saveToken(String token) async {
    await _box.put(tokenKey, token);
  }

  String? getToken() {
    return _box.get(tokenKey) as String?;
  }

  Future<void> saveUserData(Map<String, dynamic> userMap) async {
    await _box.put(userKey, userMap);
  }

  Map<dynamic, dynamic>? getUserData() {
    return _box.get(userKey) as Map<dynamic, dynamic>?;
  }

  Future<void> clearAuthSession() async {
    await _box.delete(tokenKey);
    await _box.delete(userKey);
  }
}