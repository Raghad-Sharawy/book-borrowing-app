
import 'package:flutter/foundation.dart';

import '../data/mock_books.dart';
import '../models/borrow_order.dart';

class OrderRepository {
  OrderRepository._();

  // One shared instance, so every screen sees the same orders
  static final OrderRepository instance = OrderRepository._();

  // Screens listen to this value and rebuild when the orders change
  final ValueNotifier<List<BorrowOrder>> orders =
      ValueNotifier<List<BorrowOrder>>([]);
  int _nextId = 1;

  Future<BorrowOrder> createOrder({
    required List<OrderItem> items,
    required String location,
    required String paymentInfo,
  }) async {
    // Later: replace this with a real API call (POST /orders)
    await Future.delayed(const Duration(milliseconds: 600));
    final order = BorrowOrder(
      id: _nextId++,
      items: items,
      location: location,
      paymentInfo: paymentInfo,
      createdAt: DateTime.now(),
      status: OrderStatus.preparing,
    );
    orders.value = [order, ...orders.value];
    return order;
  }

  Future<void> updateStatus(int orderId, OrderStatus newStatus) async {
    // Later: replace this with a real API call (PATCH /orders/{id}/status)
    await Future.delayed(const Duration(milliseconds: 300));
    final updated = <BorrowOrder>[];
    for (final order in orders.value) {
      if (order.id == orderId) {
        // The stock decreases automatically when the order is shipped
        if (newStatus == OrderStatus.shipped &&
            order.status != OrderStatus.shipped) {
          _decreaseStock(order);
        }
        updated.add(order.copyWithStatus(newStatus));
      } else {
        updated.add(order);
      }
    }
    orders.value = updated;
  }

  void _decreaseStock(BorrowOrder order) {
    for (final item in order.items) {
      final index = mockBooks.indexWhere((book) => book.id == item.book.id);
      if (index == -1) continue;
      final book = mockBooks[index];
      final newQuantity = book.quantity > 0 ? book.quantity - 1 : 0;
      mockBooks[index] = book.copyWithQuantity(newQuantity);
    }
  }
}

