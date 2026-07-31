import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../theme/app_colors.dart';

class MonthlyFocusChart extends StatelessWidget {
  final Map<String, double> monthlyData;

  const MonthlyFocusChart({
    super.key,
    required this.monthlyData,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme =
        Theme.of(context);

    final AppLocalizations localizations =
        AppLocalizations.of(context)!;

    final ColorScheme colorScheme =
        theme.colorScheme;

    final List<MapEntry<String, double>>
        entries =
        monthlyData.entries.toList();

    if (entries.isEmpty) {
      return _buildNoDataState(
        colorScheme,
        localizations,
      );
    }

    final List<double> values =
        entries
            .map(
              (
                MapEntry<String, double>
                    entry,
              ) =>
                  entry.value / 60,
            )
            .toList();

    final bool hasFocusData =
        values.any(
      (
        double value,
      ) =>
          value > 0,
    );

    if (!hasFocusData) {
      return _buildNoDataState(
        colorScheme,
        localizations,
      );
    }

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
        highestValue < 1
            ? 1
            : highestValue * 1.25;

    final int labelInterval =
        entries.length > 8
            ? 2
            : 1;

    return Padding(
      padding:
          const EdgeInsets.only(
        top: 8,
        right: 6,
        bottom: 2,
        left: 2,
      ),
      child: LineChart(
        LineChartData(
          minX: 0,
          maxX:
              (values.length - 1)
                  .toDouble(),
          minY: 0,
          maxY: maxY,
          clipData:
              const FlClipData.all(),
          gridData: FlGridData(
            show: true,
            drawVerticalLine: false,
            horizontalInterval:
                maxY / 4,
            getDrawingHorizontalLine:
                (
              double value,
            ) {
              return FlLine(
                color:
                    colorScheme.outlineVariant
                        .withValues(
                  alpha: 0.25,
                ),
                strokeWidth: 1,
              );
            },
          ),
          borderData:
              FlBorderData(
            show: false,
          ),
          lineTouchData:
              LineTouchData(
            enabled: true,
            touchTooltipData:
                LineTouchTooltipData(
              getTooltipColor:
                  (
                LineBarSpot spot,
              ) =>
                      colorScheme.surface,
              getTooltipItems:
                  (
                List<LineBarSpot>
                    touchedSpots,
              ) {
                return touchedSpots
                    .map(
                      (
                        LineBarSpot spot,
                      ) {
                        final int index =
                            spot.x.round();

                        if (index < 0 ||
                            index >=
                                entries.length) {
                          return null;
                        }

                        final String month =
                            _localizedMonth(
                          localizations,
                          entries[index].key,
                        );

                        final String hours =
                            spot.y
                                .toStringAsFixed(
                          spot.y >= 10
                              ? 0
                              : 1,
                        );

                        return LineTooltipItem(
                          '$month\n$hours h',
                          TextStyle(
                            color:
                                colorScheme.onSurface,
                            fontSize: 11,
                            fontWeight:
                                FontWeight.w700,
                          ),
                        );
                      },
                    )
                    .toList();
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
            leftTitles:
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
            bottomTitles:
                AxisTitles(
              sideTitles:
                  SideTitles(
                showTitles: true,
                reservedSize: 24,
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
                          entries.length) {
                    return const SizedBox
                        .shrink();
                  }

                  if (index %
                          labelInterval !=
                      0) {
                    return const SizedBox
                        .shrink();
                  }

                  return SideTitleWidget(
                    axisSide: meta.axisSide,
                    space: 6,
                    child: Text(
                      _localizedMonth(
                        localizations,
                        entries[index].key,
                      ),
                      style: TextStyle(
                        color: colorScheme
                            .onSurfaceVariant,
                        fontSize: 9,
                        fontWeight:
                            FontWeight.w600,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          lineBarsData: [
            LineChartBarData(
              isCurved: true,
              curveSmoothness: 0.3,
              preventCurveOverShooting:
                  true,
              barWidth: 2.5,
              color:
                  AppColors.primaryLight,
              isStrokeCapRound: true,
              dotData: FlDotData(
                show:
                    values.length <= 6,
                getDotPainter:
                    (
                  FlSpot spot,
                  double percent,
                  LineChartBarData
                      barData,
                  int index,
                ) {
                  return FlDotCirclePainter(
                    radius: 3,
                    color:
                        AppColors.primaryLight,
                    strokeWidth: 1.5,
                    strokeColor:
                        colorScheme.surface,
                  );
                },
              ),
              belowBarData:
                  BarAreaData(
                show: true,
                gradient:
                    LinearGradient(
                  begin:
                      Alignment.topCenter,
                  end:
                      Alignment.bottomCenter,
                  colors: [
                    AppColors.primary
                        .withValues(
                      alpha: 0.32,
                    ),
                    AppColors.primary
                        .withValues(
                      alpha: 0.03,
                    ),
                  ],
                ),
              ),
              spots:
                  List<FlSpot>.generate(
                values.length,
                (
                  int index,
                ) =>
                    FlSpot(
                  index.toDouble(),
                  values[index],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNoDataState(
    ColorScheme colorScheme,
    AppLocalizations localizations,
  ) {
    return Center(
      child: Column(
        mainAxisSize:
            MainAxisSize.min,
        children: [
          Icon(
            Icons.show_chart_rounded,
            size: 34,
            color:
                colorScheme.onSurfaceVariant
                    .withValues(
              alpha: 0.6,
            ),
          ),
          const SizedBox(
            height: 8,
          ),
          Text(
            localizations.noData,
            textAlign:
                TextAlign.center,
            style: TextStyle(
              color:
                  colorScheme.onSurfaceVariant,
              fontSize: 13,
              fontWeight:
                  FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  String _localizedMonth(
    AppLocalizations localizations,
    String month,
  ) {
    switch (
        month.trim().toLowerCase()) {
      case 'jan':
        return localizations.jan;
      case 'feb':
        return localizations.feb;
      case 'mar':
        return localizations.mar;
      case 'apr':
        return localizations.apr;
      case 'may':
        return localizations.may;
      case 'jun':
        return localizations.jun;
      case 'jul':
        return localizations.jul;
      case 'aug':
        return localizations.aug;
      case 'sep':
        return localizations.sep;
      case 'oct':
        return localizations.oct;
      case 'nov':
        return localizations.nov;
      case 'dec':
        return localizations.dec;
      default:
        return month;
    }
  }
}