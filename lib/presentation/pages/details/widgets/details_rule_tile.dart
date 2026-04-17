import 'package:flutter/material.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_typography.dart';

class DetailsRuleTile extends StatelessWidget {
  const DetailsRuleTile({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Card(
      child: ListTile(
        leading: Icon(icon),
        title: Text(
          title,
          style: DsTypography.bodyMedium(scheme).copyWith(
            fontWeight: FontWeight.w700,
          ),
        ),
        subtitle: Text(description, style: DsTypography.bodyMedium(scheme)),
      ),
    );
  }
}
