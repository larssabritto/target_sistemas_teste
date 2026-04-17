import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:prova_conceito_target_sistemas/app/dependency_injection/injection_container.dart';
import 'package:prova_conceito_target_sistemas/core/components/ds_bottom_nav.dart';
import 'package:prova_conceito_target_sistemas/core/models/details_chart_datum.dart';
import 'package:prova_conceito_target_sistemas/core/navigation/app_tab_navigator.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_colors.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_spacing.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_typography.dart';
import 'package:prova_conceito_target_sistemas/presentation/pages/details/details_strings.dart';
import 'package:prova_conceito_target_sistemas/presentation/pages/details/widgets/details_doughnut_chart.dart';
import 'package:prova_conceito_target_sistemas/presentation/pages/details/widgets/details_stat_tile.dart';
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
            final List<DetailsChartDatum> chartData = _buildChartData();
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
        onTap: (int index) => AppTabNavigator.navigate(context, index, 2),
      ),
    );
  }

  List<DetailsChartDatum> _buildChartData() {
    final ContagemLetrasDigitos contagem = _viewModel.contagemLetrasDigitos;
    final int total = contagem.letras + contagem.digitos;
    final double percentualLetras = _percentual(contagem.letras, total);
    final double percentualDigitos = _percentual(contagem.digitos, total);

    return <DetailsChartDatum>[
      DetailsChartDatum(
        label: DetailsStrings.lettersLabel,
        value: contagem.letras,
        color: DsColors.primaryLight,
        percentage: percentualLetras,
      ),
      DetailsChartDatum(
        label: DetailsStrings.digitsLabel,
        value: contagem.digitos,
        color: DsColors.tertiary,
        percentage: percentualDigitos,
      ),
    ];
  }

  double _percentual(int valor, int total) {
    if (total == 0) {
      return 0;
    }
    return valor * 100 / total;
  }
}
