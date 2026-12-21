
import '../data/mock_borrows.dart';
import '../models/borrow_record.dart';

class BorrowRepository {
  Future<List<BorrowRecord>> getMyBorrows() async {
    // Later: replace this with a real API call (GET /borrows/mine)
    await Future.delayed(const Duration(milliseconds: 600));
    return mockBorrows;
  }
}

