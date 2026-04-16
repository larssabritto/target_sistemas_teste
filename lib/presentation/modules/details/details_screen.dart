import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:prova_conceito_target_sistemas/app/dependency_injection/injection_container.dart';
import 'package:prova_conceito_target_sistemas/core/components/ds_bottom_nav.dart';
import 'package:prova_conceito_target_sistemas/core/models/details_chart_datum.dart';
import 'package:prova_conceito_target_sistemas/core/routes/app_routes.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_colors.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_spacing.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_typography.dart';
import 'package:prova_conceito_target_sistemas/presentation/modules/details/details_strings.dart';
import 'package:prova_conceito_target_sistemas/presentation/modules/details/widgets/details_doughnut_chart.dart';
import 'package:prova_conceito_target_sistemas/presentation/modules/details/widgets/details_stat_tile.dart';
import 'package:prova_conceito_target_sistemas/presentation/stores/grid_store.dart';
import 'package:prova_conceito_target_sistemas/presentation/viewmodels/grid_view_model.dart';

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key, this.viewModel});

  final GridViewModel? viewModel;

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  late final GridViewModel _viewModel;

  @override
  void initState() {
    super.initState();
    _viewModel = widget.viewModel ?? serviceLocator<GridViewModel>();
    _viewModel.carregar();
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme scheme = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: DsColors.primary,
      body: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: DsSpacing.md,
          vertical: DsSpacing.xl,
        ),
        child: Observer(
          builder: (_) {
            if (_viewModel.mensagemErro != null) {
              return Center(child: Text(_viewModel.mensagemErro!));
            }
            final ContagemLetrasDigitos contagem = _viewModel.contagemLetrasDigitos;
            final int total = contagem.letras + contagem.digitos;
            final List<DetailsChartDatum> chartData = <DetailsChartDatum>[
              DetailsChartDatum(
                label: DetailsStrings.lettersLabel,
                value: contagem.letras,
                color: DsColors.primaryLight,
                percentage: total == 0 ? 0 : (contagem.letras * 100 / total),
              ),
              DetailsChartDatum(
                label: DetailsStrings.digitsLabel,
                value: contagem.digitos,
                color: DsColors.tertiary,
                percentage: total == 0 ? 0 : (contagem.digitos * 100 / total),
              ),
            ];
            return ListView(
              children: <Widget>[
                Text(
                  textAlign: TextAlign.center,
                  DetailsStrings.appBarTitle,
                  style: DsTypography.titleLarge(
                    scheme,
                  ).copyWith(color: DsColors.onPrimary),
                ),
                const SizedBox(height: DsSpacing.lg),
                Text(
                  DetailsStrings.dynamicIndicatorsTitle,
                  style: DsTypography.bodyMedium(
                    scheme,
                  ).copyWith(color: DsColors.onPrimary, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: DsSpacing.sm),
                DetailsStatTile(
                  label: DetailsStrings.rowCountLabel,
                  value: '${_viewModel.contagemLinhas}',
                ),
                DetailsStatTile(
                  label: DetailsStrings.totalEditsLabel,
                  value: '${_viewModel.totalEdicoes}',
                ),
                DetailsStatTile(
                  label: DetailsStrings.totalCharactersLabel,
                  value: '${_viewModel.totalCaracteres}',
                ),
                const SizedBox(height: DsSpacing.lg),
                Text(
                  DetailsStrings.chartTitle,
                  style: DsTypography.bodyMedium(
                    scheme,
                  ).copyWith(color: DsColors.onPrimary, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: DsSpacing.sm),
                DetailsDoughnutChart(data: chartData),
              ],
            );
          },
        ),
      ),
      bottomNavigationBar: DsBottomNav(
        index: 2,
        onTap: (int index) {
          switch (index) {
            case 0:
              Navigator.of(context).pushNamed(AppRoutes.dashboard);
              return;
            case 1:
              Navigator.of(context).pushNamed(AppRoutes.home);
              return;
            case 2:
              return;
          }
        },
      ),
    );
  }
}
