import '../data/mock_books.dart';
import '../models/book.dart';

class BookRepository {
  Future<List<Book>> getBooksByCategory(String category) async {
    // Later: replace this with a real API call
    await Future.delayed(const Duration(milliseconds: 800));
    return mockBooks.where((book) => book.category == category).toList();
  }
}
