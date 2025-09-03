import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import '../models/book.dart';

abstract interface class BookDataSource {
  Future<List<Book>> fetchBooks();
}

class RemoteBookDataSource implements BookDataSource {
  @override
  Future<List<Book>> fetchBooks() async {
    try {
      final res = await http
          .get(Uri.parse('http://10.0.2.2:3000/books'))
          .timeout(const Duration(seconds: 3)); // ✅ thêm timeout

      if (res.statusCode == 200) {
        final body = utf8.decode(res.bodyBytes);
        final List data = json.decode(body);
        return data.map((e) => Book.fromJson(e)).toList();
      } else {
        throw Exception('Failed to load books from remote');
      }
    } catch (e) {
      print('⚠️ Lỗi khi gọi API books: $e');
      rethrow; // để loadBooks(...) tự fallback sang local
    }
  }
}

class LocalBookDataSource implements BookDataSource {
  @override
  Future<List<Book>> fetchBooks() async {
    try {
      final String response = await rootBundle.loadString('assets/db.json');
      final jsonBody = jsonDecode(response) as Map;
      final bookList = jsonBody['books'] as List;
      List<Book> books = bookList.map((book) => Book.fromJson(book)).toList();
      return books;
    } catch (e) {
      throw Exception('Failed to load local books: $e');
    }
  }
}

Future<List<Book>> loadBooks(
  BookDataSource remote,
  BookDataSource local,
) async {
  try {
    return await remote.fetchBooks();
  } catch (_) {
    print('📦 Đang fallback sang local');
    return await local.fetchBooks();
  }
}
