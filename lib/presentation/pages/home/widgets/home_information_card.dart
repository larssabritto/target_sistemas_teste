import 'package:flutter/material.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_colors.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_spacing.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_typography.dart';
import 'package:prova_conceito_target_sistemas/domain/entities/grid_item_entity.dart';
import 'package:prova_conceito_target_sistemas/presentation/pages/home/home_strings.dart';

class HomeInformationCard extends StatelessWidget {
  const HomeInformationCard({
    super.key,
    required this.item,
    required this.contentText,
    required this.errorMessage,
    required this.onEdit,
    required this.onDelete,
  });

  final GridItemEntity? item;
  final String contentText;
  final String? errorMessage;
  final VoidCallback onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: DsSpacing.md),
      decoration: BoxDecoration(
        color: DsColors.onPrimary,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: DsSpacing.md,
              vertical: DsSpacing.md,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    item?.text ?? HomeStrings.defaultCardTitle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: DsTypography.bodyMedium(
                      scheme,
                    ).copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.edit, size: 18),
                  onPressed: onEdit,
                ),
                IconButton(
                  icon: const Icon(Icons.cancel, color: Colors.red, size: 18),
                  onPressed: onDelete,
                ),
              ],
            ),
          ),
          Container(
            height: 180,
            width: double.infinity,
            color: DsColors.neutralLightest,
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: DsSpacing.md),
            child: Text(
              errorMessage ??
                  (contentText.isEmpty
                      ? HomeStrings.emptyCardMessage
                      : contentText),
              textAlign: TextAlign.center,
              style: DsTypography.bodyMedium(scheme).copyWith(
                color: errorMessage != null ? scheme.error : scheme.onSurfaceVariant,
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
