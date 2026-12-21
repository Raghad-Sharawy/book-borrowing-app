
import 'package:flutter/material.dart' hide Text;
import 'package:book_borrowing_app/shared/tr_text.dart';

import '../models/borrow_record.dart';
import '../repositories/borrow_repository.dart';
import '../theme/app_theme.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  static const List<int> _periods = [7, 30, 90];

  final _repository = BorrowRepository();
  late Future<List<BorrowRecord>> _borrowsFuture;
  int _days = 30;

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

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Widget _statCard(String label, int value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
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
        child: Column(
          children: [
            Icon(icon, size: 32, color: Theme.of(context).colorScheme.primary),
            const SizedBox(height: 8),
            Text(
              '$value',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
            Text(label, style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Report'),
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

          final DateTime since = DateTime.now().subtract(Duration(days: _days));
          final List<BorrowRecord> records = (snapshot.data ?? [])
              .where((record) => record.borrowDate.isAfter(since))
              .toList();
          final int ordersCount = records
              .map((record) => record.orderId)
              .toSet()
              .length;

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Wrap(
                spacing: 8,
                children: [
                  for (final period in _periods)
                    ChoiceChip(
                      label: Text('Last $period days'),
                      selected: _days == period,
                      onSelected: (_) {
                        setState(() {
                          _days = period;
                        });
                      },
                    ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  _statCard('Books borrowed', records.length, Icons.menu_book),
                  const SizedBox(width: 16),
                  _statCard('Orders', ordersCount, Icons.receipt_long),
                ],
              ),
              const SizedBox(height: 24),
              const Text(
                'Details',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              if (records.isEmpty)
                const Text('No borrowed books in this period'),
              for (final record in records)
                ListTile(
                  leading: Icon(Icons.book, color: Theme.of(context).colorScheme.primary),
                  title: Text(record.bookTitle),
                  subtitle: Text(
                    'Borrowed on ${_formatDate(record.borrowDate)}',
                  ),
                ),
            ],
          );
        },
      ),
    );
  }
}

