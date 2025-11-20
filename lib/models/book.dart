class Book {
  final int? id;
  final String title;
  final String authors;
  final String publishers;
  final String date;
  final String isbn;
  final String? category;
  final String? description;
  final double avgRating;
  final int reviewCount;

  Book({
    this.id,
    required this.title,
    required this.authors,
    required this.publishers,
    required this.date,
    required this.isbn,
    this.category,
    this.description,
    this.avgRating = 0.0,
    this.reviewCount = 0,
  });

  // Convert JSON to Book object
  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'],
      title: json['title'] ?? '',
      authors: json['authors'] ?? json['author'] ?? '',
      publishers: json['publishers'] ?? '',
      date: json['date'] ?? json['publishedYear']?.toString() ?? '',
      isbn: json['isbn'] ?? '',
      category: json['category'],
      description: json['description'],
      avgRating: (json['avgRating'] ?? 0.0).toDouble(),
      reviewCount: json['reviewCount'] ?? 0,
    );
  }

  // Convert Book object to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'authors': authors,
      'publishers': publishers,
      'date': date,
      'isbn': isbn,
      'category': category,
      'description': description,
      'avgRating': avgRating,
      'reviewCount': reviewCount,
    };
  }

  // Create a copy with updated fields
  Book copyWith({
    int? id,
    String? title,
    String? authors,
    String? publishers,
    String? date,
    String? isbn,
    String? category,
    String? description,
    double? avgRating,
    int? reviewCount,
  }) {
    return Book(
      id: id ?? this.id,
      title: title ?? this.title,
      authors: authors ?? this.authors,
      publishers: publishers ?? this.publishers,
      date: date ?? this.date,
      isbn: isbn ?? this.isbn,
      category: category ?? this.category,
      description: description ?? this.description,
      avgRating: avgRating ?? this.avgRating,
      reviewCount: reviewCount ?? this.reviewCount,
    );
  }
}
