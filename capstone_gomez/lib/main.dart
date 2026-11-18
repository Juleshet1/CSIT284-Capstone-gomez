
import 'package:flutter/material.dart';
import 'data/dummy_books.dart';
import 'models/book.dart';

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

  @override
  Widget build(BuildContext context) {

    // Filter books based on search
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
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              'Available Books',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            // Search bar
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

            // Book list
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

                          child: ListTile(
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

                            isThreeLine: true,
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
