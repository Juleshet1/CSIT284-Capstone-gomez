
import 'package:flutter/material.dart';
import '../models/book.dart';
import '../services/firestore_service.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final FirestoreService firestoreService = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Borrowing Tracker'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: StreamBuilder<List<Book>>(
        stream: firestoreService.getBooks(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(
              child: Text('Error: ${snapshot.error}'),
            );
          }

          if (!snapshot.hasData) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          final books = snapshot.data!;
          final totalBooks = books.length;
          final availableBooks =
              books.where((book) => book.isAvailable).length;
          final borrowedBooks = totalBooks - availableBooks;

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Welcome!',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Manage your library books and borrowing activities.',
                  style: TextStyle(color: Colors.grey),
                ),
                const SizedBox(height: 25),

                const Text(
                  'Library Overview',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),

                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.4,
                  children: [
                    _statCard(
                      'Total Books',
                      totalBooks.toString(),
                      Icons.menu_book,
                      Colors.blue,
                    ),
                    _statCard(
                      'Available',
                      availableBooks.toString(),
                      Icons.check_circle,
                      Colors.green,
                    ),
                    _statCard(
                      'Borrowed',
                      borrowedBooks.toString(),
                      Icons.bookmark,
                      Colors.orange,
                    ),
                    _statCard(
                      'Unavailable',
                      borrowedBooks.toString(),
                      Icons.block,
                      Colors.red,
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                const Text(
                  'Quick Information',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),

                Card(
                  child: ListTile(
                    leading: const Icon(
                      Icons.library_books,
                      color: Colors.blue,
                    ),
                    title: const Text('Book Collection'),
                    subtitle: const Text(
                      'Browse and manage library books.',
                    ),
                  ),
                ),

                Card(
                  child: ListTile(
                    leading: const Icon(
                      Icons.history,
                      color: Colors.orange,
                    ),
                    title: const Text('Borrowing History'),
                    subtitle: const Text(
                      'Keep track of borrowed and returned books.',
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _statCard(
    String title,
    String count,
    IconData icon,
    Color color,
  ) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 30),
            const SizedBox(height: 8),
            Text(
              count,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              title,
              style: const TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
