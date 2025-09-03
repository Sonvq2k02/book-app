import 'package:flutter/material.dart';
import '../models/chapter.dart';

class ChapterReaderPage extends StatefulWidget {
  final List<Chapter> chapters;
  final int currentIndex;


  const ChapterReaderPage({
    super.key,
    required this.chapters,
    required this.currentIndex,
  });

  @override
  State<ChapterReaderPage> createState() => _ChapterReaderPageState();
}

class _ChapterReaderPageState extends State<ChapterReaderPage> {
  late int _currentIndex;
  bool _isDarkMode = false;

  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.currentIndex;
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();

  }

  void _goToChapter(int index) {
    setState(() => _currentIndex = index);
    _scrollController.jumpTo(0); // Cuộn về đầu
  }

  void _nextChapter() {
    if (_currentIndex < widget.chapters.length - 1) {
      _goToChapter(_currentIndex + 1);
    }
  }

  void _previousChapter() {
    if (_currentIndex > 0) {
      _goToChapter(_currentIndex - 1);
    }
  }


  void _toggleTheme() {
    setState(() {
      _isDarkMode = !_isDarkMode;
    });
  }

  @override
  Widget build(BuildContext context) {
    final chapter = widget.chapters[_currentIndex];
    final totalChapters = widget.chapters.length;
    final textColor = _isDarkMode ? Colors.white : Colors.black;
    final backgroundColor = _isDarkMode ? Colors.black : Colors.white;

    return Scaffold(
      appBar: AppBar(
        title: Text(chapter.title),
        actions: [
          IconButton(
            tooltip: 'Chuyển chế độ đọc',
            icon: Icon(_isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: _toggleTheme,
          ),
          IconButton(
            tooltip: 'Quay lại danh sách chương',
            icon: const Icon(Icons.list),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      backgroundColor: backgroundColor,
      body: SingleChildScrollView(
        controller: _scrollController,
        padding: const EdgeInsets.all(24),
        child:
        Text(
          chapter.content,
          style: TextStyle(fontSize: 18, height: 1.6, color: textColor),
          textAlign: TextAlign.justify,
        ),
      ),

      bottomNavigationBar: BottomAppBar(
        color: Theme.of(context).scaffoldBackgroundColor,
        elevation: 8,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TextButton.icon(
                icon: const Icon(Icons.arrow_back),
                label: const Text("Trước"),
                onPressed: _currentIndex > 0 ? _previousChapter : null,
              ),
              Text(
                'Chương ${_currentIndex + 1} / $totalChapters',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              TextButton.icon(
                icon: const Icon(Icons.arrow_forward),
                label: const Text("Sau"),
                onPressed:
                    _currentIndex < totalChapters - 1 ? _nextChapter : null,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
