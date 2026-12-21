
import 'package:flutter/material.dart' hide Text;
import 'package:book_borrowing_app/shared/tr_text.dart';

import 'app_language.dart';

class LanguageButton extends StatelessWidget {
  const LanguageButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: AppLanguage.selectedLanguage,
      builder: (context, locale, _) {
        return TextButton(
          onPressed: AppLanguage.switchLanguage,
          child: Text(AppLanguage.text('change_lang')),
        );
      },
    );
  }
}

