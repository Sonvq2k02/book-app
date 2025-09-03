import 'dart:convert';

import 'package:flutter/services.dart' show rootBundle;
import 'package:http/http.dart' as http;

class AuthSource {
  Future<Map<String, dynamic>?> login(String username, String password) async {
    try {

      final uri = Uri.parse('http://10.0.2.2:3000/users');
      final res = await http.get(uri).timeout(const Duration(seconds: 3));


      if (res.statusCode == 200) {
        final users = jsonDecode(res.body) as List;
        final user = users.firstWhere(
              (u) => u['username'] == username && u['password'] == password,
          orElse: () => null,
        );
        return user;
      } else {
        return await _loginFromLocal(username, password);
      }
    } catch (e) {
      print('⚠️ API lỗi hoặc timeout → dùng local. Lỗi: $e');
      return await _loginFromLocal(username, password);
    }
  }

  Future<Map<String, dynamic>?> _loginFromLocal(String username, String password) async {
    try {
      final jsonStr = await rootBundle.loadString('assets/db.json');
      final data = jsonDecode(jsonStr) as Map<String, dynamic>;
      final users = data['users'] as List;

      final user = users.firstWhere(
            (u) => u['username'] == username && u['password'] == password,
        orElse: () => null,
      );

      return user;
    } catch (e) {
      print('Lỗi đọc user local: $e');
      return null;
    }
  }
}

