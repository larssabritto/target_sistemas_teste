import 'package:flutter/material.dart';

/// Paleta do produto — primária, secundária, terciária e neutros.
abstract final class DsColors {
  // Primary — verde escuro / verde água
  static const Color primary = Color(0xFF004D47);
  static const Color primaryLight = Color(0xFF00A89A);

  // Secondary — verde profundo / verde claro
  static const Color secondary = Color(0xFF073C3A);
  static const Color secondaryLight = Color(0xFF57C2B8);

  // Tertiary — marrom avermelhado / bege rosado
  static const Color tertiary = Color(0xFFB26A55);
  static const Color tertiaryLight = Color(0xFFE7BBAA);

  // Neutral
  static const Color neutralLightest = Color(0xFFF9F9F9);
  static const Color neutralLight = Color(0xFFE8E8E8);

  // Semânticas (Material / texto sobre marcas)
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color surface = neutralLightest;
  static const Color error = Color(0xFFB3261E);
}
