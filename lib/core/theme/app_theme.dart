import 'package:flutter/material.dart';
import 'package:flutter_desafio_login_grid_stats/core/theme/ds_colors.dart';

ThemeData buildAppTheme() {
  final ColorScheme scheme = ColorScheme.fromSeed(
    seedColor: DsColors.primary,
    brightness: Brightness.light,
  ).copyWith(
    primary: DsColors.primary,
    onPrimary: DsColors.onPrimary,
    primaryContainer: DsColors.primaryLight,
    onPrimaryContainer: DsColors.secondary,
    secondary: DsColors.secondary,
    onSecondary: DsColors.onPrimary,
    secondaryContainer: DsColors.secondaryLight,
    onSecondaryContainer: DsColors.secondary,
    tertiary: DsColors.tertiary,
    onTertiary: DsColors.onPrimary,
    tertiaryContainer: DsColors.tertiaryLight,
    onTertiaryContainer: const Color(0xFF3D2922),
    surface: DsColors.surface,
    onSurface: DsColors.secondary,
    onSurfaceVariant: const Color(0xFF526866),
    error: DsColors.error,
    onError: DsColors.onPrimary,
    outline: const Color(0xFF7A908D),
    outlineVariant: DsColors.neutralLight,
    surfaceContainerHighest: DsColors.neutralLight,
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    appBarTheme: AppBarTheme(
      centerTitle: true,
      backgroundColor: scheme.surface,
      foregroundColor: scheme.onSurface,
      elevation: 0,
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      filled: true,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
  );
}
