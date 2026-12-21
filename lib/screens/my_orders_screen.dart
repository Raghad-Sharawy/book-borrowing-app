
import 'package:flutter/material.dart' hide Text;
import 'package:book_borrowing_app/shared/tr_text.dart';

import '../models/borrow_order.dart';
import '../repositories/order_repository.dart';
import '../theme/app_theme.dart';

class MyOrdersScreen extends StatelessWidget {
  const MyOrdersScreen({super.key});

  String _formatDate(DateTime date) {
    return '${date.day}/${date.month}/${date.year}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Orders'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: AppColors.secondary,
      ),
      body: ValueListenableBuilder<List<BorrowOrder>>(
        valueListenable: OrderRepository.instance.orders,
        builder: (context, orders, _) {
          if (orders.isEmpty) {
            return const Center(child: Text('No orders yet'));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order = orders[index];
              // A status can only move forward, never back
              final nextStatuses = OrderStatus.values
                  .where((status) => status.index > order.status.index)
                  .toList();

              return Container(
                margin: const EdgeInsets.only(bottom: 16),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Order #${order.id}',
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.secondary,
                            ),
                          ),
                        ),
                        Chip(label: Text(order.status.label)),
                      ],
                    ),
                    Text(
                      'Ordered on ${_formatDate(order.createdAt)}',
                      style: const TextStyle(color: Colors.grey),
                    ),
                    const Divider(),
                    for (final item in order.items)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Text(
                          '${item.book.title} - return by '
                          '${_formatDate(item.returnDate)}',
                        ),
                      ),
                    const SizedBox(height: 8),
                    Text('Location: ${order.location}'),
                    Text('Payment: ${order.paymentInfo}'),
                    if (nextStatuses.isNotEmpty)
                      Align(
                        alignment: Alignment.centerRight,
                        child: PopupMenuButton<OrderStatus>(
                          onSelected: (status) {
                            OrderRepository.instance.updateStatus(
                              order.id,
                              status,
                            );
                          },
                          itemBuilder: (context) => [
                            for (final status in nextStatuses)
                              PopupMenuItem(
                                value: status,
                                child: Text(status.label),
                              ),
                          ],
                          child: const Padding(
                            padding: EdgeInsets.all(8),
                            child: Text(
                              'Change status',
                              style: TextStyle(
                                color: AppColors.secondary,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}

