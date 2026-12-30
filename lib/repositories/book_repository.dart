import '../data/mock_books.dart';
import '../models/book.dart';

class BookRepository {
  Future<List<Book>> getAllBooks() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return List<Book>.unmodifiable(mockBooks);
  }

  Future<List<Book>> searchBooks(String query) async {
    // Later: replace this with a real API call (GET /books/search)
    final books = await getAllBooks();
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return books;
    return books
        .where(
          (book) =>
              book.title.toLowerCase().contains(normalized) ||
              book.category.toLowerCase().contains(normalized) ||
              book.author.toLowerCase().contains(normalized),
        )
        .toList();
  }

  Future<List<Book>> getBooksByCategory(String category) async {
    // Later: replace this with a real API call
    await Future.delayed(const Duration(milliseconds: 300));
    return mockBooks.where((book) => book.category == category).toList();
  }
}
