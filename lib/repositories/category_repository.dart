
import '../data/mock_categories.dart';
import '../models/book_category.dart';

class CategoryRepository {
  Future<List<BookCategory>> getCategories() async {
    // Later: replace this with a real API call (GET /categories)
    await Future.delayed(const Duration(milliseconds: 600));
    return mockCategories;
  }
}

