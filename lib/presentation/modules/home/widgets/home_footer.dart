import 'package:flutter/material.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_colors.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_spacing.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_typography.dart';
import 'package:prova_conceito_target_sistemas/presentation/modules/home/home_strings.dart';

class HomeFooter extends StatelessWidget {
  const HomeFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Column(
      children: [
        Text(
          HomeStrings.privacyPolicy,
          style: DsTypography.labelSmall(scheme).copyWith(
            color: DsColors.onPrimary.withValues(alpha: 0.8),
            decoration: TextDecoration.underline,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: DsSpacing.sm),
        Text(
          HomeStrings.copyright,
          style: DsTypography.labelSmall(scheme).copyWith(
            color: DsColors.onPrimary.withValues(alpha: 0.7),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}
