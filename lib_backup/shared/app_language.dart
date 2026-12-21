
import 'package:flutter/material.dart' hide Text;
import 'package:book_borrowing_app/shared/tr_text.dart';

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
      'app_title': 'طھط·ط¨ظٹظ‚ ط§ط³طھط¹ط§ط±ط© ط§ظ„ظƒطھط¨',
      'add_book': 'ط¥ط¶ط§ظپط© ظƒطھط§ط¨ ط¬ط¯ظٹط¯',
      'book_name': 'ط§ط³ظ… ط§ظ„ظƒطھط§ط¨',
      'category': 'ط§ظ„طھطµظ†ظٹظپ',
      'author': 'ط§ط³ظ… ط§ظ„ظ…ط¤ظ„ظپ',
      'quantity': 'ط§ظ„ظƒظ…ظٹط© ط§ظ„ظ…طھظˆظپط±ط©',
      'price': 'ط§ظ„ط³ط¹ط±',
      'description': 'ظˆطµظپ ط§ظ„ظƒطھط§ط¨',
      'manage_orders': 'ط¥ط¯ط§ط±ط© ط§ظ„ط·ظ„ط¨ط§طھ',
      'reports': 'ط§ظ„طھظ‚ط§ط±ظٹط±',
      'search_hint': 'ط§ط¨ط­ط« ط¨ط§ط³ظ… ط§ظ„ظƒطھط§ط¨ ط£ظˆ ط§ظ„طھطµظ†ظٹظپ...',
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
      'change_lang': 'ط§ظ„ط¹ط±ط¨ظٹط©',
    },
  };

  // English text -> Arabic text (whole strings)
  static const Map<String, String> _arabicExact = {
    'Welcome ًںŒ¸': 'ط£ظ‡ظ„ط§ظ‹ ط¨ظƒ ًںŒ¸',
    'Your little library in your pocket': 'ظ…ظƒطھط¨طھظƒ ط§ظ„طµط؛ظٹط±ط© ط¨ط¬ظٹط¨ظƒ',
    'Mobile number': 'ط±ظ‚ظ… ط§ظ„ظ…ظˆط¨ط§ظٹظ„',
    'Password': 'ظƒظ„ظ…ط© ط§ظ„ط³ط±',
    'Login': 'طھط³ط¬ظٹظ„ ط§ظ„ط¯ط®ظˆظ„',
    "Don't have an account? Sign up now": 'ظ…ط§ ط¹ظ†ط¯ظƒ ط­ط³ط§ط¨طں ط³ط¬ظ‘ظ„ ط§ظ„ط¢ظ†',
    'Enter your mobile number': 'ط£ط¯ط®ظ„ ط±ظ‚ظ… ط§ظ„ظ…ظˆط¨ط§ظٹظ„',
    'Number is too short, it must be 10 digits':
        'ط§ظ„ط±ظ‚ظ… ظ‚طµظٹط±طŒ ظٹط¬ط¨ ط£ظ† ظٹظƒظˆظ† 10 ط®ط§ظ†ط§طھ',
    'Enter your password': 'ط£ط¯ط®ظ„ ظƒظ„ظ…ط© ط§ظ„ط³ط±',
    'Password must be at least 6 characters':
        'ظƒظ„ظ…ط© ط§ظ„ط³ط± ظٹط¬ط¨ ط£ظ† طھظƒظˆظ† 6 ط®ط§ظ†ط§طھ ط¹ظ„ظ‰ ط§ظ„ط£ظ‚ظ„',
    'Login failed, please try again': 'ظپط´ظ„ طھط³ط¬ظٹظ„ ط§ظ„ط¯ط®ظˆظ„طŒ ط­ط§ظˆظ„ ظ…ط±ط© ط£ط®ط±ظ‰',
    'Create a New Account ًںŒ·': 'ط¥ظ†ط´ط§ط، ط­ط³ط§ط¨ ط¬ط¯ظٹط¯ ًںŒ·',
    'Name': 'ط§ظ„ط§ط³ظ…',
    'Create account': 'ط¥ظ†ط´ط§ط، ط§ظ„ط­ط³ط§ط¨',
    'Enter your name': 'ط£ط¯ط®ظ„ ط§ط³ظ…ظƒ',
    'Mobile number must be 10 digits': 'ط±ظ‚ظ… ط§ظ„ظ…ظˆط¨ط§ظٹظ„ ظٹط¬ط¨ ط£ظ† ظٹظƒظˆظ† 10 ط®ط§ظ†ط§طھ',
    'Registration failed, please try again': 'ظپط´ظ„ ط§ظ„طھط³ط¬ظٹظ„طŒ ط­ط§ظˆظ„ ظ…ط±ط© ط£ط®ط±ظ‰',
    'Books': 'ط§ظ„ظƒطھط¨',
    'Favorites': 'ط§ظ„ظ…ظپط¶ظ„ط©',
    'My Orders': 'ط·ظ„ط¨ط§طھظٹ',
    'Orders': 'ط§ظ„ط·ظ„ط¨ط§طھ',
    'Add Book': 'ط¥ط¶ط§ظپط© ظƒطھط§ط¨',
    'Library Orders': 'ط·ظ„ط¨ط§طھ ط§ظ„ظ…ظƒطھط¨ط©',
    'Categories': 'ط§ظ„طھطµظ†ظٹظپط§طھ',
    'Something went wrong': 'ط­ط¯ط« ط®ط·ط£ ظ…ط§',
    'Retry': 'ط¥ط¹ط§ط¯ط© ط§ظ„ظ…ط­ط§ظˆظ„ط©',
    'No categories yet': 'ظ„ط§ طھظˆط¬ط¯ طھطµظ†ظٹظپط§طھ ط¨ط¹ط¯',
    'Novels': 'ط±ظˆط§ظٹط§طھ',
    'Science': 'ط¹ظ„ظˆظ…',
    'History': 'طھط§ط±ظٹط®',
    'Programming': 'ط¨ط±ظ…ط¬ط©',
    'Children': 'ط£ط·ظپط§ظ„',
    'Art': 'ظپظ†',
    'No books in this category yet': 'ظ„ط§ طھظˆط¬ط¯ ظƒطھط¨ ظپظٹ ظ‡ط°ط§ ط§ظ„طھطµظ†ظٹظپ ط¨ط¹ط¯',
    'Available': 'ظ…طھظˆظپط±',
    'Out of stock': 'ط؛ظٹط± ظ…طھظˆظپط±',
    'Description': 'ط§ظ„ظˆطµظپ',
    'Request to borrow': 'ط·ظ„ط¨ ط§ط³طھط¹ط§ط±ط©',
    'Not available': 'ط؛ظٹط± ظ…طھط§ط­',
    'Notifications': 'ط§ظ„ط¥ط´ط¹ط§ط±ط§طھ',
    'No notifications': 'ظ„ط§ طھظˆط¬ط¯ ط¥ط´ط¹ط§ط±ط§طھ',
    'Due today': 'ظ…ظˆط¹ط¯ ط§ظ„ط¥ط±ط¬ط§ط¹ ط§ظ„ظٹظˆظ…',
    'My Report': 'طھظ‚ط±ظٹط±ظٹ',
    'Books borrowed': 'ط§ظ„ظƒطھط¨ ط§ظ„ظ…ط³طھط¹ط§ط±ط©',
    'Details': 'ط§ظ„طھظپط§طµظٹظ„',
    'No borrowed books in this period': 'ظ„ط§ طھظˆط¬ط¯ ظƒطھط¨ ظ…ط³طھط¹ط§ط±ط© ظپظٹ ظ‡ط°ظ‡ ط§ظ„ظپطھط±ط©',
    'Search by book name or category': 'ط§ط¨ط­ط« ط¨ط§ط³ظ… ط§ظ„ظƒطھط§ط¨ ط£ظˆ ط§ظ„طھطµظ†ظٹظپ',
    'Type to search': 'ط§ظƒطھط¨ ظ„ظ„ط¨ط­ط«',
    'No results': 'ظ„ط§ طھظˆط¬ط¯ ظ†طھط§ط¦ط¬',
    'Borrow Request': 'ط·ظ„ط¨ ط§ط³طھط¹ط§ط±ط©',
    'Tap to choose the return date': 'ط§ط¶ط؛ط· ظ„ط§ط®طھظٹط§ط± ظ…ظˆط¹ط¯ ط§ظ„ط¥ط±ط¬ط§ط¹',
    'Add another book': 'ط¥ط¶ط§ظپط© ظƒطھط§ط¨ ط¢ط®ط±',
    'Delivery location': 'ظ…ظˆظ‚ط¹ ط§ظ„طھط³ظ„ظٹظ…',
    'Payment information': 'ظ…ط¹ظ„ظˆظ…ط§طھ ط§ظ„ط¯ظپط¹',
    'Send request': 'ط¥ط±ط³ط§ظ„ ط§ظ„ط·ظ„ط¨',
    'Enter the delivery location': 'ط£ط¯ط®ظ„ ظ…ظˆظ‚ط¹ ط§ظ„طھط³ظ„ظٹظ…',
    'Enter the payment information': 'ط£ط¯ط®ظ„ ظ…ط¹ظ„ظˆظ…ط§طھ ط§ظ„ط¯ظپط¹',
    'Choose a return date for every book': 'ط§ط®طھط± ظ…ظˆط¹ط¯ ط¥ط±ط¬ط§ط¹ ظ„ظƒظ„ ظƒطھط§ط¨',
    'Borrow request sent': 'طھظ… ط¥ط±ط³ط§ظ„ ط·ظ„ط¨ ط§ظ„ط§ط³طھط¹ط§ط±ط©',
    'Could not send the request, please try again':
        'طھط¹ط°ط± ط¥ط±ط³ط§ظ„ ط§ظ„ط·ظ„ط¨طŒ ط­ط§ظˆظ„ ظ…ط±ط© ط£ط®ط±ظ‰',
    'No more books available': 'ظ„ط§ طھظˆط¬ط¯ ظƒطھط¨ ظ…طھظˆظپط±ط© ط£ط®ط±ظ‰',
    'No orders yet': 'ظ„ط§ طھظˆط¬ط¯ ط·ظ„ط¨ط§طھ ط¨ط¹ط¯',
    'Change status': 'طھط؛ظٹظٹط± ط§ظ„ط­ط§ظ„ط©',
    'Preparing': 'ظ‚ظٹط¯ ط§ظ„طھط­ط¶ظٹط±',
    'Shipped': 'طھظ… ط§ظ„ط¥ط±ط³ط§ظ„',
    'Received': 'ظ…ط³طھظ„ظ…ط©',
    'No favorite books yet': 'ظ„ط§ طھظˆط¬ط¯ ظƒطھط¨ ظ…ظپط¶ظ„ط© ط¨ط¹ط¯',
  };

  // Parts of texts that contain numbers or dates
  static const Map<String, String> _arabicFragments = {
    'days left to return': 'ظٹظˆظ… ظ…طھط¨ظ‚ظٹ ظ„ظ„ط¥ط±ط¬ط§ط¹',
    'Overdue by': 'ظ…طھط£ط®ط± ط¨ظ…ظ‚ط¯ط§ط±',
    'Ordered on': 'طھط§ط±ظٹط® ط§ظ„ط·ظ„ط¨:',
    'Borrowed on': 'طھط§ط±ظٹط® ط§ظ„ط§ط³طھط¹ط§ط±ط©:',
    'Return on': 'ط§ظ„ط¥ط±ط¬ط§ط¹ ظپظٹ',
    'return by': 'ط§ظ„ط¥ط±ط¬ط§ط¹ ظ‚ط¨ظ„',
    'Order #': 'ط·ظ„ط¨ ط±ظ‚ظ… ',
    'Price:': 'ط§ظ„ط³ط¹ط±:',
    'Location:': 'ط§ظ„ظ…ظˆظ‚ط¹:',
    'Payment:': 'ط§ظ„ط¯ظپط¹:',
    'Available (': 'ظ…طھظˆظپط± (',
    ' left)': ' ظ…طھط¨ظ‚ظٹ)',
    ' - coming soon': ' - ظ‚ط±ظٹط¨ط§ظ‹',
    ' days': ' ظٹظˆظ…',
    'Last ': 'ط¢ط®ط± ',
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

    if (key.startsWith('by ')) return 'ط¨ظˆط§ط³ط·ط© ${key.substring(3)}';

    String result = key;
    for (final entry in _sortedFragments) {
      result = result.replaceAll(entry.key, entry.value);
    }
    return result;
  }
}

