class Book {
  final int id;
  final String title;
  final String author;
  final String coverImage;

  final String description;
  final String format;
  final double rating;
  final int ratingCount;
  final int reviewCount;
  final String genres;

  final String quote1;
  final String quote2;
  final String quote3;

  final BookStatus status;
  final double progress;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.coverImage,
    required this.description,
    required this.format,
    required this.rating,
    required this.ratingCount,
    required this.reviewCount,
    required this.genres,
    required this.quote1,
    required this.quote2,
    required this.quote3,

    this.status = BookStatus.saved,
    this.progress = 0.0,
  });

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'],
      title: json['title'] ?? 'No Title',
      author: json['authors'] ?? 'Unknown',
      coverImage: json['image_url'] ?? '',

      description: json['description'] ?? '',
      format: json['format'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      ratingCount: json['rating_count'] ?? 0,
      reviewCount: json['review_count'] ?? 0,
      genres: json['genres'] ?? '',

      quote1: json['Quote1'] ?? '',
      quote2: json['Quote2'] ?? '',
      quote3: json['Quote3'] ?? '',

      progress: (json['progress'] ?? 0.0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'authors': author,
      'image_url': coverImage,
      'description': description,
      'format': format,
      'rating': rating,
      'rating_count': ratingCount,
      'review_count': reviewCount,
      'genres': genres,
      'Quote1': quote1,
      'Quote2': quote2,
      'Quote3': quote3,
      'progress': progress,
    };
  }
}

enum BookStatus { reading, saved, wantToRead }
