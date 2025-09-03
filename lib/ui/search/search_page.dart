import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/books_provider.dart';
import '../home/book_detail_page.dart';


class SearchPage extends ConsumerStatefulWidget {
  const SearchPage({super.key});

  @override
  ConsumerState<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends ConsumerState<SearchPage> {
  final TextEditingController _searchController = TextEditingController();


  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    setState(() {}); // Trigger rebuild to re-filter
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final booksAsync = ref.watch(booksProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Tìm kiếm truyện')),
      body: booksAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Lỗi: $e')),
        data: (books) {
          final query = _searchController.text.toLowerCase();

          final filteredBooks = query.isEmpty
              ? []
              : books.where((book) {
            final title = book.title.toLowerCase();
            final author = book.author.toLowerCase();
            return title.contains(query) || author.contains(query);
          }).toList();

          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(12),
                child: TextField(
                  controller: _searchController,
                  decoration: InputDecoration(
                    labelText: 'Nhập tên truyện hoặc tác giả',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              if (query.isEmpty)
                const Expanded(
                  child: Center(child: Text('Nhập từ khóa để tìm kiếm')),
                )
              else if (filteredBooks.isEmpty)
                const Expanded(
                  child: Center(child: Text('Không tìm thấy truyện nào')),
                )
              else
                Expanded(
                  child: ListView.builder(
                    itemCount: filteredBooks.length,
                    itemBuilder: (context, index) {
                      final book = filteredBooks[index];
                      return ListTile(
                        leading: Image.network(
                          book.coverImage,
                          width: 50,
                          errorBuilder: (ctx, e, st) =>
                              Image.asset('assets/images/mucsicload.png', width: 50),
                        ),
                        title: Text(book.title),
                        subtitle: Text(book.author),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => BookDetailPage(book: book),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}
