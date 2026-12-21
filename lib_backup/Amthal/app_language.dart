import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppLanguage {
  final Locale locale;
  AppLanguage(this.locale);

  static AppLanguage of(BuildContext context) {
    return Localizations.of<AppLanguage>(context, AppLanguage)!;
  }

  // حفظ اللغة المختارة في ذاكرة الهاتف
  static Future<void> saveLanguage(String langCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('app_lang', langCode);
  }

  // جلب اللغة المحفوظة عند فتح التطبيق
  static Future<Locale> getSavedLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    String code = prefs.getString('app_lang') ?? 'ar'; // اللغة الافتراضية عربي
    return Locale(code);
  }

  // قاموس الكلمات (عربي / إنكليزي)
  static const Map<String, Map<String, String>> _words = {
    'ar': {
      'app_name': 'تطبيق استعارة الكتب',
      'search_hint': 'ابحث باسم الكتاب أو التصنيف...',
      'by_name': 'اسم الكتاب',
      'by_category': 'التصنيف',
      'no_books': 'لا توجد نتائج مطابقة',
      'change_lang': 'English',
    },
    'en': {
      'app_name': 'Book Borrowing App',
      'search_hint': 'Search by book name or category...',
      'by_name': 'Book Name',
      'by_category': 'Category',
      'no_books': 'No matching results found',
      'change_lang': 'العربية',
    },
  };

  String tr(String key) {
    return _words[locale.languageCode]?[key] ?? key;
  }
}

class AppLanguageDelegate extends LocalizationsDelegate<AppLanguage> {
  const AppLanguageDelegate();

  @override
  bool isSupported(Locale locale) => ['ar', 'en'].contains(locale.languageCode);

  @override
  Future<AppLanguage> load(Locale locale) async => AppLanguage(locale);

  @override
  bool shouldReload(AppLanguageDelegate old) => false;
}
