import 'package:flutter/material.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_typography.dart';

class DetailsStatTile extends StatelessWidget {
  const DetailsStatTile({super.key, required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Card(
      child: ListTile(
        title: Text(label, style: DsTypography.bodyMedium(scheme)),
        trailing: Text(
          value,
          style: DsTypography.titleLarge(scheme).copyWith(fontSize: 18),
        ),
      ),
    );
  }
}
