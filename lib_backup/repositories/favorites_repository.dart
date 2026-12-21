
import 'package:flutter/foundation.dart';

import '../models/book.dart';

class FavoritesRepository {
  FavoritesRepository._();

  static final FavoritesRepository instance = FavoritesRepository._();

  final ValueNotifier<List<Book>> favorites = ValueNotifier<List<Book>>([]);

  bool isFavorite(Book book) {
    return favorites.value.any((item) => item.id == book.id);
  }

  void toggle(Book book) {
    // Later: call the backend (POST and DELETE /favorites)
    if (isFavorite(book)) {
      favorites.value = favorites.value
          .where((item) => item.id != book.id)
          .toList();
    } else {
      favorites.value = [...favorites.value, book];
    }
  }
}

