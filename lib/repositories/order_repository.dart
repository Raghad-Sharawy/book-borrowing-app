import 'package:flutter/foundation.dart';

import '../data/mock_books.dart';
import '../models/borrow_order.dart';

class OrderRepository {
  OrderRepository._() {
    orders.value = [
      BorrowOrder(
        id: 101,
        items: [
          OrderItem(
            book: mockBooks[0],
            returnDate: DateTime.now().add(const Duration(days: 7)),
          ),
        ],
        location: 'Damascus - Mazzeh',
        paymentInfo: 'Cash on delivery',
        createdAt: DateTime.now().subtract(const Duration(hours: 3)),
        status: OrderStatus.preparing,
        isPaid: false,
      ),
    ];
  }

  static final OrderRepository instance = OrderRepository._();

  final ValueNotifier<List<BorrowOrder>> orders =
      ValueNotifier<List<BorrowOrder>>([]);
  int _nextId = 102;

  Future<BorrowOrder> createOrder({
    required List<OrderItem> items,
    required String location,
    required String paymentInfo,
  }) async {
    await Future.delayed(const Duration(milliseconds: 400));
    final order = BorrowOrder(
      id: _nextId++,
      items: items,
      location: location,
      paymentInfo: paymentInfo,
      createdAt: DateTime.now(),
      status: OrderStatus.preparing,
      isPaid: false,
    );
    orders.value = [order, ...orders.value];
    return order;
  }

  Future<void> updateStatus(int orderId, OrderStatus newStatus) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final updated = <BorrowOrder>[];
    for (final order in orders.value) {
      if (order.id == orderId) {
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

  Future<void> updatePayment(int orderId, bool isPaid) async {
    await Future.delayed(const Duration(milliseconds: 200));
    orders.value = [
      for (final order in orders.value)
        if (order.id == orderId) order.copyWithPayment(isPaid) else order,
    ];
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
