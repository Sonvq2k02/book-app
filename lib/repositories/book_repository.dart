import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../models/book.dart';
import '../source/book_source.dart';

/// Class BookRepository
class BookRepository {
  final BookDataSource remote;
  final BookDataSource local;

  BookRepository({required this.remote, required this.local});

  Future<List<Book>> getBooks() async {
    try {
      return await remote.fetchBooks();
    } catch (_) {
      return await local.fetchBooks();
    }
  }
}

/// Provider khởi tạo repository
final bookRepositoryProvider = Provider<BookRepository>((ref) {
  return BookRepository(
    remote: RemoteBookDataSource(),
    local: LocalBookDataSource(),
  );
});

/// Provider lấy danh sách sách từ repository
final booksProvider = FutureProvider<List<Book>>((ref) async {
  final repo = ref.watch(bookRepositoryProvider);
  return repo.getBooks();
});

