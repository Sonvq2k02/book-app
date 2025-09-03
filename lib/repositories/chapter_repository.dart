import '../models/chapter.dart';
import '../source/chapter_source.dart';

class ChapterRepository {
  static Future<List<Chapter>> fetchChapters(int bookId) async {
    try {
      return await RemoteChapterSource.fetchChapters(bookId);
    } catch (_) {
      print('📦 Fallback sang local');
      return await LocalChapterSource.fetchChapters(bookId);
    }
  }
}
