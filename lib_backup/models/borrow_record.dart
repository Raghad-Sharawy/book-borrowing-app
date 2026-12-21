
class BorrowRecord {
  final int id;
  final int orderId;
  final String bookTitle;
  final DateTime borrowDate;
  final DateTime returnDate;
  final bool returned;

  const BorrowRecord({
    required this.id,
    required this.orderId,
    required this.bookTitle,
    required this.borrowDate,
    required this.returnDate,
    required this.returned,
  });

  int get daysLeft {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final due = DateTime(returnDate.year, returnDate.month, returnDate.day);
    return due.difference(today).inDays;
  }
}

