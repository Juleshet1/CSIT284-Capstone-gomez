
class Book {
  final String id;
  final String title;
  final String author;
  final String category;
  bool isAvailable;
  DateTime? dueDate;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    required this.isAvailable,
    this.dueDate,
  });
}
