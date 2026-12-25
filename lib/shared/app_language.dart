import 'package:flutter/material.dart';

class AppLanguage {
  // The app starts in English
  static final ValueNotifier<Locale> selectedLanguage = ValueNotifier(
    const Locale('en'),
  );

  static void switchLanguage() {
    if (selectedLanguage.value.languageCode == 'ar') {
      selectedLanguage.value = const Locale('en');
    } else {
      selectedLanguage.value = const Locale('ar');
    }
  }

  // Keyed texts (used by the owner screens)
  static final Map<String, Map<String, String>> _translationsMap = {
    'ar': {
      'app_title': '����� ������� �����',
      'add_book': '����� ���� ����',
      'book_name': '��� ������',
      'category': '�������',
      'author': '��� ������',
      'quantity': '������ ��������',
      'price': '�����',
      'description': '��� ������',
      'manage_orders': '����� �������',
      'reports': '��������',
      'search_hint': '���� ���� ������ �� �������...',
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
      'change_lang': '�������',
    },
  };

  // English text -> Arabic text (whole strings)
  static const Map<String, String> _arabicExact = {
    'Welcome ??': '����� �� ??',
    'Your little library in your pocket': '������ ������� �����',
    'Mobile number': '��� ��������',
    'Password': '���� ����',
    'Login': '����� ������',
    "Don't have an account? Sign up now": '�� ���� ���ȿ ���� ����',
    'Enter your mobile number': '���� ��� ��������',
    'Mobile number must contain exactly 10 digits':
        '��� �������� ��� �� ���� 10 �����',
    'Number is too short, it must be 10 digits':
        '����� ���ѡ ��� �� ���� 10 �����',
    'Enter your password': '���� ���� ����',
    'Password must be at least 6 characters':
        '���� ���� ��� �� ���� 6 ����� ��� �����',
    'Login failed, please try again': '��� ����� ������ ���� ��� ����',
    'Create a New Account ??': '����� ���� ���� ??',
    'Name': '�����',
    'Create account': '����� ������',
    'Enter your name': '���� ����',
    'Mobile number must be 10 digits': '��� �������� ��� �� ���� 10 �����',
    'Registration failed, please try again': '��� ������� ���� ��� ����',
    'Books': '�����',
    'Favorites': '�������',
    'My Orders': '������',
    'Orders': '�������',
    'Add Book': '����� ����',
    'Library Orders': '����� �������',
    'Categories': '���������',
    'Something went wrong': '��� ��� ��',
    'Retry': '����� ��������',
    'No categories yet': '�� ���� ������� ���',
    'Novels': '������',
    'Science': '����',
    'History': '�����',
    'Programming': '�����',
    'Children': '�����',
    'Art': '��',
    'No books in this category yet': '�� ���� ��� �� ��� ������� ���',
    'Available': '�����',
    'Out of stock': '��� �����',
    'Description': '�����',
    'Request to borrow': '��� �������',
    'Not available': '��� ����',
    'Notifications': '���������',
    'No notifications': '�� ���� �������',
    'Due today': '���� ������� �����',
    'My Report': '������',
    'Books borrowed': '����� ���������',
    'Details': '��������',
    'No borrowed books in this period': '�� ���� ��� ������� �� ��� ������',
    'Search by book name or category': '���� ���� ������ �� �������',
    'Search by book name or category...': '���� ���� ������ �� �������...',
    'Type to search': '���� �����',
    'No results': '�� ���� �����',
    'No matching books found': '�� ���� ��� ������',
    'Borrow Request': '��� �������',
    'Tap to choose the return date': '���� ������� ���� �������',
    'Add another book': '����� ���� ���',
    'Delivery location': '���� �������',
    'Payment information': '������� �����',
    'Send request': '����� �����',
    'Enter the delivery location': '���� ���� �������',
    'Enter the payment information': '���� ������� �����',
    'Choose a return date for every book': '���� ���� ����� ��� ����',
    'Borrow request sent': '�� ����� ��� ���������',
    'Could not send the request, please try again':
        '���� ����� ����ȡ ���� ��� ����',
    'No more books available': '�� ���� ��� ������ ����',
    'No orders yet': '�� ���� ����� ���',
    'Change status': '����� ������',
    'Preparing': '��� �������',
    'Shipped': '�� �������',
    'Received': '������',
    'No favorite books yet': '�� ���� ��� ����� ���',
  };

  // Parts of texts that contain numbers or dates
  static const Map<String, String> _arabicFragments = {
    'days left to return': '��� ����� �������',
    'Overdue by': '����� ������',
    'Ordered on': '����� �����:',
    'Borrowed on': '����� ���������:',
    'Return on': '������� ��',
    'return by': '������� ���',
    'Order #': '��� ��� ',
    'Price:': '�����:',
    'Location:': '������:',
    'Payment:': '�����:',
    'Available (': '����� (',
    ' left)': ' �����)',
    ' - coming soon': ' - ������',
    ' days': ' ���',
    'Last ': '��� ',
  };

  static final List<MapEntry<String, String>> _sortedFragments =
      _arabicFragments.entries.toList()
        ..sort((a, b) => b.key.length.compareTo(a.key.length));

  static String text(String key) {
    final bool isArabic = selectedLanguage.value.languageCode == 'ar';

    if (!isArabic) {
      return _translationsMap['en']?[key] ?? key;
    }

    final String? keyed = _translationsMap['ar']?[key];
    if (keyed != null) return keyed;

    final String? exact = _arabicExact[key];
    if (exact != null) return exact;

    if (key.startsWith('by ')) return '������ ${key.substring(3)}';

    String result = key;
    for (final entry in _sortedFragments) {
      result = result.replaceAll(entry.key, entry.value);
    }
    return result;
  }
}
