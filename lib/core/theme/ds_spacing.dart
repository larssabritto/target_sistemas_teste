import 'package:flutter/material.dart';

abstract final class DsSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 16;
  static const double lg = 24;
  static const double xl = 32;

  static const EdgeInsets screenPadding = EdgeInsets.all(md);
  static const EdgeInsets cardPadding = EdgeInsets.all(sm);

  static const double controlLg = 44;
  static const double iconMd = 20;
  static const double logoBadge = 74;
  static const double radiusPill = 30;
}
