import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/book.dart';

class LibrarySource {
  static Future<List<Book>> loadBooks(String userId) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = prefs.getString('savedBooks_$userId');
    if (jsonStr == null) return [];

    final List data = jsonDecode(jsonStr);
    return data.map((e) => Book.fromJson(e)).toList();
  }

  static Future<void> saveBook(String userId, Book book) async {
    final prefs = await SharedPreferences.getInstance();
    final books = await loadBooks(userId);

    if (books.any((b) => b.id == book.id)) return;

    books.add(book);
    await prefs.setString('savedBooks_$userId', jsonEncode(books));
  }

  static Future<void> removeBook(String userId, int bookId) async {
    final prefs = await SharedPreferences.getInstance();
    final books = await loadBooks(userId);
    books.removeWhere((b) => b.id == bookId);
    await prefs.setString('savedBooks_$userId', jsonEncode(books));
  }

  static Future<bool> isSaved(String userId, int bookId) async {
    final books = await loadBooks(userId);
    return books.any((b) => b.id == bookId);
  }
}
