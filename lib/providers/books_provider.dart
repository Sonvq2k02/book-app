import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../repositories/book_repository.dart';
import '../notifier/books_notifier.dart';
import '../models/book.dart';


final booksProvider = StateNotifierProvider<BooksNotifier, AsyncValue<List<Book>>>(
      (ref) => BooksNotifier(ref.watch(bookRepositoryProvider)),
);

