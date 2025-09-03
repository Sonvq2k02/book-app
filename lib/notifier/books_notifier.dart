import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/book.dart';
import '../repositories/book_repository.dart';


class BooksNotifier extends StateNotifier<AsyncValue<List<Book>>> {
  final BookRepository repository;

  BooksNotifier(this.repository) : super(const AsyncValue.loading()) {
    _loadBooks();
  }

  Future<void> _loadBooks() async {
    try {
      final books = await repository.getBooks();
      state = AsyncValue.data(books);
    } catch (e, st) {
      state = AsyncValue.error(e, st);
    }
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    await _loadBooks();
  }

  Future<void> addBook(Book book) async {
    final current = state.value ?? [];
    state = AsyncValue.data([...current, book]);
  }

  Future<void> removeBook(String id) async {
    final current = state.value ?? [];
    state = AsyncValue.data(current.where((b) => b.id != id).toList());
  }

  Future<void> updateBook(Book updatedBook) async {
    final current = state.value ?? [];
    final updatedList = current.map((book) {
      return book.id == updatedBook.id ? updatedBook : book;
    }).toList();
    state = AsyncValue.data(updatedList);
  }
}
