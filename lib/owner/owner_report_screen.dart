
import 'package:flutter/material.dart' hide Text;
import 'package:book_borrowing_app/shared/tr_text.dart';

class OwnerReportScreen extends StatefulWidget {
  const OwnerReportScreen({super.key});

  @override
  State<OwnerReportScreen> createState() => _OwnerReportScreenState();
}

class _OwnerReportScreenState extends State<OwnerReportScreen> {
  DateTime _fromDate = DateTime.now().subtract(const Duration(days: 30));
  DateTime _toDate = DateTime.now();

  int _ordersTotal = 24;
  int _booksTotal = 41;
  double _earningsTotal = 350000;

  Future<void> _pickDate(BuildContext context, bool isStart) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: isStart ? _fromDate : _toDate,
      firstDate: DateTime(2025),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          _fromDate = picked;
        } else {
          _toDate = picked;
        }
      });
    }
  }

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('طھظ‚ط§ط±ظٹط± ظˆط¥ط­طµط§ط¦ظٹط§طھ ط§ظ„ظ…ظƒطھط¨ط©'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'ط­ط¯ط¯ ط§ظ„ظپطھط±ط© ط§ظ„ط²ظ…ظ†ظٹط© ظ„ط¹ط±ط¶ ط§ظ„طھظ‚ط±ظٹط±:',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pickDate(context, true),
                    icon: const Icon(Icons.date_range),
                    label: Text('ظ…ظ†: ${_formatDate(_fromDate)}'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => _pickDate(context, false),
                    icon: const Icon(Icons.date_range),
                    label: Text('ط¥ظ„ظ‰: ${_formatDate(_toDate)}'),
                  ),
                ),
              ],
            ),
            const Divider(height: 30),
            _createReportCard(
              title: 'ط¥ط¬ظ…ط§ظ„ظٹ ط¹ط¯ط¯ ط§ظ„ط·ظ„ط¨ظٹط§طھ',
              value: '$_ordersTotal ط·ظ„ط¨ظٹط©',
              icon: Icons.receipt_long,
              color: Colors.blue,
            ),
            const SizedBox(height: 14),
            _createReportCard(
              title: 'ط¹ط¯ط¯ ط§ظ„ظƒطھط¨ ط§ظ„ظ…ط³طھط¹ط§ط±ط©',
              value: '$_booksTotal ظƒطھط§ط¨',
              icon: Icons.menu_book,
              color: Colors.orange,
            ),
            const SizedBox(height: 14),
            _createReportCard(
              title: 'ط¥ط¬ظ…ط§ظ„ظٹ ط§ظ„ط¥ظٹط±ط§ط¯ط§طھ (ط§ظ„ظ…ط¯ظپظˆط¹ط©)',
              value: '$_earningsTotal ظ„.ط³',
              icon: Icons.monetization_on,
              color: Colors.green,
            ),
          ],
        ),
      ),
    );
  }

  Widget _createReportCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        leading: CircleAvatar(
          radius: 26,
          backgroundColor: color.withOpacity(0.15),
          child: Icon(icon, color: color, size: 30),
        ),
        title: Text(title, style: const TextStyle(fontSize: 15, color: Colors.grey)),
        subtitle: Text(
          value,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color),
        ),
      ),
    );
  }
}


