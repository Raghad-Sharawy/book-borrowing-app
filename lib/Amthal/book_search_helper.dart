import 'book_search_widget.dart';

class BookSearchHelper {
  /// ���� ���� ���� �� �� ����� ��� ��� ����� �� �������
  static List<T> filterBooks<T>({
    required List<T> allBooks,
    required String query,
    required SearchFilterType filterType,
    required String Function(T book) getBookName,
    required String Function(T book) getBookCategory,
  }) {
    final cleanQuery = query.trim().toLowerCase();
    if (cleanQuery.isEmpty) return allBooks;

    return allBooks.where((book) {
      if (filterType == SearchFilterType.name) {
        return getBookName(book).toLowerCase().contains(cleanQuery);
      } else {
        return getBookCategory(book).toLowerCase().contains(cleanQuery);
      }
    }).toList();
  }
}
