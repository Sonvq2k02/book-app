import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../home/book_detail_page.dart';
import '../../providers/library_provider.dart';

class LibraryPage extends ConsumerWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final books = ref.watch(filteredBooksProvider); // ✅ không cần userId
    final selectedTab = ref.watch(selectedLibraryTabProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Thư viện của bạn')),
      body: Column(
        children: [
          const SizedBox(height: 12),
          _buildTabSelector(context, ref, selectedTab),
          const SizedBox(height: 16),
          Expanded(child: _buildBookList(context, books, ref)),
        ],
      ),
    );
  }

  Widget _buildBookList(BuildContext context, List books, WidgetRef ref) {
    if (books.isEmpty) {
      return const Center(child: Text('Không có sách nào.'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(12),

      itemCount: books.length,
      itemBuilder: (context, index) {
        final book = books[index];


        return Card(
          color: Theme.of(context).cardColor,
          margin: const EdgeInsets.only(bottom: 12),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 2,
          child: ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                book.coverImage,
                width: 50,
                height: 70,
                fit: BoxFit.cover,
                errorBuilder: (ctx, e, st) => Image.asset(
                  'assets/img/anh_bia_loi.jpg',
                  width: 50,
                  height: 70,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            title: Text(
              book.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              book.author,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: Colors.grey[600]),
            ),
            trailing: IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () async {
                final messenger = ScaffoldMessenger.of(context);
                messenger.clearSnackBars();

                await ref.read(savedBooksProvider.notifier).remove(book.id);

                messenger.showSnackBar(
                  const SnackBar(
                    content: Row(
                      children: [
                        Icon(Icons.delete_outline, color: Colors.red),
                        SizedBox(width: 8),
                        Text('Đã xoá khỏi thư viện'),
                      ],
                    ),
                    duration: Duration(milliseconds: 800),
                  ),
                );
              },
            ),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BookDetailPage(book: book),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildTabSelector(BuildContext context, WidgetRef ref, LibraryTab selectedTab) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return ToggleButtons(
      isSelected: [
        selectedTab == LibraryTab.all,
        selectedTab == LibraryTab.reading,
        selectedTab == LibraryTab.wantToRead,
      ],
      onPressed: (index) {
        ref.read(selectedLibraryTabProvider.notifier).state = LibraryTab.values[index];
      },
      borderRadius: BorderRadius.circular(8),
      selectedColor: isDark ? Colors.black : Colors.white, // chữ khi được chọn
      fillColor: isDark ? Colors.white : Theme.of(context).primaryColor, // nền khi được chọn
      color: isDark ? Colors.white70 : Colors.black87, // chữ mặc định
      borderColor: isDark ? Colors.white38 : Colors.black26, // viền nút
      selectedBorderColor: isDark ? Colors.white : Theme.of(context).primaryColor,

      children: const [
        Padding(padding: EdgeInsets.symmetric(horizontal: 12), child: Text("Tất cả")),
        Padding(padding: EdgeInsets.symmetric(horizontal: 12), child: Text("Đang đọc")),
        Padding(padding: EdgeInsets.symmetric(horizontal: 12), child: Text("Yêu thích")),
      ],
    );
  }

}
