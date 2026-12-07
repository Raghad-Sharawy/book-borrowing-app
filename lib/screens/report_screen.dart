import 'package:flutter/material.dart';

import '../data/mock_borrows.dart';
import '../models/borrow_record.dart';
import '../theme/app_theme.dart';

class ReportScreen extends StatefulWidget {
  const ReportScreen({super.key});

  @override
  State<ReportScreen> createState() => _ReportScreenState();
}

class _ReportScreenState extends State<ReportScreen> {
  static const List<int> _periods = [7, 30, 90];
  int _days = 30;

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  Widget _statCard(String label, int value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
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
        child: Column(
          children: [
            Icon(icon, size: 32, color: AppColors.primary),
            const SizedBox(height: 8),
            Text(
              '$value',
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: AppColors.secondary,
              ),
            ),
            Text(label, style: const TextStyle(color: Colors.black54)),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final DateTime since = DateTime.now().subtract(Duration(days: _days));
    final List<BorrowRecord> records = mockBorrows
        .where((record) => record.borrowDate.isAfter(since))
        .toList();
    final int ordersCount = records
        .map((record) => record.orderId)
        .toSet()
        .length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Report'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.secondary,
      ),
      body: ListView(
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
          if (records.isEmpty) const Text('No borrowed books in this period'),
          for (final record in records)
            ListTile(
              leading: const Icon(Icons.book, color: AppColors.primary),
              title: Text(record.bookTitle),
              subtitle: Text('Borrowed on ${_formatDate(record.borrowDate)}'),
            ),
        ],
      ),
    );
  }
}
