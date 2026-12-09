import 'package:flutter/material.dart';
import '../models/borrow_record.dart';
import '../theme/app_theme.dart';
import '../widgets/content_width.dart';

class HistoryScreen extends StatelessWidget {
  final List<BorrowRecord> borrowingHistory;

  const HistoryScreen({
    super.key,
    required this.borrowingHistory,
  });

  String formatDate(DateTime date) {
    return '${date.month}/${date.day}/${date.year} '
        '${date.hour}:${date.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final history = [...borrowingHistory]
      ..sort((a, b) => b.date.compareTo(a.date));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Borrowing History'),
      ),
      body: history.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.history,
                    size: 64,
                    color: AppColors.sage,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'No borrowing history yet.',
                    style: TextStyle(
                      fontSize: 16,
                      color: AppColors.inkSoft,
                    ),
                  ),
                ],
              ),
            )
          : ContentWidth(
              maxWidth: 720,
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: history.length,
                itemBuilder: (context, index) {
                  final record = history[index];
                  final isBorrowed = record.action == 'Borrowed';

                  return Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: isBorrowed
                            ? AppColors.orangeLight
                            : AppColors.sageLight,
                        child: Icon(
                          isBorrowed
                              ? Icons.bookmark
                              : Icons.assignment_return,
                          color: isBorrowed
                              ? AppColors.orangeDark
                              : AppColors.forest,
                        ),
                      ),
                      title: Text(
                        record.bookTitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      subtitle: Text(formatDate(record.date)),
                      trailing: Text(
                        record.action,
                        style: TextStyle(
                          color: isBorrowed
                              ? AppColors.orangeDark
                              : AppColors.forest,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}