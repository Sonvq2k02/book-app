import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/book.dart';
import '../services/user_session.dart';
import '../source/library_source.dart';


final savedBooksProvider = StateNotifierProvider<SavedBooksNotifier, List<Book>>(
      (ref) => SavedBooksNotifier()..load(),
);

class SavedBooksNotifier extends StateNotifier<List<Book>> {
  SavedBooksNotifier() : super([]);

  String? _userId;


  Future<void> load() async {
    _userId = await UserSession.userId;
    if (_userId == null) {
      state = [];
      return;
    }
    state = await LibrarySource.loadBooks(_userId!);
  }


  Future<void> add(Book book) async {
    _userId ??= await UserSession.userId;
    if (_userId == null) return;
    await LibrarySource.saveBook(_userId!, book);
    await load();
  }


  Future<void> remove(int bookId) async {
    _userId ??= await UserSession.userId;
    if (_userId == null) return;
    await LibrarySource.removeBook(_userId!, bookId);
    await load();
  }


  bool isSaved(int bookId) {
    return state.any((b) => b.id == bookId);
  }
}

/// Tabs lọc sách
enum LibraryTab { all, reading, wantToRead }

/// Tab hiện tại đang chọn
final selectedLibraryTabProvider = StateProvider<LibraryTab>((ref) => LibraryTab.all);

/// Lọc danh sách sách theo tab
final filteredBooksProvider = Provider<List<Book>>((ref) {
  final tab = ref.watch(selectedLibraryTabProvider);
  final allBooks = ref.watch(savedBooksProvider);

  switch (tab) {
    case LibraryTab.reading:
      return allBooks.where((b) => b.progress > 0.0).toList();
    case LibraryTab.wantToRead:
      return allBooks.where((b) => b.progress == 0.0).toList();
    case LibraryTab.all:
    default:
      return allBooks;
  }
});

final currentUserIdProvider = FutureProvider<String?>((ref) async {
  return await UserSession.userId;
});