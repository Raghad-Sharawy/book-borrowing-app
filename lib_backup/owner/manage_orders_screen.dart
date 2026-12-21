
import 'package:flutter/material.dart' hide Text;
import 'package:book_borrowing_app/shared/tr_text.dart';

class ManageOrdersScreen extends StatefulWidget {
  const ManageOrdersScreen({super.key});

  @override
  State<ManageOrdersScreen> createState() => _ManageOrdersScreenState();
}

class _ManageOrdersScreenState extends State<ManageOrdersScreen> {
  final List<Map<String, dynamic>> _customerRequests = [
    {
      'orderId': '101',
      'borrowerName': 'ط³ط§ط±ط© ط¹ظ„ظٹ',
      'books': ['ط§ظ„ط®ظˆط§ط±ط²ظ…ظٹط§طھ', 'ظ‚ظˆط§ط¹ط¯ ط§ظ„ط¨ظٹط§ظ†ط§طھ'],
      'returnDate': '2026-12-20',
      'status': 'ظ‚ظٹط¯ ط§ظ„طھط­ط¶ظٹط±',
      'isPaid': false,
    },
    {
      'orderId': '102',
      'borrowerName': 'ظƒط±ظٹظ… ط­ط³ظ†',
      'books': ['ظ…ظ‚ط¯ظ…ط© ظپظٹ ط§ظ„ط¨ط±ظ…ط¬ط©'],
      'returnDate': '2026-12-25',
      'status': 'طھظ… ط§ظ„ط¥ط±ط³ط§ظ„',
      'isPaid': true,
    },
  ];

  final List<String> _statusOptions = ['ظ‚ظٹط¯ ط§ظ„طھط­ط¶ظٹط±', 'طھظ… ط§ظ„ط¥ط±ط³ط§ظ„', 'ظ…ط³طھظ„ظ…ط©'];

  void _changeRequestStatus(int index, String newStatus) {
    setState(() {
      _customerRequests[index]['status'] = newStatus;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('طھظ… طھط­ط¯ظٹط« ط­ط§ظ„ط© ط§ظ„ط·ظ„ط¨ #${_customerRequests[index]['orderId']} ط¥ظ„ظ‰: $newStatus'),
        backgroundColor: Colors.blue,
      ),
    );
  }

  void _changePaymentState(int index, bool newValue) {
    setState(() {
      _customerRequests[index]['isPaid'] = newValue;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          newValue ? 'طھظ… طھط­ط¯ظٹط¯ ط§ظ„ط·ظ„ط¨ ظƒظ€ ظ…ط¯ظپظˆط¹' : 'طھظ… طھط­ط¯ظٹط¯ ط§ظ„ط·ظ„ط¨ ظƒظ€ ط؛ظٹط± ظ…ط¯ظپظˆط¹',
        ),
        backgroundColor: newValue ? Colors.green : Colors.orange,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ط¥ط¯ط§ط±ط© ط·ظ„ط¨ط§طھ ط§ظ„ط§ط³طھط¹ط§ط±ط©'),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: _customerRequests.length,
        itemBuilder: (context, index) {
          final order = _customerRequests[index];
          final bool isPaid = order['isPaid'];

          return Card(
            margin: const EdgeInsets.only(bottom: 16.0),
            elevation: 3,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'ط·ظ„ط¨ ط±ظ‚ظ… #${order['orderId']}',
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      Chip(
                        label: Text(
                          isPaid ? 'ظ…ط¯ظپظˆط¹' : 'ط؛ظٹط± ظ…ط¯ظپظˆط¹',
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                        backgroundColor: isPaid ? Colors.green : Colors.red,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text('ط§ظ„ظ…ط³طھط¹ظٹط±: ${order['borrowerName']}', style: const TextStyle(fontSize: 15)),
                  Text('ط§ظ„ظƒطھط¨ ط§ظ„ظ…ط·ظ„ظˆط¨ط©: ${(order['books'] as List).join('طŒ ')}'),
                  Text('ظ…ظˆط¹ط¯ ط§ظ„ط¥ط±ط¬ط§ط¹: ${order['returnDate']}', style: const TextStyle(color: Colors.grey)),
                  const Divider(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('ط­ط§ظ„ط© ط§ظ„ط·ظ„ط¨:', style: TextStyle(fontWeight: FontWeight.bold)),
                      DropdownButton<String>(
                        value: order['status'],
                        items: _statusOptions.map((String status) {
                          return DropdownMenuItem<String>(
                            value: status,
                            child: Text(status),
                          );
                        }).toList(),
                        onChanged: (String? newValue) {
                          if (newValue != null) {
                            _changeRequestStatus(index, newValue);
                          }
                        },
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('طھط£ظƒظٹط¯ ط§ط³طھظ„ط§ظ… ط§ظ„ط¯ظپط¹:', style: TextStyle(fontWeight: FontWeight.bold)),
                      Switch(
                        value: isPaid,
                        activeColor: Colors.green,
                        onChanged: (bool value) {
                          _changePaymentState(index, value);
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

