/// Data shared by any book, whatever its source.
class Book {
  final String id;
  final String title;
  final String author;
  final int? year;
  final int? coverId;

  const Book({
    required this.id,
    required this.title,
    required this.author,
    this.year,
    this.coverId,
  });

  String? get coverUrl => coverId == null
      ? null
      : 'https://covers.openlibrary.org/b/id/$coverId-M.jpg';

  String get subtitle => year == null ? author : '$author ($year)';

  factory Book.fromApi(Map<String, dynamic> json) {
    final authors = json['author_name'] as List<dynamic>?;
    return Book(
      id: json['key'] as String,
      title: json['title'] as String? ?? 'بدون عنوان',
      author: authors?.join('، ') ?? 'مؤلف غير معروف',
      year: json['first_publish_year'] as int?,
      coverId: json['cover_i'] as int?,
    );
  }
}

/// A book stored in the reading list (inherits from Book).
class SavedBook extends Book {
  final bool isRead;

  const SavedBook({
    required super.id,
    required super.title,
    required super.author,
    super.year,
    super.coverId,
    this.isRead = false,
  });

  factory SavedBook.fromBook(Book b) => SavedBook(
      id: b.id,
      title: b.title,
      author: b.author,
      year: b.year,
      coverId: b.coverId);

  factory SavedBook.fromMap(Map<String, Object?> m) => SavedBook(
      id: m['id'] as String,
      title: m['title'] as String,
      author: m['author'] as String,
      year: m['year'] as int?,
      coverId: m['cover_id'] as int?,
      isRead: m['is_read'] == 1);

  Map<String, Object?> toMap() => {
        'id': id,
        'title': title,
        'author': author,
        'year': year,
        'cover_id': coverId,
        'is_read': isRead ? 1 : 0,
      };

  // Polymorphism: a saved book also shows its reading status.
  @override
  String get subtitle => '${super.subtitle}\n${isRead ? "مقروء" : "لم يُقرأ"}';
}
