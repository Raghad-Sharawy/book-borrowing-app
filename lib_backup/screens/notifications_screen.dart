
import 'package:flutter/material.dart' hide Text;
import 'package:book_borrowing_app/shared/tr_text.dart';

import '../models/borrow_record.dart';
import '../repositories/borrow_repository.dart';
import '../theme/app_theme.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  final _repository = BorrowRepository();
  late Future<List<BorrowRecord>> _borrowsFuture;

  @override
  void initState() {
    super.initState();
    _borrowsFuture = _repository.getMyBorrows();
  }

  void _reload() {
    setState(() {
      _borrowsFuture = _repository.getMyBorrows();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: const [AppThemeToggle()],
      ),
      body: FutureBuilder<List<BorrowRecord>>(
        future: _borrowsFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Something went wrong'),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: _reload,
                    child: const Text('Retry'),
                  ),
                ],
              ),
            );
          }

          final List<BorrowRecord> active = (snapshot.data ?? [])
              .where((record) => !record.returned)
              .toList();
          active.sort((a, b) => a.daysLeft.compareTo(b.daysLeft));

          if (active.isEmpty) {
            return const Center(child: Text('No notifications'));
          }

          return ListView.builder(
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
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: Theme.of(context).colorScheme.primary.withOpacity(0.15),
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
                    color: urgent ? Colors.red : Theme.of(context).colorScheme.primary,
                  ),
                  title: Text(
                    record.bookTitle,
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                  ),
                  subtitle: Text(
                    message,
                    style: TextStyle(
                      color: urgent ? Colors.red : Theme.of(context).colorScheme.onSurfaceVariant,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

