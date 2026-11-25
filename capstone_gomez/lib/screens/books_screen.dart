
import 'package:flutter/material.dart';
import '../models/book.dart';
import '../models/borrow_record.dart';
import '../services/firestore_service.dart';

class BooksScreen extends StatefulWidget {
  final Function(BorrowRecord) onRecordAdded;

  const BooksScreen({
    super.key,
    required this.onRecordAdded,
  });

  @override
  State<BooksScreen> createState() => _BooksScreenState();
}

class _BooksScreenState extends State<BooksScreen> {
  final FirestoreService firestoreService = FirestoreService();
  String searchQuery = '';

  String formatDate(DateTime date) {
    return '${date.month}/${date.day}/${date.year}';
  }

  Future<void> borrowBook(Book book) async {
    final now = DateTime.now();
    final dueDate = now.add(const Duration(days: 7));

    try {
      await firestoreService.updateBookAvailability(
        book.id,
        false,
        dueDate: dueDate,
      );

      widget.onRecordAdded(
        BorrowRecord(
          bookTitle: book.title,
          action: 'Borrowed',
          date: now,
        ),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Book borrowed successfully!')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  Future<void> returnBook(Book book) async {
    final now = DateTime.now();

    try {
      await firestoreService.updateBookAvailability(
        book.id,
        true,
      );

      widget.onRecordAdded(
        BorrowRecord(
          bookTitle: book.title,
          action: 'Returned',
          date: now,
        ),
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Book returned successfully!')),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Collection'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(
                hintText: 'Search books or authors...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
            const SizedBox(height: 16),
            Expanded(
              child: StreamBuilder<List<Book>>(
                stream: firestoreService.getBooks(),
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    return Center(
                      child: Text('Error loading books: ${snapshot.error}'),
                    );
                  }

                  if (!snapshot.hasData) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  final filteredBooks = snapshot.data!.where((book) {
                    return book.title.toLowerCase().contains(
                          searchQuery.toLowerCase(),
                        ) ||
                        book.author.toLowerCase().contains(
                          searchQuery.toLowerCase(),
                        );
                  }).toList();

                  if (filteredBooks.isEmpty) {
                    return const Center(child: Text('No books found.'));
                  }

                  return ListView.builder(
                    itemCount: filteredBooks.length,
                    itemBuilder: (context, index) {
                      final book = filteredBooks[index];

                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: Padding(
                          padding: const EdgeInsets.all(8),
                          child: Column(
                            children: [
                              ListTile(
                                leading: const Icon(
                                  Icons.menu_book,
                                  size: 35,
                                  color: Colors.blue,
                                ),
                                title: Text(
                                  book.title,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                subtitle: Text(
                                  '${book.author}\n${book.category}',
                                ),
                                isThreeLine: true,
                                trailing: Text(
                                  book.isAvailable ? 'Available' : 'Borrowed',
                                  style: TextStyle(
                                    color: book.isAvailable
                                        ? Colors.green
                                        : Colors.red,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              if (!book.isAvailable && book.dueDate != null)
                                Padding(
                                  padding: const EdgeInsets.all(8),
                                  child: Text(
                                    'Due Date: ${formatDate(book.dueDate!)}',
                                  ),
                                ),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: book.isAvailable
                                      ? () => borrowBook(book)
                                      : () => returnBook(book),
                                  child: Text(
                                    book.isAvailable
                                        ? 'Borrow Book'
                                        : 'Return Book',
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
