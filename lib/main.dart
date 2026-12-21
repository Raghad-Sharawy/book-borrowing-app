
import 'package:flutter/material.dart' hide Text;
import 'package:book_borrowing_app/shared/tr_text.dart';

import 'models/user_role.dart';
import 'screens/home_screen.dart';
import 'screens/login_screen.dart';
import 'services/session_service.dart';
import 'theme/app_theme.dart';
import 'shared/app_language.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await AppThemeController.loadSavedTheme();
  final hasSession = await SessionService.hasValidSession();
  final role = hasSession ? await SessionService.getRole() : null;
  runApp(MyApp(role: role));
}

class MyApp extends StatelessWidget {
  final UserRole? role;

  const MyApp({super.key, required this.role});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: AppLanguage.selectedLanguage,
      builder: (context, locale, _) {
        return ValueListenableBuilder<bool>(
          valueListenable: AppThemeController.isDarkMode,
          builder: (context, isDark, _) {
            return MaterialApp(
              debugShowCheckedModeBanner: false,
              theme: AppTheme.light,
              darkTheme: AppTheme.dark,
              themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
              builder: (context, child) {
                // Flip the direction of the whole app and rebuild every text
                return Directionality(
                  textDirection: locale.languageCode == 'ar'
                      ? TextDirection.rtl
                      : TextDirection.ltr,
                  child: KeyedSubtree(
                    key: ValueKey(locale.languageCode),
                    child: child!,
                  ),
                );
              },
              home: role == null
                  ? const LoginScreen()
                  : HomeScreen(role: role!),
            );
          },
        );
      },
    );
  }
}

