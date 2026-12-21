import 'book.dart';

enum OrderStatus { preparing, shipped, received }

extension OrderStatusLabel on OrderStatus {
  String get label {
    switch (this) {
      case OrderStatus.preparing:
        return 'Preparing';
      case OrderStatus.shipped:
        return 'Shipped';
      case OrderStatus.received:
        return 'Received';
    }
  }
}

class OrderItem {
  final Book book;
  final DateTime returnDate;

  const OrderItem({required this.book, required this.returnDate});
}

class BorrowOrder {
  final int id;
  final List<OrderItem> items;
  final String location;
  final String paymentInfo;
  final DateTime createdAt;
  final OrderStatus status;
  final bool isPaid;

  const BorrowOrder({
    required this.id,
    required this.items,
    required this.location,
    required this.paymentInfo,
    required this.createdAt,
    required this.status,
    this.isPaid = false,
  });

  BorrowOrder copyWithStatus(OrderStatus newStatus) {
    return BorrowOrder(
      id: id,
      items: items,
      location: location,
      paymentInfo: paymentInfo,
      createdAt: createdAt,
      status: newStatus,
      isPaid: isPaid,
    );
  }

  BorrowOrder copyWithPayment(bool paid) {
    return BorrowOrder(
      id: id,
      items: items,
      location: location,
      paymentInfo: paymentInfo,
      createdAt: createdAt,
      status: status,
      isPaid: paid,
    );
  }
}
