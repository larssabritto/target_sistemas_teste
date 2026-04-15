import 'package:flutter/material.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_colors.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_spacing.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_typography.dart';

ThemeData buildAppTheme() {
  const ColorScheme scheme = ColorScheme(
    brightness: Brightness.light,
    primary: DsColors.primary,
    onPrimary: DsColors.onPrimary,
    primaryContainer: DsColors.primaryLight,
    onPrimaryContainer: DsColors.onPrimary,
    secondary: DsColors.secondary,
    onSecondary: DsColors.onPrimary,
    secondaryContainer: DsColors.secondaryLight,
    onSecondaryContainer: DsColors.onPrimary,
    tertiary: DsColors.tertiary,
    onTertiary: DsColors.onPrimary,
    tertiaryContainer: DsColors.tertiaryLight,
    onTertiaryContainer: DsColors.onPrimary,
    error: DsColors.error,
    onError: DsColors.onPrimary,
    surface: DsColors.surface,
    onSurface: DsColors.secondary,
    outline: DsColors.neutralLight,
    shadow: DsColors.neutralLight,
    surfaceTint: DsColors.primary,
  );
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    textTheme: TextTheme(
      titleLarge: DsTypography.titleLarge(scheme),
      bodyMedium: DsTypography.bodyMedium(scheme),
      labelSmall: DsTypography.labelSmall(scheme),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(DsSpacing.md),
      ),
      filled: true,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        padding: const EdgeInsets.symmetric(
          horizontal: DsSpacing.lg,
          vertical: DsSpacing.md,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(DsSpacing.md),
        ),
      ),
    ),
  );
}
