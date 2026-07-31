import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../theme/app_colors.dart';

class DailyFocusBarChart extends StatelessWidget {
  const DailyFocusBarChart({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme =
        Theme.of(context);

    final AppLocalizations localizations =
        AppLocalizations.of(context)!;

    final ColorScheme colorScheme =
        theme.colorScheme;

    final List<String> days = <String>[
      localizations.mon,
      localizations.tue,
      localizations.wed,
      localizations.thu,
      localizations.fri,
      localizations.sat,
      localizations.sun,
    ];

    const List<double> values = <double>[
      5,
      7,
      6,
      9,
      8,
      4,
      6,
    ];

    final double highestValue =
        values.reduce(
      (
        double first,
        double second,
      ) =>
          first > second
              ? first
              : second,
    );

    final double maxY =
        highestValue <= 2
            ? 2
            : highestValue
                    .ceilToDouble() +
                1;

    final double horizontalInterval =
        maxY <= 6 ? 1 : 2;

    return LayoutBuilder(
      builder: (
        BuildContext context,
        BoxConstraints constraints,
      ) {
        final bool isSmallScreen =
            constraints.maxWidth < 360;

        final double barWidth =
            isSmallScreen ? 13 : 18;

        return SizedBox(
          height:
              isSmallScreen ? 190 : 220,
          child: BarChart(
            BarChartData(
              minY: 0,
              maxY: maxY,
              alignment:
                  BarChartAlignment.spaceAround,
              borderData:
                  FlBorderData(
                show: false,
              ),
              gridData:
                  FlGridData(
                show: true,
                drawVerticalLine: false,
                horizontalInterval:
                    horizontalInterval,
                getDrawingHorizontalLine:
                    (
                  double value,
                ) {
                  return FlLine(
                    color: colorScheme
                        .outlineVariant
                        .withValues(
                      alpha: 0.4,
                    ),
                    strokeWidth: 1,
                  );
                },
              ),
              barTouchData:
                  BarTouchData(
                enabled: true,
                touchTooltipData:
                    BarTouchTooltipData(
                  getTooltipColor:
                      (
                    BarChartGroupData
                        group,
                  ) =>
                          colorScheme
                              .inverseSurface,
                  getTooltipItem:
                      (
                    BarChartGroupData
                        group,
                    int groupIndex,
                    BarChartRodData rod,
                    int rodIndex,
                  ) {
                    if (groupIndex < 0 ||
                        groupIndex >=
                            days.length) {
                      return null;
                    }

                    return BarTooltipItem(
                      '${days[groupIndex]}\n'
                      '${rod.toY.toStringAsFixed(1)}h',
                      TextStyle(
                        color: colorScheme
                            .onInverseSurface,
                        fontSize: 11,
                        fontWeight:
                            FontWeight.w600,
                      ),
                    );
                  },
                ),
              ),
              titlesData:
                  FlTitlesData(
                topTitles:
                    const AxisTitles(
                  sideTitles:
                      SideTitles(
                    showTitles: false,
                  ),
                ),
                rightTitles:
                    const AxisTitles(
                  sideTitles:
                      SideTitles(
                    showTitles: false,
                  ),
                ),
                leftTitles:
                    AxisTitles(
                  sideTitles:
                      SideTitles(
                    showTitles: true,
                    reservedSize:
                        isSmallScreen
                            ? 22
                            : 28,
                    interval:
                        horizontalInterval,
                    getTitlesWidget:
                        (
                      double value,
                      TitleMeta meta,
                    ) {
                      if (value < 0 ||
                          value > maxY) {
                        return const SizedBox
                            .shrink();
                      }

                      return SideTitleWidget(
                        axisSide: meta.axisSide,
                        space: 4,
                        child: Text(
                          value
                              .toInt()
                              .toString(),
                          style: TextStyle(
                            color: colorScheme
                                .onSurfaceVariant,
                            fontSize:
                                isSmallScreen
                                    ? 9
                                    : 10,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                bottomTitles:
                    AxisTitles(
                  sideTitles:
                      SideTitles(
                    showTitles: true,
                    reservedSize: 28,
                    interval: 1,
                    getTitlesWidget:
                        (
                      double value,
                      TitleMeta meta,
                    ) {
                      final int index =
                          value.round();

                      if (index < 0 ||
                          index >=
                              days.length) {
                        return const SizedBox
                            .shrink();
                      }

                      return SideTitleWidget(
                        axisSide: meta.axisSide,
                        space: 7,
                        child: Text(
                          days[index],
                          maxLines: 1,
                          overflow:
                              TextOverflow
                                  .ellipsis,
                          style: TextStyle(
                            color: colorScheme
                                .onSurfaceVariant,
                            fontSize:
                                isSmallScreen
                                    ? 9
                                    : 11,
                            fontWeight:
                                FontWeight.w500,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
              barGroups:
                  List<BarChartGroupData>
                      .generate(
                values.length,
                (
                  int index,
                ) =>
                    _bar(
                  index,
                  values[index],
                  barWidth,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  BarChartGroupData _bar(
    int x,
    double y,
    double barWidth,
  ) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y,
          width: barWidth,
          borderRadius:
              const BorderRadius.vertical(
            top: Radius.circular(7),
          ),
          gradient:
              const LinearGradient(
            colors: [
              AppColors.secondary,
              AppColors.primary,
            ],
            begin:
                Alignment.bottomCenter,
            end:
                Alignment.topCenter,
          ),
        ),
      ],
    );
  }
}