class Chapter {
  final String title;
  final String content;

  Chapter({required this.title, required this.content});

  factory Chapter.fromJson(Map<String, dynamic> json) {
    return Chapter(
      title: json['title'] ?? 'Chưa có tiêu đề',
      content: json['content'] ?? 'Chưa có nội dung',
    );
  }
}
