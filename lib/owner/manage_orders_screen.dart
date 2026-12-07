import 'package:flutter/material.dart';

class ManageOrdersScreen extends StatefulWidget {
  const ManageOrdersScreen({super.key});

  @override
  State<ManageOrdersScreen> createState() => _ManageOrdersScreenState();
}

class _ManageOrdersScreenState extends State<ManageOrdersScreen> {
  final List<Map<String, dynamic>> _customerRequests = [
    {
      'orderId': '101',
      'borrowerName': 'سارة علي',
      'books': ['الخوارزميات', 'قواعد البيانات'],
      'returnDate': '2026-12-20',
      'status': 'قيد التحضير',
      'isPaid': false,
    },
    {
      'orderId': '102',
      'borrowerName': 'كريم حسن',
      'books': ['مقدمة في البرمجة'],
      'returnDate': '2026-12-25',
      'status': 'تم الإرسال',
      'isPaid': true,
    },
  ];

  final List<String> _statusOptions = ['قيد التحضير', 'تم الإرسال', 'مستلمة'];

  void _changeRequestStatus(int index, String newStatus) {
    setState(() {
      _customerRequests[index]['status'] = newStatus;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('تم تحديث حالة الطلب #${_customerRequests[index]['orderId']} إلى: $newStatus'),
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
          newValue ? 'تم تحديد الطلب كـ مدفوع' : 'تم تحديد الطلب كـ غير مدفوع',
        ),
        backgroundColor: newValue ? Colors.green : Colors.orange,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إدارة طلبات الاستعارة'),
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
                        'طلب رقم #${order['orderId']}',
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                      Chip(
                        label: Text(
                          isPaid ? 'مدفوع' : 'غير مدفوع',
                          style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                        backgroundColor: isPaid ? Colors.green : Colors.red,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text('المستعير: ${order['borrowerName']}', style: const TextStyle(fontSize: 15)),
                  Text('الكتب المطلوبة: ${(order['books'] as List).join('، ')}'),
                  Text('موعد الإرجاع: ${order['returnDate']}', style: const TextStyle(color: Colors.grey)),
                  const Divider(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('حالة الطلب:', style: TextStyle(fontWeight: FontWeight.bold)),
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
                      const Text('تأكيد استلام الدفع:', style: TextStyle(fontWeight: FontWeight.bold)),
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
