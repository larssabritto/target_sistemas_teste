import 'package:flutter/material.dart';

abstract final class LoginThemeTokens {
  static Color subtitle(ColorScheme scheme) =>
      scheme.onPrimary.withValues(alpha: 0.55);

  static Color footerPrimary(ColorScheme scheme) =>
      scheme.onPrimary.withValues(alpha: 0.72);

  static Color footerSecondary(ColorScheme scheme) =>
      scheme.onPrimary.withValues(alpha: 0.5);
}
