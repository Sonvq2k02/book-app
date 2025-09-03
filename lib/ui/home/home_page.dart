import 'package:book_app/ui/home/sections/button/theme_toggle_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/books_provider.dart';
import '../../providers/library_provider.dart';
import 'sections/home_section.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final booksAsync = ref.watch(booksProvider);
    final savedBooks = ref.watch(savedBooksProvider);
    final userIdAsync = ref.watch(currentUserIdProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Danh sách truyện'),
        actions: const [
          ThemeToggleButton(), // 👈 Thêm nút chuyển chế độ tại đây
        ],
      ),

      body: booksAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Lỗi: $err')),
        data: (allBooks) {
          return userIdAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('Lỗi tải user: $e')),
            data: (userId) {
              final readingBooks = savedBooks.where((b) => b.progress > 0).toList();

              return SingleChildScrollView(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    HomeSection(
                      title: '🔥 Top Truyện',
                      books: allBooks.take(10).toList(),
                    ),
                    HomeSection(
                      title: '✨ Đề xuất',
                      books: allBooks.reversed.take(10).toList(),
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
