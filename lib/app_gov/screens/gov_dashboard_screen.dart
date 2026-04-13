import 'dart:math' as math;

import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/shared_widgets.dart';
import '../../core/theme/app_theme.dart';
import '../../models/matcha_models.dart';
import '../../state/matcha_controller.dart';
import '../widgets/gov_widgets.dart';

class GovDashboardScreen extends ConsumerWidget {
  const GovDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final DashboardSnapshot dashboard = ref
        .watch(matchaControllerProvider)
        .dashboard;
    final int maxRanking = dashboard.resourceRanking
        .map((RankedStat stat) => stat.value)
        .fold<int>(0, math.max);
    final int maxDistrict = dashboard.districtDistribution
        .map((RankedStat stat) => stat.value)
        .fold<int>(0, math.max);

    return ListView(
      padding: const EdgeInsets.all(12),
      children: <Widget>[
        const Padding(
          padding: EdgeInsets.only(bottom: 10),
          child: Text(
            '儀表板',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800),
          ),
        ),
        LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final bool wide = constraints.maxWidth > 980;
            final double cardWidth = wide
                ? (constraints.maxWidth - 24) / 4
                : constraints.maxWidth > 620
                ? (constraints.maxWidth - 12) / 2
                : constraints.maxWidth;

            return Wrap(
              spacing: 8,
              runSpacing: 8,
              children: dashboard.kpis
                  .map(
                    (KpiMetric metric) => SizedBox(
                      width: cardWidth,
                      child: KpiCard(metric: metric),
                    ),
                  )
                  .toList(growable: false),
            );
          },
        ),
        const SizedBox(height: 8),
        LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final bool wide = constraints.maxWidth > 980;
            final double panelWidth = wide
                ? (constraints.maxWidth - 8) / 2
                : constraints.maxWidth;

            return Wrap(
              spacing: 8,
              runSpacing: 8,
              children: <Widget>[
                SizedBox(
                  width: panelWidth,
                  child: SectionCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        const Text(
                          '諮詢趨勢 - 本月每日活躍使用者',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          height: 220,
                          child: _TrendChart(points: dashboard.trend),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  width: panelWidth,
                  child: SectionCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        const Text(
                          '青年主要需求分佈',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 10),
                        SizedBox(
                          height: 220,
                          child: _DemandPieChart(slices: dashboard.demand),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 8),
        LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            final bool wide = constraints.maxWidth > 1200;
            final bool medium = constraints.maxWidth > 760;
            final double panelWidth = wide
                ? (constraints.maxWidth - 16) / 3
                : medium
                ? (constraints.maxWidth - 8) / 2
                : constraints.maxWidth;

            return Wrap(
              spacing: 8,
              runSpacing: 8,
              children: <Widget>[
                SizedBox(
                  width: panelWidth,
                  child: SectionCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        const Text(
                          '資源熱度排行',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ...dashboard.resourceRanking.map(
                          (RankedStat stat) => RankedBar(
                            label: stat.label,
                            value: stat.value,
                            max: maxRanking,
                            color: AppPalette.iris,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  width: panelWidth,
                  child: SectionCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        const Text(
                          '媒合漏斗 - 本月',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ...dashboard.funnel.map(
                          (FunnelStage stage) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: LabelledProgressBar(
                              label: '${stage.label} ${stage.value}',
                              value: stage.value / dashboard.funnel.first.value,
                              valueLabel: stage.rateLabel,
                              color: AppPalette.iris,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SizedBox(
                  width: panelWidth,
                  child: SectionCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        const Text(
                          '使用者地區分佈',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 12),
                        ...dashboard.districtDistribution.map(
                          (RankedStat stat) => RankedBar(
                            label: stat.label,
                            value: stat.value,
                            max: maxDistrict,
                            color: stat.label == '其他'
                                ? Colors.grey
                                : AppPalette.iris.withValues(alpha: 0.78),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}

class _TrendChart extends StatelessWidget {
  const _TrendChart({required this.points});

  final List<TrendPoint> points;

  @override
  Widget build(BuildContext context) {
    return LineChart(
      LineChartData(
        minY:
            points.map((TrendPoint point) => point.value).reduce(math.min) - 8,
        maxY:
            points.map((TrendPoint point) => point.value).reduce(math.max) + 8,
        gridData: FlGridData(
          show: true,
          drawVerticalLine: false,
          getDrawingHorizontalLine: (double value) =>
              const FlLine(color: AppPalette.softGrey, strokeWidth: 1),
        ),
        borderData: FlBorderData(
          show: true,
          border: Border.all(color: AppPalette.border),
        ),
        titlesData: FlTitlesData(
          rightTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          topTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          leftTitles: const AxisTitles(
            sideTitles: SideTitles(showTitles: false),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 32,
              interval: 5,
              getTitlesWidget: (double value, TitleMeta meta) {
                final int index = value.round();
                if (index < 0 || index >= points.length) {
                  return const SizedBox.shrink();
                }
                if (index % 5 != 0 && index != points.length - 1) {
                  return const SizedBox.shrink();
                }
                return SideTitleWidget(
                  axisSide: meta.axisSide,
                  child: Text(
                    points[index].day,
                    style: const TextStyle(fontSize: 11),
                  ),
                );
              },
            ),
          ),
        ),
        lineBarsData: <LineChartBarData>[
          LineChartBarData(
            isCurved: true,
            color: AppPalette.iris,
            barWidth: 2.7,
            dotData: const FlDotData(show: false),
            belowBarData: BarAreaData(
              show: true,
              color: AppPalette.iris.withValues(alpha: 0.08),
            ),
            spots: List<FlSpot>.generate(
              points.length,
              (int index) => FlSpot(index.toDouble(), points[index].value),
            ),
          ),
        ],
      ),
    );
  }
}

class _DemandPieChart extends StatelessWidget {
  const _DemandPieChart({required this.slices});

  final List<DemandSlice> slices;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          flex: 6,
          child: PieChart(
            PieChartData(
              centerSpaceRadius: 36,
              sectionsSpace: 0,
              sections: slices
                  .map(
                    (DemandSlice slice) => PieChartSectionData(
                      value: slice.value,
                      color: slice.color,
                      radius: 52,
                      title: '',
                    ),
                  )
                  .toList(growable: false),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          flex: 7,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: slices
                .map(
                  (DemandSlice slice) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: <Widget>[
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: slice.color,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            '${slice.label} ${slice.value.toStringAsFixed(0)}%',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
                .toList(growable: false),
          ),
        ),
      ],
    );
  }
}
