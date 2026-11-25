
import 'package:flutter/material.dart';
import '../models/borrow_record.dart';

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
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: history.isEmpty
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.history,
                    size: 70,
                    color: Colors.grey,
                  ),
                  SizedBox(height: 12),
                  Text(
                    'No borrowing history yet.',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: history.length,
              itemBuilder: (context, index) {
                final record = history[index];
                final isBorrowed = record.action == 'Borrowed';

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: isBorrowed
                          ? Colors.orange.shade100
                          : Colors.green.shade100,
                      child: Icon(
                        isBorrowed
                            ? Icons.bookmark
                            : Icons.assignment_return,
                        color: isBorrowed
                            ? Colors.orange
                            : Colors.green,
                      ),
                    ),
                    title: Text(
                      record.bookTitle,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    subtitle: Text(formatDate(record.date)),
                    trailing: Text(
                      record.action,
                      style: TextStyle(
                        color: isBorrowed
                            ? Colors.orange
                            : Colors.green,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
