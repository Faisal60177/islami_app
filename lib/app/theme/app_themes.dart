import 'package:flutter/material.dart';

class AppThemeOption {
  final String id;
  final String name;
  final String emoji;
  final Color primary;
  final Color background;
  final Color surface;
  final Color accent;
  final Color textHigh;
  final Color textLow;
  final Color cardColor;
  final Color danger;
  final bool isDark;

  const AppThemeOption({
    required this.id,
    required this.name,
    required this.emoji,
    required this.primary,
    required this.background,
    required this.surface,
    required this.accent,
    required this.textHigh,
    required this.textLow,
    required this.cardColor,
    required this.danger,
    required this.isDark,
  });
}

const List<AppThemeOption> appThemes = [
  AppThemeOption(
    id: 'dark',
    name: 'Dark Forest',
    emoji: '🌿',
    primary: Color(0xFF4CAF82),
    background: Color(0xFF013220),
    surface: Color(0xFF0D2E1C),
    accent: Color(0xFF4CAF82),
    textHigh: Color(0xFFE8F5EC),
    textLow: Color(0xFFAACBB9),
    cardColor: Color(0xFF0A3D25),
    danger: Color(0xFFE4826E),
    isDark: true,
  ),

  AppThemeOption(
    id: 'midnight',
    name: 'Midnight Blue',
    emoji: '🌙',
    primary: Color(0xFF6594F0),
    background: Color(0xFF020B1A),
    surface: Color(0xFF0D1B2E),
    accent: Color(0xFF6594F0),
    textHigh: Color(0xFFE8EFF8),
    textLow: Color(0xFF8EAEC9),
    cardColor: Color(0xFF0A213A),
    danger: Color(0xFFF16B68),
    isDark: true,
  ),

  AppThemeOption(
    id: 'desert',
    name: 'Desert Gold',
    emoji: '🏜️',
    primary: Color(0xFFD4AF37),
    background: Color(0xFF1A1200),
    surface: Color(0xFF2A1E00),
    accent: Color(0xFFD4AF37),
    textHigh: Color(0xFFF5EDD4),
    textLow: Color(0xFFBEA86D),
    cardColor: Color(0xFF221900),
    danger: Color(0xFFDE7A55),
    isDark: true,
  ),

  AppThemeOption(
    id: 'rose',
    name: 'Rose Dusk',
    emoji: '🌹',
    primary: Color(0xFFE07A8F),
    background: Color(0xFF1A0A10),
    surface: Color(0xFF2E1020),
    accent: Color(0xFFE07A8F),
    textHigh: Color(0xFFF5E0E7),
    textLow: Color(0xFFC799A4),
    cardColor: Color(0xFF240D18),
    danger: Color(0xFFE7717F),
    isDark: true,
  ),

  AppThemeOption(
    id: 'light',
    name: 'Light Ivory',
    emoji: '☀️',
    primary: Color(0xFF256448),
    background: Color(0xFFF5F5F0),
    surface: Color(0xFFFFFFFF),
    accent: Color(0xFF2B6349),
    textHigh: Color(0xFF1A2D22),
    textLow: Color(0xFF405749),
    cardColor: Color(0xFFEEF5F0),
    danger: Color(0xFFA23024),
    isDark: false,
  ),

  AppThemeOption(
    id: 'ocean',
    name: 'Ocean Teal',
    emoji: '🌊',
    primary: Color(0xFF26C6DA),
    background: Color(0xFF011520),
    surface: Color(0xFF082030),
    accent: Color(0xFF26C6DA),
    textHigh: Color(0xFFDDF5F8),
    textLow: Color(0xFF83B5C1),
    cardColor: Color(0xFF0A2535),
    danger: Color(0xFFE3756C),
    isDark: true,
  ),
];

AppThemeOption getThemeById(String id) {
  return appThemes.firstWhere((t) => t.id == id, orElse: () => appThemes.first);
}

Color _onColor(Color color) =>
    color.computeLuminance() > 0.179 ? Colors.black : Colors.white;

ThemeData buildThemeData(AppThemeOption theme) {
  final brightness = theme.isDark ? Brightness.dark : Brightness.light;

  final colorScheme = ColorScheme(
    brightness: brightness,
    primary: theme.primary,
    onPrimary: _onColor(theme.primary),
    secondary: theme.accent,
    onSecondary: _onColor(theme.accent),
    error: theme.danger,
    onError: _onColor(theme.danger),
    surface: theme.surface,
    onSurface: theme.textHigh,
    onSurfaceVariant: theme.textLow,
    surfaceContainerLowest: theme.surface,
    surfaceContainerLow: theme.cardColor,
    surfaceContainer: theme.cardColor,
    surfaceContainerHigh: theme.cardColor,
    surfaceContainerHighest: theme.cardColor,
    outline: theme.textLow,
    outlineVariant: theme.textLow.withValues(alpha: 0.4),
  );

  return ThemeData(
    brightness: brightness,
    colorScheme: colorScheme,
    scaffoldBackgroundColor: theme.background,
    primaryColor: theme.primary,
    appBarTheme: AppBarTheme(
      backgroundColor: theme.surface,
      foregroundColor: theme.textHigh,
      elevation: 0,
    ),
    cardColor: theme.cardColor,
    cardTheme: CardThemeData(color: theme.cardColor),
    dividerColor: theme.textLow.withValues(alpha: 0.2),
    textTheme: TextTheme(
      bodyLarge: TextStyle(color: theme.textHigh),
      bodyMedium: TextStyle(color: theme.textHigh),
      bodySmall: TextStyle(color: theme.textLow),
    ),
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
            ? colorScheme.onSecondary
            : theme.textLow,
      ),
      trackColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
            ? theme.accent
            : theme.cardColor,
      ),
      trackOutlineColor: WidgetStateProperty.resolveWith(
            (states) => states.contains(WidgetState.selected)
            ? theme.accent
            : theme.textLow,
      ),
    ),
  );
}