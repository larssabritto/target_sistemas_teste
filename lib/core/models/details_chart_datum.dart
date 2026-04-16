import 'package:flutter/material.dart';

class DetailsChartDatum {
  const DetailsChartDatum({
    required this.label,
    required this.value,
    required this.color,
    required this.percentage,
  });

  final String label;
  final int value;
  final Color color;
  final double percentage;
}
