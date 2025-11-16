class Book {
  final String id;
  final String title;
  final String author;
  final String? fileUrl;
  final String? fileName;
  Book({
    required this.id,
    required this.title,
    required this.author,
    this.fileUrl,
    this.fileName,
  });
  factory Book.fromMap(Map<String, dynamic> m, String id) => Book(
        id: id,
        title: m['title'] ?? '',
        author: m['author'] ?? '',
        fileUrl: m['fileUrl'],
        fileName: m['fileName'],
      );
  Map<String, dynamic> toMap() => {
        'title': title,
        'author': author,
        'fileUrl': fileUrl,
        'fileName': fileName,
      };
}
