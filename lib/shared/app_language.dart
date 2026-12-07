import 'package:flutter/material.dart';

class AppLanguage {
  static final ValueNotifier<Locale> selectedLanguage = ValueNotifier(const Locale('ar'));

  static void switchLanguage() {
    if (selectedLanguage.value.languageCode == 'ar') {
      selectedLanguage.value = const Locale('en');
    } else {
      selectedLanguage.value = const Locale('ar');
    }
  }

  static final Map<String, Map<String, String>> _translationsMap = {
    'ar': {
      'app_title': 'تطبيق استعارة الكتب',
      'add_book': 'إضافة كتاب جديد',
      'book_name': 'اسم الكتاب',
      'category': 'التصنيف',
      'author': 'اسم المؤلف',
      'quantity': 'الكمية المتوفرة',
      'price': 'السعر',
      'description': 'وصف الكتاب',
      'manage_orders': 'إدارة الطلبات',
      'reports': 'التقارير',
      'search_hint': 'ابحث باسم الكتاب أو التصنيف...',
      'change_lang': 'English',
    },
    'en': {
      'app_title': 'Book Borrowing App',
      'add_book': 'Add New Book',
      'book_name': 'Book Title',
      'category': 'Category',
      'author': 'Author Name',
      'quantity': 'Available Quantity',
      'price': 'Price',
      'description': 'Description',
      'manage_orders': 'Manage Orders',
      'reports': 'Reports',
      'search_hint': 'Search by book title or category...',
      'change_lang': 'العربية',
    },
  };

  static String text(String key) {
    String langCode = selectedLanguage.value.languageCode;
    return _translationsMap[langCode]?[key] ?? key;
  }
}
