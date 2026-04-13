import 'package:flutter/material.dart';

class AppPalette {
  static const Color ink = Color(0xFF272632);
  static const Color paper = Color(0xFFF6F4EF);
  static const Color panel = Color(0xFFFFFFFF);
  static const Color border = Color(0xFFDCD8D1);

  static const Color iris = Color(0xFF7A72EA);
  static const Color mint = Color(0xFF23A87C);
  static const Color amber = Color(0xFFC7851B);
  static const Color rose = Color(0xFFD95383);
  static const Color softGrey = Color(0xFFE8E6E2);
}

class AppTheme {
  static ThemeData light() {
    const ColorScheme colorScheme = ColorScheme.light(
      primary: AppPalette.iris,
      secondary: AppPalette.mint,
      tertiary: AppPalette.amber,
      surface: AppPalette.panel,
      error: Color(0xFFB33A3A),
      onPrimary: Colors.white,
      onSecondary: Colors.white,
      onSurface: AppPalette.ink,
      outline: AppPalette.border,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      fontFamily: 'Noto Sans TC',
      scaffoldBackgroundColor: AppPalette.paper,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppPalette.paper,
        foregroundColor: AppPalette.ink,
        elevation: 0,
        centerTitle: false,
      ),
      cardTheme: CardThemeData(
        color: AppPalette.panel,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: AppPalette.border),
        ),
        margin: EdgeInsets.zero,
      ),
      chipTheme: ChipThemeData(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        side: const BorderSide(color: AppPalette.border),
        labelStyle: const TextStyle(fontWeight: FontWeight.w600),
        backgroundColor: AppPalette.panel,
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: AppPalette.panel,
        indicatorColor: AppPalette.iris.withValues(alpha: 0.14),
        labelTextStyle: const WidgetStatePropertyAll<TextStyle>(
          TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      navigationRailTheme: NavigationRailThemeData(
        backgroundColor: AppPalette.panel,
        indicatorColor: AppPalette.iris.withValues(alpha: 0.14),
        selectedIconTheme: const IconThemeData(color: AppPalette.iris),
        selectedLabelTextStyle: const TextStyle(
          color: AppPalette.iris,
          fontWeight: FontWeight.w700,
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppPalette.panel,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 12,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppPalette.border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppPalette.border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppPalette.iris, width: 1.5),
        ),
      ),
      dataTableTheme: DataTableThemeData(
        headingRowColor: const WidgetStatePropertyAll(Color(0xFFF1EFEA)),
        headingTextStyle: const TextStyle(
          fontWeight: FontWeight.w700,
          color: AppPalette.ink,
        ),
        dataTextStyle: const TextStyle(color: AppPalette.ink),
        dividerThickness: 0.5,
      ),
    );
  }
}
