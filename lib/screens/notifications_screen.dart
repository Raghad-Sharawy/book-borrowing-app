import 'package:flutter/material.dart';

import '../data/mock_borrows.dart';
import '../models/borrow_record.dart';
import '../theme/app_theme.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<BorrowRecord> active = mockBorrows
        .where((record) => !record.returned)
        .toList();
    active.sort((a, b) => a.daysLeft.compareTo(b.daysLeft));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.secondary,
      ),
      body: active.isEmpty
          ? const Center(child: Text('No notifications'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: active.length,
              itemBuilder: (context, index) {
                final record = active[index];
                final int days = record.daysLeft;
                final bool urgent = days <= 2;

                String message;
                if (days < 0) {
                  message = 'Overdue by ${-days} days';
                } else if (days == 0) {
                  message = 'Due today';
                } else {
                  message = '$days days left to return';
                }

                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: AppColors.primary.withOpacity(0.15),
                        blurRadius: 12,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    leading: Icon(
                      urgent ? Icons.warning_amber_rounded : Icons.schedule,
                      size: 36,
                      color: urgent ? Colors.red : AppColors.primary,
                    ),
                    title: Text(
                      record.bookTitle,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.secondary,
                      ),
                    ),
                    subtitle: Text(
                      message,
                      style: TextStyle(
                        color: urgent ? Colors.red : Colors.black54,
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
