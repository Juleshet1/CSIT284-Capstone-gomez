import 'package:flutter/material.dart';
import '../models/book.dart';
import '../services/auth_service.dart';
import '../services/firestore_service.dart';
import '../theme/app_theme.dart';
import '../widgets/content_width.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final FirestoreService firestoreService = FirestoreService();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Borrowing Tracker'),
        actions: [
          IconButton(
            tooltip: 'Sign out',
            icon: const Icon(Icons.logout),
            onPressed: () => AuthService().signOut(),
          ),
        ],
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
            child: ContentWidth(
              maxWidth: 900,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _welcomeBanner(),
                    const SizedBox(height: 22),
                    const Text(
                      'Library Overview',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 10),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        const spacing = 10.0;
                        final columns = constraints.maxWidth >= 560 ? 4 : 2;
                        final tileWidth =
                            (constraints.maxWidth - spacing * (columns - 1)) /
                                columns;

                        Widget tile(String title, int count, IconData icon,
                            bool accent) {
                          return SizedBox(
                            width: tileWidth,
                            child: _statTile(title, count, icon, accent),
                          );
                        }

                        return Wrap(
                          spacing: spacing,
                          runSpacing: spacing,
                          children: [
                            tile('Total', totalBooks, Icons.menu_book, false),
                            tile('Available', availableBooks,
                                Icons.check_circle_outline, false),
                            tile('Borrowed', borrowedBooks,
                                Icons.bookmark_border, true),
                            tile('Unavailable', borrowedBooks,
                                Icons.block, true),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 22),
                    const Text(
                      'Quick Information',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.ink,
                      ),
                    ),
                    const SizedBox(height: 10),
                    _infoCard(
                      Icons.library_books,
                      'Book Collection',
                      'Browse and manage library books.',
                      false,
                    ),
                    const SizedBox(height: 10),
                    _infoCard(
                      Icons.history,
                      'Borrowing History',
                      'Keep track of borrowed and returned books.',
                      true,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _welcomeBanner() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.forest,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Welcome!',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppColors.cream,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Manage your library books and borrowing activities.',
                  style: TextStyle(color: AppColors.sageLight),
                ),
              ],
            ),
          ),
          SizedBox(width: 12),
          Icon(Icons.auto_stories, size: 44, color: AppColors.orange),
        ],
      ),
    );
  }

  Widget _statTile(String title, int count, IconData icon, bool accent) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: accent ? AppColors.orangeLight : AppColors.sageLight,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              icon,
              size: 19,
              color: accent ? AppColors.orangeDark : AppColors.forest,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  count.toString(),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: AppColors.ink,
                    height: 1.1,
                  ),
                ),
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.inkSoft,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoCard(
    IconData icon,
    String title,
    String subtitle,
    bool accent,
  ) {
    return Card(
      child: ListTile(
        leading: Icon(
          icon,
          color: accent ? AppColors.orangeDark : AppColors.forest,
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(subtitle),
      ),
    );
  }
}