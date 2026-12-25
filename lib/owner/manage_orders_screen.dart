import 'package:flutter/material.dart' hide Text;
import 'package:book_borrowing_app/shared/tr_text.dart';

import '../models/borrow_order.dart';
import '../repositories/order_repository.dart';

class ManageOrdersScreen extends StatelessWidget {
  const ManageOrdersScreen({super.key});

  String _formatDate(DateTime date) {
    return '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('إدارة طلبات الاستعارة'),
        centerTitle: true,
      ),
      body: ValueListenableBuilder<List<BorrowOrder>>(
        valueListenable: OrderRepository.instance.orders,
        builder: (context, orders, _) {
          if (orders.isEmpty) {
            return const Center(child: Text('لا توجد طلبات استعارة حالياً'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16.0),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order = orders[index];
              final booksSummary = order.items
                  .map((i) => '${i.book.title} (${_formatDate(i.returnDate)})')
                  .join('، ');

              return Card(
                margin: const EdgeInsets.only(bottom: 16.0),
                elevation: 3,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'طلب رقم #${order.id}',
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Chip(
                            label: Text(
                              order.isPaid ? 'مدفوع' : 'غير مدفوع',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            backgroundColor: order.isPaid
                                ? Colors.green
                                : Colors.red,
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text('الكتب ومواعيد الإرجاع: $booksSummary'),
                      Text('الموقع: ${order.location}'),
                      Text(
                        'معلومات الدفع: ${order.paymentInfo}',
                        style: const TextStyle(color: Colors.grey),
                      ),
                      const Divider(height: 24),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'حالة الطلب:',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          DropdownButton<OrderStatus>(
                            value: order.status,
                            items: OrderStatus.values.map((status) {
                              return DropdownMenuItem<OrderStatus>(
                                value: status,
                                child: Text(status.label),
                              );
                            }).toList(),
                            onChanged: (newStatus) {
                              if (newStatus != null) {
                                OrderRepository.instance.updateStatus(
                                  order.id,
                                  newStatus,
                                );
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      newStatus == OrderStatus.shipped
                                          ? 'تم الإرسال وتحديث كميات الكتب تلقائياً'
                                          : 'تم تحديث حالة الطلب إلى: ${newStatus.label}',
                                    ),
                                    backgroundColor: Colors.blue,
                                  ),
                                );
                              }
                            },
                          ),
                        ],
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'تأكيد استلام الدفع:',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Switch(
                            value: order.isPaid,
                            activeThumbColor: Colors.green,
                            onChanged: (value) {
                              OrderRepository.instance.updatePayment(
                                order.id,
                                value,
                              );
                            },
                          ),
                        ],
                      ),
                    ],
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
