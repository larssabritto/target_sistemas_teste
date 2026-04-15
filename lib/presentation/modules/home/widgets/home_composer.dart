import 'package:flutter/material.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_colors.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_spacing.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_typography.dart';
import 'package:prova_conceito_target_sistemas/presentation/modules/home/home_strings.dart';

class HomeComposer extends StatelessWidget {
  const HomeComposer({
    super.key,
    required this.controller,
    required this.onSubmit,
  });

  final TextEditingController controller;
  final ValueChanged<String> onSubmit;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: DsSpacing.md),
      child: Container(
        height: 56,
        padding: const EdgeInsets.only(left: DsSpacing.md, right: DsSpacing.xs),
        decoration: BoxDecoration(
          color: DsColors.onPrimary,
          borderRadius: BorderRadius.circular(DsSpacing.radiusPill),
        ),
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: controller,
                onSubmitted: onSubmit,
                textInputAction: TextInputAction.send,
                maxLines: 1,
                decoration: InputDecoration(
                  hintText: HomeStrings.draftLabel,
                  hintStyle: DsTypography.bodyMedium(
                    scheme,
                  ).copyWith(color: scheme.onSurfaceVariant),
                  border: InputBorder.none,
                  isDense: true,
                ),
              ),
            ),
            CircleAvatar(
              radius: 18,
              backgroundColor: DsColors.secondary,
              child: IconButton(
                onPressed: () => onSubmit(controller.text),
                icon: const Icon(
                  Icons.send_rounded,
                  color: DsColors.onPrimary,
                  size: 18,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
