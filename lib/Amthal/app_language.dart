import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppLanguage {
  final Locale locale;
  AppLanguage(this.locale);

  static AppLanguage of(BuildContext context) {
    return Localizations.of<AppLanguage>(context, AppLanguage)!;
  }

  // ��� ����� �������� �� ����� ������
  static Future<void> saveLanguage(String langCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('app_lang', langCode);
  }

  // ��� ����� �������� ��� ��� �������
  static Future<Locale> getSavedLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    String code = prefs.getString('app_lang') ?? 'ar'; // ����� ���������� ����
    return Locale(code);
  }

  // ����� ������� (���� / �������)
  static const Map<String, Map<String, String>> _words = {
    'ar': {
      'app_name': '����� ������� �����',
      'search_hint': '���� ���� ������ �� �������...',
      'by_name': '��� ������',
      'by_category': '�������',
      'no_books': '�� ���� ����� ������',
      'change_lang': 'English',
    },
    'en': {
      'app_name': 'Book Borrowing App',
      'search_hint': 'Search by book name or category...',
      'by_name': 'Book Name',
      'by_category': 'Category',
      'no_books': 'No matching results found',
      'change_lang': '�������',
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
