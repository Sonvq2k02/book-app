import 'package:flutter/material.dart';
import '../../../models/book.dart';
import 'book_item_tile.dart';


class HomeSection extends StatelessWidget {
  final String title;
  final List<Book> books;

  const HomeSection({super.key, required this.title, required this.books});

  @override
  Widget build(BuildContext context) {
    if (books.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            title,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
        ),
        SizedBox(
          height: 220,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: books.length,
            itemBuilder: (_, index) {
              return BookItemTile(book: books[index]);
            },
          ),
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}
