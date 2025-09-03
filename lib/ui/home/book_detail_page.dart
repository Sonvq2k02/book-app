
import 'package:book_app/repositories/chapter_repository.dart';
import 'package:book_app/ui/home/sections/button/book_save_button.dart';

import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import '../../models/book.dart';
import '../../models/chapter.dart';
import '../../pages/chapter_reader_page.dart';

class BookDetailPage extends StatefulWidget {
  final Book book;

  const BookDetailPage({super.key, required this.book});

  @override
  State<BookDetailPage> createState() => _BookDetailPageState();
}

class _BookDetailPageState extends State<BookDetailPage> {
  List<Chapter> chapters = [];

  @override
  void initState() {
    super.initState();
    loadChapters();
  }

  Future<void> loadChapters() async {
    try {
      final loaded = await ChapterRepository.fetchChapters(widget.book.id);
      if (!mounted) return;

      setState(() {
        chapters = loaded;
      });
    } catch (e) {
      print('Lỗi khi tải chương: $e');
      if (!mounted) return;
      setState(() => chapters = []);
    }
  }


  @override
  Widget build(BuildContext context) {
    final book = widget.book;
    final isTablet = MediaQuery.of(context).size.width > 600;

    return Scaffold(
      appBar: AppBar(
        title: Text(book.title),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 8, top: 4),
            child: BookSaveButton(book: book),
          ),
        ],


      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: isTablet ? 48 : 16,
          vertical: 24,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Ảnh bìa
            Center(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(
                      book.coverImage,
                      height: isTablet ? 350 : 250,
                      fit: BoxFit.cover,
                      errorBuilder:
                          (ctx, e, st) => Image.asset(
                            'assets/images/anh_bia_loi.jpg',
                            height: isTablet ? 350 : 250,
                            fit: BoxFit.cover,
                          ),
                    ),
                  ),
                  // Positioned(
                  //   top: 16,
                  //   right: 16,
                  //   child: Container(
                  //     decoration: BoxDecoration(
                  //       color: Colors.black.withOpacity(0.3),
                  //       shape: BoxShape.circle,
                  //     ),
                  //     child: BookSaveButton(book: book),
                  //   ),
                  // ),
                ],
              ),

            ),

            const SizedBox(height: 20),

            // Tên sách và tác giả
            Text(
              book.title,
              style: TextStyle(
                fontSize: isTablet ? 26 : 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              'Tác giả: ${book.author}',
              style: TextStyle(
                fontSize: isTablet ? 18 : 16,
                fontStyle: FontStyle.italic,
              ),
            ),

            const SizedBox(height: 16),

            // Thể loại
            Wrap(
              spacing: 10,
              runSpacing: 6,
              children: book.genres
                  .split(',')
                  .map((genre) => _infoChip(Icons.category, genre.trim()))
                  .toList(),
            ),

            const SizedBox(height: 20),

            // Đánh giá
            Row(
              children: [
                const Icon(Icons.star, color: Colors.amber),
                const SizedBox(width: 6),
                Text('${book.rating} / 5.0'),
                const SizedBox(width: 12),
                Text('(${book.ratingCount} lượt đánh giá)'),

              ],
            ),

            const Divider(height: 32),

            // Mô tả
            Text('Mô tả', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Text(
              book.description,
              textAlign: TextAlign.justify,
              style: const TextStyle(fontSize: 15),
            ),

            const Divider(height: 32),

            // Danh sách chương
            Text(
              'Danh sách chương',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),

            SizedBox(
              height: MediaQuery.of(context).size.height * (isTablet ? 0.5 : 0.4),

              child: ListView.builder(
                itemCount: chapters.length,
                itemBuilder: (context, index) {
                  final chapter = chapters[index];
                  return ListTile(
                    title: Text(chapter.title),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ChapterReaderPage(
                            chapters: chapters,
                            currentIndex: index,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),

            const Divider(height: 32),

            // Trích dẫn
            Text(
              '💬 Trích dẫn nổi bật:',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            if (book.quote1.isNotEmpty) _quoteWidget(book.quote1),
            if (book.quote2.isNotEmpty) _quoteWidget(book.quote2),
            if (book.quote3.isNotEmpty) _quoteWidget(book.quote3),
          ],
        ),
      ),
    );
  }

  Widget _infoChip(IconData icon, String label) {
    return Chip(
      //avatar: Icon(icon, size: 18),
      label: Text(label),
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    );
  }

  Widget _quoteWidget(String quote) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          const Icon(Icons.format_quote, size: 20, color: Colors.grey),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '"$quote"',
              style: const TextStyle(fontStyle: FontStyle.italic),
            ),
          ),
        ],
      ),
    );
  }
}
