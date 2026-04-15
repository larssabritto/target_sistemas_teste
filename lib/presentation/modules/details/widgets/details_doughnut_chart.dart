import 'package:flutter/material.dart';
import 'package:prova_conceito_target_sistemas/core/models/details_chart_datum.dart';
import 'package:prova_conceito_target_sistemas/core/theme/ds_colors.dart';
import 'package:syncfusion_flutter_charts/charts.dart';

class DetailsDoughnutChart extends StatelessWidget {
  const DetailsDoughnutChart({super.key, required this.data});

  final List<DetailsChartDatum> data;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 260,
      child: SfCircularChart(
        legend: const Legend(
          isVisible: true,
          position: LegendPosition.bottom,
          textStyle: TextStyle(color: DsColors.onPrimary),
        ),
        series: <CircularSeries<DetailsChartDatum, String>>[
          DoughnutSeries<DetailsChartDatum, String>(
            dataSource: data,
            xValueMapper: (DetailsChartDatum datum, _) => datum.label,
            yValueMapper: (DetailsChartDatum datum, _) => datum.value,
            pointColorMapper: (DetailsChartDatum datum, _) => datum.color,
            dataLabelMapper: (DetailsChartDatum datum, _) =>
                '${datum.percentage.toStringAsFixed(1)}%',
            dataLabelSettings: const DataLabelSettings(
              isVisible: true,
              textStyle: TextStyle(
                color: DsColors.onPrimary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
