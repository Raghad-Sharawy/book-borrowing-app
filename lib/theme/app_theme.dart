
import 'package:flutter/material.dart' hide Text;
import 'package:book_borrowing_app/shared/tr_text.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppColors {
  // Keep the existing light-mode identity of the app.
  static const Color primary = Color(0xFF1E3A8A);
  static const Color secondary = Color(0xFF3B82F6);
  static const Color background = Color(0xFFF1F5FF);

  // Dark mode uses a near-black base with lavender/purple accents.
  static const Color darkBackground = Color(0xFF101014);
  static const Color darkSurface = Color(0xFF1C1A24);
  static const Color darkPrimary = Color(0xFFB794F4);
  static const Color darkSecondary = Color(0xFFD8C2FF);
}

class AppThemeController {
  AppThemeController._();

  static const String _preferenceKey = 'is_dark_mode';
  static final ValueNotifier<bool> isDarkMode = ValueNotifier<bool>(false);

  static Future<void> loadSavedTheme() async {
    final preferences = await SharedPreferences.getInstance();
    isDarkMode.value = preferences.getBool(_preferenceKey) ?? false;
  }

  static Future<void> toggle() async {
    final nextValue = !isDarkMode.value;
    isDarkMode.value = nextValue;
    final preferences = await SharedPreferences.getInstance();
    await preferences.setBool(_preferenceKey, nextValue);
  }
}

class AppThemeToggle extends StatelessWidget {
  const AppThemeToggle({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: AppThemeController.isDarkMode,
      builder: (context, isDark, _) {
        return IconButton(
          tooltip: isDark ? 'Switch to light mode' : 'Switch to dark mode',
          onPressed: () {
            AppThemeController.toggle();
          },
          icon: Icon(isDark ? Icons.light_mode : Icons.dark_mode),
        );
      },
    );
  }
}

class AppTheme {
  static ThemeData get light {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.primary,
      brightness: Brightness.light,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: colorScheme.copyWith(surface: Colors.white),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.primary,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 1,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }

  static ThemeData get dark {
    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.darkPrimary,
      brightness: Brightness.dark,
    ).copyWith(
      primary: AppColors.darkPrimary,
      onPrimary: const Color(0xFF241637),
      secondary: AppColors.darkSecondary,
      onSecondary: const Color(0xFF241637),
      surface: AppColors.darkSurface,
      onSurface: const Color(0xFFF4EFFA),
      surfaceTint: AppColors.darkPrimary,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.darkBackground,
      colorScheme: colorScheme,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.darkBackground,
        foregroundColor: AppColors.darkSecondary,
        elevation: 0,
      ),
      cardTheme: CardThemeData(
        color: AppColors.darkSurface,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.darkSurface,
        labelStyle: const TextStyle(color: AppColors.darkSecondary),
        prefixIconColor: AppColors.darkPrimary,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.darkPrimary,
          foregroundColor: const Color(0xFF241637),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
      navigationBarTheme: const NavigationBarThemeData(
        backgroundColor: AppColors.darkSurface,
        indicatorColor: Color(0xFF49365F),
      ),
      chipTheme: const ChipThemeData(
        backgroundColor: AppColors.darkSurface,
        selectedColor: Color(0xFF49365F),
        labelStyle: TextStyle(color: Color(0xFFF4EFFA)),
      ),
    );
  }
}

