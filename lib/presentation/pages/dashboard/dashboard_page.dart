import 'package:flutter/material.dart';
import 'package:prova_conceito_target_sistemas/core/components/ds_bottom_nav.dart';
import 'package:prova_conceito_target_sistemas/core/navigation/app_tab_navigator.dart';
import 'package:prova_conceito_target_sistemas/core/routes/app_routes.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_colors.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_spacing.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_typography.dart';
import 'package:prova_conceito_target_sistemas/presentation/pages/details/details_strings.dart';
import 'package:prova_conceito_target_sistemas/presentation/pages/details/widgets/details_rule_tile.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: DsColors.primary,
      body: ListView(
        padding: const EdgeInsets.symmetric(
          horizontal: DsSpacing.md,
          vertical: DsSpacing.xl,
        ),
        children: [
          _LogoutButton(onPressed: () => _onLogout(context)),
          const SizedBox(height: DsSpacing.sm),
          Text(
            DetailsStrings.appBarTitle,
            textAlign: TextAlign.center,
            style: DsTypography.titleLarge(
              scheme,
            ).copyWith(color: DsColors.onPrimary),
          ),
          const SizedBox(height: DsSpacing.lg),
          Text(
            DetailsStrings.implementedRulesTitle,
            style: DsTypography.bodyMedium(
              scheme,
            ).copyWith(color: DsColors.onPrimary, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: DsSpacing.sm),
          const DetailsRuleTile(
            icon: Icons.architecture_rounded,
            title: DetailsStrings.architectureRuleTitle,
            description: DetailsStrings.architectureRuleDescription,
          ),
          const DetailsRuleTile(
            icon: Icons.error_outline_rounded,
            title: DetailsStrings.failuresRuleTitle,
            description: DetailsStrings.failuresRuleDescription,
          ),
          const DetailsRuleTile(
            icon: Icons.data_object_rounded,
            title: DetailsStrings.dtoServiceRuleTitle,
            description: DetailsStrings.dtoServiceRuleDescription,
          ),
          const DetailsRuleTile(
            icon: Icons.verified_rounded,
            title: DetailsStrings.testsRuleTitle,
            description: DetailsStrings.testsRuleDescription,
          ),
        ],
      ),
      bottomNavigationBar: DsBottomNav(
        index: 0,
        onTap: (int index) => AppTabNavigator.navigate(context, index, 0),
      ),
    );
  }

  void _onLogout(BuildContext context) {
    Navigator.of(context).pushNamedAndRemoveUntil(
      AppRoutes.login,
      (Route<dynamic> route) => false,
    );
  }
}

class _LogoutButton extends StatelessWidget {
  const _LogoutButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton.icon(
        style: TextButton.styleFrom(
          foregroundColor: DsColors.onPrimary,
          padding: const EdgeInsets.symmetric(
            horizontal: DsSpacing.sm,
            vertical: 4,
          ),
          visualDensity: VisualDensity.compact,
        ),
        onPressed: onPressed,
        icon: const Icon(Icons.logout_rounded, size: 16),
        label: const Text('Sair'),
      ),
    );
  }
}
