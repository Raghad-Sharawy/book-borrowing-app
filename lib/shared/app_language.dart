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

  // English text -> Arabic text (whole strings)
  static const Map<String, String> _arabicExact = {
    'Welcome 🌸': 'أهلاً بك 🌸',
    'Your little library in your pocket': 'مكتبتك الصغيرة بجيبك',
    'Mobile number': 'رقم الموبايل',
    'Password': 'كلمة السر',
    'Login': 'تسجيل الدخول',
    "Don't have an account? Sign up now": 'ما عندك حساب؟ سجّل الآن',
    'Enter your mobile number': 'أدخل رقم الموبايل',
    'Mobile number must contain exactly 10 digits':
        'رقم الموبايل يجب أن يكون 10 خانات',
    'Number is too short, it must be 10 digits':
        'الرقم قصير، يجب أن يكون 10 خانات',
    'Enter your password': 'أدخل كلمة السر',
    'Password must be at least 6 characters':
        'كلمة السر يجب أن تكون 6 خانات على الأقل',
    'Login failed, please try again': 'فشل تسجيل الدخول، حاول مرة أخرى',
    'Create a New Account 🌸': 'إنشاء حساب جديد 🌸',
    'Name': 'الاسم',
    'Create account': 'إنشاء الحساب',
    'Enter your name': 'أدخل اسمك',
    'Mobile number must be 10 digits': 'رقم الموبايل يجب أن يكون 10 خانات',
    'Registration failed, please try again': 'فشل التسجيل، حاول مرة أخرى',
    'Books': 'الكتب',
    'Favorites': 'المفضلة',
    'My Orders': 'طلباتي',
    'Orders': 'الطلبات',
    'Add Book': 'إضافة كتاب',
    'Library Orders': 'طلبات المكتبة',
    'Categories': 'التصنيفات',
    'Something went wrong': 'حدث خطأ ما',
    'Retry': 'إعادة المحاولة',
    'No categories yet': 'لا توجد تصنيفات بعد',
    'Novels': 'روايات',
    'Science': 'علوم',
    'History': 'تاريخ',
    'Programming': 'برمجة',
    'Children': 'أطفال',
    'Art': 'فن',
    'No books in this category yet': 'لا توجد كتب في هذا التصنيف بعد',
    'Available': 'متوفر',
    'Out of stock': 'غير متوفر',
    'Description': 'الوصف',
    'Request to borrow': 'طلب استعارة',
    'Not available': 'غير متاح',
    'Notifications': 'الإشعارات',
    'No notifications': 'لا توجد إشعارات',
    'Due today': 'موعد الإرجاع اليوم',
    'My Report': 'تقريري',
    'Books borrowed': 'الكتب المستعارة',
    'Details': 'التفاصيل',
    'No borrowed books in this period': 'لا توجد كتب مستعارة في هذه الفترة',
    'Search by book name or category': 'ابحث باسم الكتاب أو التصنيف',
    'Search by book name or category...': 'ابحث باسم الكتاب أو التصنيف...',
    'Type to search': 'اكتب للبحث',
    'No results': 'لا توجد نتائج',
    'No matching books found': 'لا توجد كتب مطابقة',
    'Borrow Request': 'طلب استعارة',
    'Tap to choose the return date': 'اضغط لاختيار موعد الإرجاع',
    'Add another book': 'إضافة كتاب آخر',
    'Delivery location': 'موقع التسليم',
    'Payment information': 'معلومات الدفع',
    'Send request': 'إرسال الطلب',
    'Enter the delivery location': 'أدخل موقع التسليم',
    'Enter the payment information': 'أدخل معلومات الدفع',
    'Choose a return date for every book': 'اختر موعد إرجاع لكل كتاب',
    'Borrow request sent': 'تم إرسال طلب الاستعارة',
    'Could not send the request, please try again':
        'تعذر إرسال الطلب، حاول مرة أخرى',
    'No more books available': 'لا توجد كتب متوفرة أخرى',
    'No orders yet': 'لا توجد طلبات بعد',
    'Change status': 'تغيير الحالة',
    'Preparing': 'قيد التحضير',
    'Shipped': 'تم الإرسال',
    'Received': 'مستلمة',
    'No favorite books yet': 'لا توجد كتب مفضلة بعد',
  };

  // Parts of texts that contain numbers or dates
  static const Map<String, String> _arabicFragments = {
    'days left to return': 'يوم متبقي للإرجاع',
    'Overdue by': 'متأخر بمقدار',
    'Ordered on': 'تاريخ الطلب:',
    'Borrowed on': 'تاريخ الاستعارة:',
    'Return on': 'الإرجاع في',
    'return by': 'الإرجاع قبل',
    'Order #': 'طلب رقم ',
    'Price:': 'السعر:',
    'Location:': 'الموقع:',
    'Payment:': 'الدفع:',
    'Available (': 'متوفر (',
    ' left)': ' متبقي)',
    ' - coming soon': ' - قريباً',
    ' days': ' يوم',
    'Last ': 'آخر ',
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

    if (key.startsWith('by ')) return 'بواسطة ${key.substring(3)}';

    String result = key;
    for (final entry in _sortedFragments) {
      result = result.replaceAll(entry.key, entry.value);
    }
    return result;
  }
}
