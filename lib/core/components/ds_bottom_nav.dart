import 'package:flutter/material.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_colors.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_typography.dart';

class DsBottomNav extends StatelessWidget {
  const DsBottomNav({super.key, required this.index, this.onTap});

  final int index;
  final ValueChanged<int>? onTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return BottomNavigationBar(
      currentIndex: index,
      onTap: onTap,
      selectedItemColor: DsColors.primary,
      unselectedItemColor: scheme.onSurfaceVariant,
      selectedLabelStyle: DsTypography.labelSmall(scheme),
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.dashboard_outlined),
          label: 'Dashboard',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.edit_note_rounded),
          label: 'Editor',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.analytics_outlined),
          label: 'Detalhes',
        ),
      ],
    );
  }
}
