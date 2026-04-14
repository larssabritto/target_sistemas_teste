import 'package:flutter/material.dart';
import 'package:flutter_desafio_login_grid_stats/core/theme/ds_colors.dart';

abstract final class DsTypography {
  static TextStyle titleLarge(ColorScheme scheme) => const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.w600,
      ).copyWith(color: scheme.onSurface);

  static TextStyle body(ColorScheme scheme) => const TextStyle(
        fontSize: 14,
        height: 1.4,
      ).copyWith(color: scheme.onSurface);

  static const TextStyle label = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w500,
    color: DsColors.primary,
  );
}
