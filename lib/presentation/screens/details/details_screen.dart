import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_desafio_login_grid_stats/core/di/injection_container.dart';
import 'package:flutter_desafio_login_grid_stats/core/theme/ds_spacing.dart';
import 'package:flutter_desafio_login_grid_stats/presentation/stores/grid_store.dart';
import 'package:flutter_mobx/flutter_mobx.dart';

class DetailsScreen extends StatefulWidget {
  const DetailsScreen({super.key, this.store});

  final GridStore? store;

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  late final GridStore _store;

  @override
  void initState() {
    super.initState();
    _store = widget.store ?? sl<GridStore>();
    _store.load();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Estatísticas')),
      body: Padding(
        padding: const EdgeInsets.all(DsSpacing.md),
        child: Observer(
          builder: (_) {
            if (_store.errorMessage != null) {
              return Center(child: Text(_store.errorMessage!));
            }
            final LetterDigitCount ld = _store.letterDigitCount;
            final ColorScheme scheme = Theme.of(context).colorScheme;
            return ListView(
              children: <Widget>[
                _StatTile(
                  label: 'Linhas na grade',
                  value: '${_store.rowCount}',
                ),
                _StatTile(
                  label: 'Total de edições',
                  value: '${_store.totalEdits}',
                ),
                _StatTile(
                  label: 'Total de caracteres',
                  value: '${_store.totalCharacters}',
                ),
                const SizedBox(height: DsSpacing.lg),
                Text(
                  'Letras x números',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: DsSpacing.sm),
                SizedBox(
                  height: 220,
                  child: BarChart(
                    BarChartData(
                      alignment: BarChartAlignment.spaceAround,
                      maxY: (ld.letters + ld.digits) > 0
                          ? (ld.letters + ld.digits).toDouble()
                          : 1,
                      barGroups: <BarChartGroupData>[
                        BarChartGroupData(
                          x: 0,
                          barRods: <BarChartRodData>[
                            BarChartRodData(
                              toY: ld.letters.toDouble(),
                              width: 28,
                              color: scheme.primary,
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(6),
                              ),
                            ),
                          ],
                        ),
                        BarChartGroupData(
                          x: 1,
                          barRods: <BarChartRodData>[
                            BarChartRodData(
                              toY: ld.digits.toDouble(),
                              width: 28,
                              color: scheme.tertiary,
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(6),
                              ),
                            ),
                          ],
                        ),
                      ],
                      titlesData: FlTitlesData(
                        bottomTitles: AxisTitles(
                          sideTitles: SideTitles(
                            showTitles: true,
                            getTitlesWidget: (double value, TitleMeta meta) {
                              const TextStyle style = TextStyle(fontSize: 12);
                              switch (value.toInt()) {
                                case 0:
                                  return const Padding(
                                    padding: EdgeInsets.only(top: 8),
                                    child: Text('Letras', style: style),
                                  );
                                case 1:
                                  return const Padding(
                                    padding: EdgeInsets.only(top: 8),
                                    child: Text('Números', style: style),
                                  );
                                default:
                                  return const SizedBox.shrink();
                              }
                            },
                          ),
                        ),
                        leftTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        topTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                        rightTitles: const AxisTitles(
                          sideTitles: SideTitles(showTitles: false),
                        ),
                      ),
                      gridData: const FlGridData(show: false),
                      borderData: FlBorderData(show: false),
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        title: Text(label),
        trailing: Text(
          value,
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ),
    );
  }
}
