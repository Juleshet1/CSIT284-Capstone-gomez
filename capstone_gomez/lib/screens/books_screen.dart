import 'package:flutter/material.dart';
import '../models/book.dart';
import '../models/borrow_record.dart';
import '../services/firestore_service.dart';
import '../theme/app_theme.dart';
import '../widgets/content_width.dart';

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
      ),
      body: ContentWidth(
        maxWidth: 720,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              TextField(
                decoration: const InputDecoration(
                  hintText: 'Search books or authors...',
                  prefixIcon: Icon(Icons.search),
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12, vertical: 12),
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

                    final query = searchQuery.toLowerCase();
                    final filteredBooks = snapshot.data!.where((book) {
                      return book.title.toLowerCase().contains(query) ||
                          book.author.toLowerCase().contains(query);
                    }).toList();

                    if (filteredBooks.isEmpty) {
                      return const Center(child: Text('No books found.'));
                    }

                    return ListView.builder(
                      itemCount: filteredBooks.length,
                      itemBuilder: (context, index) {
                        final book = filteredBooks[index];

                        return _BookCard(
                          book: book,
                          dueText: book.dueDate == null
                              ? null
                              : 'Due ${formatDate(book.dueDate!)}',
                          onBorrow: () => borrowBook(book),
                          onReturn: () => returnBook(book),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BookCard extends StatelessWidget {
  final Book book;
  final String? dueText;
  final VoidCallback onBorrow;
  final VoidCallback onReturn;

  const _BookCard({
    required this.book,
    required this.dueText,
    required this.onBorrow,
    required this.onReturn,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: AppColors.sageLight,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.menu_book_rounded,
                    color: AppColors.forest,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        book.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          color: AppColors.ink,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        book.author,
                        style: const TextStyle(color: AppColors.inkSoft),
                      ),
                      if (book.category.isNotEmpty)
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Text(
                            book.category,
                            style: const TextStyle(
                              fontSize: 12,
                              color: AppColors.inkSoft,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                _StatusPill(available: book.isAvailable),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                if (!book.isAvailable && dueText != null)
                  Expanded(
                    child: Row(
                      children: [
                        const Icon(
                          Icons.event,
                          size: 16,
                          color: AppColors.orangeDark,
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            dueText!,
                            style: const TextStyle(
                              fontSize: 13,
                              color: AppColors.orangeDark,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                else
                  const Spacer(),
                if (book.isAvailable)
                  FilledButton.icon(
                    onPressed: onBorrow,
                    icon: const Icon(Icons.bookmark_add_outlined, size: 18),
                    label: const Text('Borrow'),
                  )
                else
                  OutlinedButton.icon(
                    onPressed: onReturn,
                    icon: const Icon(Icons.assignment_return_outlined,
                        size: 18),
                    label: const Text('Return'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusPill extends StatelessWidget {
  final bool available;

  const _StatusPill({required this.available});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: available ? AppColors.sageLight : AppColors.orangeLight,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        available ? 'Available' : 'Borrowed',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: available ? AppColors.forest : AppColors.orangeDark,
        ),
      ),
    );
  }
}