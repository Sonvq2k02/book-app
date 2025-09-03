import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

class UserSession {
  static Future<void> save(Map<String, dynamic> user) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('userId', user['id'].toString());
    await prefs.setString('username', user['username']);
    await prefs.setString('avatar', user['avatar'] ?? '');
    await prefs.setString('createdAt', user['createdAt'] ?? '');
  }

  static Future<String?> get userId async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('userId');
  }

  static Future<String?> get username async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('username');
  }

  static Future<String?> get avatar async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('avatar');
  }

  static Future<String?> get createdAt async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('createdAt');
  }
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('userId');
    await prefs.remove('username');
    await prefs.remove('avatar');
    await prefs.remove('createdAt');
  }

  static Future<bool> get isLoggedIn async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.containsKey('userId');
  }




}

Future<bool> ensureLoggedIn(BuildContext context) async {
  final isLoggedIn = await UserSession.isLoggedIn;
  if (!isLoggedIn) {
    Navigator.pushReplacementNamed(context, '/login'); // Hoặc show dialog
    return false;
  }
  return true;
}