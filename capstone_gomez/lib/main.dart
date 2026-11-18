
import 'package:flutter/material.dart';
import 'data/dummy_books.dart';
import 'models/book.dart';
import 'models/borrow_record.dart';

void main() {
  runApp(const BookBorrowingApp());
}

class BookBorrowingApp extends StatelessWidget {
  const BookBorrowingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Book Borrowing Tracker',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String searchQuery = '';

  List<BorrowRecord> borrowingHistory = [];

  void borrowBook(Book book) {
    setState(() {
      book.isAvailable = false;
      book.dueDate = DateTime.now().add(
        const Duration(days: 7),
      );

      borrowingHistory.add(
        BorrowRecord(
          bookTitle: book.title,
          action: 'Borrowed',
          date: DateTime.now(),
        ),
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Book borrowed successfully!'),
      ),
    );
  }

  void returnBook(Book book) {
    setState(() {
      book.isAvailable = true;
      book.dueDate = null;

      borrowingHistory.add(
        BorrowRecord(
          bookTitle: book.title,
          action: 'Returned',
          date: DateTime.now(),
        ),
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Book returned successfully!'),
      ),
    );
  }

  String formatDate(DateTime date) {
    return '${date.month}/${date.day}/${date.year}';
  }

  void showHistory() {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SizedBox(
          height: 400,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Borrowing History',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),
                Expanded(
                  child: borrowingHistory.isEmpty
                      ? const Center(
                          child: Text('No history yet.'),
                        )
                      : ListView.builder(
                          itemCount: borrowingHistory.length,
                          itemBuilder: (context, index) {
                            final record =
                                borrowingHistory[index];

                            return ListTile(
                              title: Text(record.bookTitle),
                              subtitle: Text(
                                formatDate(record.date),
                              ),
                              trailing: Text(
                                record.action,
                                style: TextStyle(
                                  color: record.action == 'Borrowed'
                                      ? Colors.orange
                                      : Colors.green,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    List<Book> filteredBooks = dummyBooks.where((book) {
      return book.title.toLowerCase().contains(
            searchQuery.toLowerCase(),
          ) ||
          book.author.toLowerCase().contains(
            searchQuery.toLowerCase(),
          );
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Borrowing Tracker'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: showHistory,
            icon: const Icon(Icons.history),
            tooltip: 'Borrowing History',
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Book Collection',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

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

            const SizedBox(height: 20),

            Expanded(
              child: filteredBooks.isEmpty
                  ? const Center(
                      child: Text('No books found.'),
                    )
                  : ListView.builder(
                      itemCount: filteredBooks.length,
                      itemBuilder: (context, index) {
                        final book = filteredBooks[index];

                        return Card(
                          margin: const EdgeInsets.only(
                            bottom: 12,
                          ),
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
                                    book.isAvailable
                                        ? 'Available'
                                        : 'Borrowed',
                                    style: TextStyle(
                                      color: book.isAvailable
                                          ? Colors.green
                                          : Colors.red,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),

                                if (!book.isAvailable &&
                                    book.dueDate != null)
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
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
