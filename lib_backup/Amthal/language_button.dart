import 'package:flutter/material.dart';
import 'app_language.dart';

class LanguageToggleButton extends StatelessWidget {
  final Function(Locale) onLanguageChanged;

  const LanguageToggleButton({super.key, required this.onLanguageChanged});

  @override
  Widget build(BuildContext context) {
    final currentLang = Localizations.localeOf(context).languageCode;

    return TextButton.icon(
      onPressed: () async {
        final newLocale = currentLang == 'ar' ? const Locale('en') : const Locale('ar');
        await AppLanguage.saveLanguage(newLocale.languageCode);
        onLanguageChanged(newLocale);
      },
      icon: const Icon(Icons.language, color: Colors.white),
      label: Text(
        AppLanguage.of(context).tr('change_lang'),
        style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
  }
}
