
import 'package:flutter/material.dart' hide Text;
import 'package:book_borrowing_app/shared/tr_text.dart';

class BookCategory {
  final int id;
  final String name;

  const BookCategory({required this.id, required this.name});

  // The backend sends only id and name, so the icon is chosen here
  IconData get icon {
    switch (name) {
      case 'Novels':
        return Icons.auto_stories;
      case 'Science':
        return Icons.science;
      case 'History':
        return Icons.account_balance;
      case 'Programming':
        return Icons.computer;
      case 'Children':
        return Icons.child_care;
      case 'Art':
        return Icons.palette;
      default:
        return Icons.category;
    }
  }
}

