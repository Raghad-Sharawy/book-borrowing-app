
import '../models/borrow_record.dart';

// Returns a date relative to today (negative numbers mean the past)
DateTime _daysFromNow(int days) {
  return DateTime.now().add(Duration(days: days));
}

// Mock data: later this list will come from the backend
final List<BorrowRecord> mockBorrows = [
  BorrowRecord(
    id: 1,
    orderId: 1,
    bookTitle: 'The Little Prince',
    borrowDate: _daysFromNow(-12),
    returnDate: _daysFromNow(2),
    returned: false,
  ),
  BorrowRecord(
    id: 2,
    orderId: 1,
    bookTitle: 'Clean Code',
    borrowDate: _daysFromNow(-12),
    returnDate: _daysFromNow(9),
    returned: false,
  ),
  BorrowRecord(
    id: 3,
    orderId: 2,
    bookTitle: 'A Brief History of Time',
    borrowDate: _daysFromNow(-20),
    returnDate: _daysFromNow(-1),
    returned: false,
  ),
  BorrowRecord(
    id: 4,
    orderId: 3,
    bookTitle: 'The Story of Art',
    borrowDate: _daysFromNow(-40),
    returnDate: _daysFromNow(-26),
    returned: true,
  ),
  BorrowRecord(
    id: 5,
    orderId: 4,
    bookTitle: 'The Little Prince',
    borrowDate: _daysFromNow(-70),
    returnDate: _daysFromNow(-56),
    returned: true,
  ),
  BorrowRecord(
    id: 6,
    orderId: 5,
    bookTitle: 'Pride and Prejudice',
    borrowDate: _daysFromNow(-3),
    returnDate: _daysFromNow(11),
    returned: false,
  ),
];

