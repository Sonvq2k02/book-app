import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';


import '../../../../models/book.dart';
import '../../../../providers/library_provider.dart';
import '../../../../services/user_session.dart';


class BookSaveButton extends ConsumerWidget {
  final Book book;

  const BookSaveButton({
    super.key,
    required this.book,
  });


  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isSaved = ref.watch(savedBooksProvider).any((b) => b.id == book.id);
    final notifier = ref.read(savedBooksProvider.notifier);
    final messenger = ScaffoldMessenger.of(context);

    return IconButton(
      tooltip: isSaved ? 'Đã lưu' : 'Lưu vào thư viện',
      icon: Icon(
        isSaved ? Icons.favorite : Icons.favorite_border,
        size: 20,
        color: isSaved ? Colors.red : Colors.grey,
        shadows: const [Shadow(blurRadius: 3, color: Colors.black)],
      ),
      onPressed: () async {
        final isLoggedIn = await ensureLoggedIn(context);
        if (!isLoggedIn) return;

        messenger.clearSnackBars();

        if (isSaved) {
          await notifier.remove(book.id);
          _showSnack(messenger, Icons.delete, Colors.red, 'Đã xoá khỏi thư viện');
        } else {
          await notifier.add(book);
          _showSnack(messenger, Icons.favorite, Colors.pink, 'Đã lưu vào thư viện');
        }
      },
    );
  }

  void _showSnack(ScaffoldMessengerState messenger, IconData icon, Color color, String text) {
    messenger.showSnackBar(
      SnackBar(
        duration: const Duration(milliseconds: 900),
        content: Row(
          children: [
            Icon(icon, color: color),
            const SizedBox(width: 8),
            Text(text),
          ],
        ),
      ),
    );
  }
}
