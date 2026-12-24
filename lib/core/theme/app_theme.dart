import 'package:flutter/material.dart';

enum UiDensity { compact, comfortable, spacious }

class AppTheme {
  static const Color _primarySeed = Color(0xFF0F5C6E);
  static const Color _secondarySeed = Color(0xFF2B6CB0);

  static TextTheme _buildTextTheme(TextTheme base, String localeCode) {
    final fontFamily = localeCode == 'ar' ? 'IBM Plex Sans Arabic' : 'Inter';
    return base.apply(fontFamily: fontFamily);
  }

  static ThemeData light({required String localeCode}) {
    final scheme = ColorScheme.fromSeed(
      seedColor: _primarySeed,
      secondary: _secondarySeed,
      brightness: Brightness.light,
    );
    final textTheme = _buildTextTheme(ThemeData.light().textTheme, localeCode);
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      textTheme: textTheme,
      scaffoldBackgroundColor: const Color(0xFFF6F8FA),
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant.withValues(alpha: 0.6),
        thickness: 1,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.7)),
        ),
      ),
    );
  }

  static ThemeData dark({required String localeCode}) {
    final scheme = ColorScheme.fromSeed(
      seedColor: _primarySeed,
      secondary: _secondarySeed,
      brightness: Brightness.dark,
    );
    final textTheme = _buildTextTheme(ThemeData.dark().textTheme, localeCode);
    return ThemeData(
      useMaterial3: true,
      colorScheme: scheme,
      textTheme: textTheme,
      scaffoldBackgroundColor: const Color(0xFF0E1318),
      dividerTheme: DividerThemeData(
        color: scheme.outlineVariant.withValues(alpha: 0.35),
        thickness: 1,
      ),
      cardTheme: CardThemeData(
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          side: BorderSide(color: scheme.outlineVariant.withValues(alpha: 0.35)),
        ),
      ),
    );
  }

  static TextStyle tabular(TextStyle? base) {
    return (base ?? const TextStyle()).copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    );
  }

  static double rowHeight(UiDensity density) {
    switch (density) {
      case UiDensity.compact:
        return 38;
      case UiDensity.comfortable:
        return 48;
      case UiDensity.spacious:
        return 60;
    }
  }
}
