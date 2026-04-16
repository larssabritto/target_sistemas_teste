import 'package:flutter/material.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_colors.dart';

abstract final class DsTypography {
  static TextStyle titleLarge(ColorScheme scheme) => TextStyle(
    fontSize: 22,
    fontWeight: FontWeight.w600,
    color: scheme.onSurface,
  );

  static TextStyle bodyMedium(ColorScheme scheme) => TextStyle(
    fontSize: 14,
    height: 1.4,
    color: scheme.onSurface,
  );

  static TextStyle labelSmall(ColorScheme scheme) => const TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: DsColors.primary,
  );

  static TextStyle overline(ColorScheme scheme) => TextStyle(
    fontSize: 10,
    letterSpacing: 1.2,
    color: scheme.onSurface,
    fontWeight: FontWeight.w600,
  );
}

