import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/services.dart' show rootBundle;
import '../models/chapter.dart';

abstract interface class BookDataSource {
  Future<List<Chapter>> fetchChapters();
}

class RemoteChapterSource {
  static Future<List<Chapter>> fetchChapters(int bookId) async {
    final url = Uri.parse('http://10.0.2.2:3000/chapters?bookId=$bookId');
    final res = await http.get(url).timeout(const Duration(milliseconds: 10));

    final response = await http.get(url);
    if (response.statusCode == 200) {
      final List data = jsonDecode(response.body);
      print('✅ [Remote] Tải được ${data.length} chương từ API');
      return data.map((e) => Chapter.fromJson(e)).toList();
    } else {
      print('❌ [Remote] API trả về status ${response.statusCode}');
      throw Exception('API lỗi');
    }
  }
}

class LocalChapterSource {
  static Future<List<Chapter>> fetchChapters(int bookId) async {
    print('📂 [Local] Đọc chương từ assets/db.json cho bookId = $bookId');

    final jsonString = await rootBundle.loadString('assets/db.json');
    final Map<String, dynamic> jsonMap = jsonDecode(jsonString);
    final List<dynamic> localData = jsonMap['chapters'] ?? [];

    final filtered = localData.where((e) => e['bookId'] == bookId).toList();
    print('✅ [Local] Tìm thấy ${filtered.length} chương');

    return filtered.map((e) => Chapter.fromJson(e)).toList();
  }
}

Future<List<Chapter>> loadChapter(int bookId) async {
  try {
    return await RemoteChapterSource.fetchChapters(bookId);
  } catch (_) {
    print('📦 Đang fallback sang local');
    return await LocalChapterSource.fetchChapters(bookId);
  }
}
