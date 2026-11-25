
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/book.dart';

class FirestoreService {
  final CollectionReference<Map<String, dynamic>> booksCollection =
      FirebaseFirestore.instance.collection('books');

  // Get books in real time
  Stream<List<Book>> getBooks() {
    return booksCollection.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        final data = doc.data();

        return Book(
          id: doc.id,
          title: data['title'] ?? '',
          author: data['author'] ?? '',
          category: data['category'] ?? '',
          isAvailable: data['isAvailable'] ?? true,
          dueDate: data['dueDate'] == null
              ? null
              : (data['dueDate'] as Timestamp).toDate(),
        );
      }).toList();
    });
  }

  // Borrow or return a book
  Future<void> updateBookAvailability(
    String bookId,
    bool isAvailable, {
    DateTime? dueDate,
  }) async {
    await booksCollection.doc(bookId).update({
      'isAvailable': isAvailable,
      'dueDate': dueDate == null
          ? null
          : Timestamp.fromDate(dueDate),
    });
  }

  // Add a new book
  Future<void> addBook(Book book) async {
    await booksCollection.add({
      'title': book.title,
      'author': book.author,
      'category': book.category,
      'isAvailable': book.isAvailable,
      'dueDate': book.dueDate == null
          ? null
          : Timestamp.fromDate(book.dueDate!),
    });
  }
}
