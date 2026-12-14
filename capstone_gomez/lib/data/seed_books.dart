import 'package:cloud_firestore/cloud_firestore.dart';

import '../services/firestore_service.dart';
import 'dummy_books.dart';

Future<void> seedBooksIfEmpty() async {
  final snapshot =
      await FirebaseFirestore.instance.collection('books').limit(1).get();
  if (snapshot.docs.isNotEmpty) return;

  final service = FirestoreService();
  for (final book in dummyBooks) {
    await service.addBook(book);
  }
}