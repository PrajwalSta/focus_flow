import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../theme/app_colors.dart';

class DailyFocusChart extends StatelessWidget {
  final Map<String, double> dailyData;

  const DailyFocusChart({
    super.key,
    required this.dailyData,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme =
        Theme.of(context);

    final AppLocalizations localizations =
        AppLocalizations.of(context)!;

    final ColorScheme colorScheme =
        theme.colorScheme;

    final bool isDark =
        theme.brightness ==
            Brightness.dark;

    final List<MapEntry<String, double>>
        entries =
        dailyData.entries.toList();

    final bool hasFocusData =
        entries.any(
      (
        MapEntry<String, double>
            entry,
      ) =>
          entry.value > 0,
    );

    final double highestHours =
        entries.isEmpty
            ? 0
            : entries
                .map(
                  (
                    MapEntry<String, double>
                        entry,
                  ) =>
                      entry.value / 60,
                )
                .reduce(
                  (
                    double first,
                    double second,
                  ) =>
                      first > second
                          ? first
                          : second,
                );

    final double maxY =
        highestHours <= 1
            ? 1
            : highestHours
                    .ceilToDouble() +
                1;

    final int highlightedIndex =
        hasFocusData
            ? _findHighestDayIndex(
                entries,
              )
            : -1;

    return LayoutBuilder(
      builder: (
        BuildContext context,
        BoxConstraints constraints,
      ) {
        final double availableWidth =
            constraints.maxWidth;

        final bool isVerySmall =
            availableWidth < 330;

        final bool isCompact =
            availableWidth < 420;

        final double barWidth =
            isVerySmall
                ? 11
                : isCompact
                    ? 14
                    : 18;

        final double chartHeight =
            isVerySmall
                ? 210
                : isCompact
                    ? 220
                    : 230;

        return Container(
          width: double.infinity,
          height: chartHeight,
          padding: EdgeInsets.fromLTRB(
            isVerySmall ? 12 : 16,
            16,
            isVerySmall ? 12 : 16,
            12,
          ),
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius:
                BorderRadius.circular(
              18,
            ),
            border: Border.all(
              color: theme.dividerColor
                  .withValues(
                alpha: 0.55,
              ),
            ),
          ),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                localizations
                    .dailyFocusHours,
                maxLines: 1,
                overflow:
                    TextOverflow.ellipsis,
                style: theme
                    .textTheme.titleMedium
                    ?.copyWith(
                  color:
                      colorScheme.onSurface,
                  fontWeight:
                      FontWeight.w700,
                ),
              ),
              const SizedBox(
                height: 14,
              ),
              Expanded(
                child: hasFocusData
                    ? _buildChart(
                        context: context,
                        localizations:
                            localizations,
                        colorScheme:
                            colorScheme,
                        isDark:
                            isDark,
                        entries:
                            entries,
                        maxY:
                            maxY,
                        highlightedIndex:
                            highlightedIndex,
                        barWidth:
                            barWidth,
                        isVerySmall:
                            isVerySmall,
                      )
                    : _buildNoDataState(
                        theme,
                        colorScheme,
                        localizations,
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildChart({
    required BuildContext context,
    required AppLocalizations
        localizations,
    required ColorScheme colorScheme,
    required bool isDark,
    required List<
            MapEntry<String, double>>
        entries,
    required double maxY,
    required int highlightedIndex,
    required double barWidth,
    required bool isVerySmall,
  }) {
    return BarChart(
      BarChartData(
        minY: 0,
        maxY: maxY,
        alignment:
            BarChartAlignment.spaceAround,
        gridData:
            FlGridData(
          show: true,
          drawVerticalLine: false,
          horizontalInterval:
              maxY > 4 ? 2 : 1,
          getDrawingHorizontalLine:
              (double value) {
            return FlLine(
              color: colorScheme
                  .outlineVariant
                  .withValues(
                alpha: 0.22,
              ),
              strokeWidth: 1,
            );
          },
        ),
        borderData:
            FlBorderData(
          show: false,
        ),
        barTouchData:
            BarTouchData(
          enabled: true,
          touchTooltipData:
              BarTouchTooltipData(
            tooltipRoundedRadius: 10,
            tooltipPadding:
                const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 8,
            ),
            getTooltipColor:
                (
              BarChartGroupData group,
            ) =>
                    colorScheme
                        .inverseSurface,
            getTooltipItem:
                (
              BarChartGroupData group,
              int groupIndex,
              BarChartRodData rod,
              int rodIndex,
            ) {
              if (groupIndex < 0 ||
                  groupIndex >=
                      entries.length) {
                return null;
              }

              final String day =
                  _localizedDay(
                localizations,
                entries[groupIndex]
                    .key,
              );

              return BarTooltipItem(
                '$day\n'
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
              reservedSize: 26,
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

                return SideTitleWidget(
                  axisSide:
                      meta.axisSide,
                  space: 7,
                  child: Text(
                    _localizedDay(
                      localizations,
                      entries[index]
                          .key,
                    ),
                    style: TextStyle(
                      color: colorScheme
                          .onSurfaceVariant,
                      fontSize:
                          isVerySmall
                              ? 8
                              : 10,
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
            List<
                BarChartGroupData>.generate(
          entries.length,
          (
            int index,
          ) {
            final MapEntry<
                    String,
                    double>
                item =
                entries[index];

            final double hours =
                item.value / 60;

            final bool isHighlighted =
                index ==
                    highlightedIndex;

            return BarChartGroupData(
              x: index,
              barRods: [
                BarChartRodData(
                  toY: hours,
                  width: barWidth,
                  borderRadius:
                      const BorderRadius
                          .vertical(
                    top:
                        Radius.circular(
                      7,
                    ),
                  ),
                  gradient:
                      isHighlighted
                          ? const LinearGradient(
                              begin:
                                  Alignment.bottomCenter,
                              end:
                                  Alignment.topCenter,
                              colors: [
                                AppColors.cyan,
                                AppColors
                                    .primaryLight,
                              ],
                            )
                          : LinearGradient(
                              begin:
                                  Alignment.bottomCenter,
                              end:
                                  Alignment.topCenter,
                              colors: isDark
                                  ? const [
                                      Color(
                                        0xFF32246E,
                                      ),
                                      Color(
                                        0xFF43358A,
                                      ),
                                    ]
                                  : const [
                                      Color(
                                        0xFFD8D0F8,
                                      ),
                                      Color(
                                        0xFFB9A7F2,
                                      ),
                                    ],
                            ),
                ),
              ],
            );
          },
        ),
      ),
      swapAnimationDuration:
          const Duration(
        milliseconds: 350,
      ),
      swapAnimationCurve:
          Curves.easeOutCubic,
    );
  }

  Widget _buildNoDataState(
    ThemeData theme,
    ColorScheme colorScheme,
    AppLocalizations localizations,
  ) {
    return Center(
      child: Container(
        width: double.infinity,
        padding:
            const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 18,
        ),
        decoration: BoxDecoration(
          color: colorScheme
              .surfaceContainerHighest
              .withValues(
            alpha: 0.35,
          ),
          borderRadius:
              BorderRadius.circular(
            14,
          ),
        ),
        child: Column(
          mainAxisSize:
              MainAxisSize.min,
          children: [
            Icon(
              Icons.bar_chart_rounded,
              size: 36,
              color: colorScheme
                  .onSurfaceVariant
                  .withValues(
                alpha: 0.65,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              localizations
                  .noFocusDataYet,
              textAlign:
                  TextAlign.center,
              style: theme
                  .textTheme.bodyMedium
                  ?.copyWith(
                color: colorScheme
                    .onSurfaceVariant,
                fontWeight:
                    FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _localizedDay(
    AppLocalizations localizations,
    String day,
  ) {
    switch (
        day.trim().toLowerCase()) {
      case 'mon':
        return localizations.mon;
      case 'tue':
        return localizations.tue;
      case 'wed':
        return localizations.wed;
      case 'thu':
        return localizations.thu;
      case 'fri':
        return localizations.fri;
      case 'sat':
        return localizations.sat;
      case 'sun':
        return localizations.sun;
      default:
        return day;
    }
  }

  int _findHighestDayIndex(
    List<MapEntry<String, double>>
        entries,
  ) {
    if (entries.isEmpty) {
      return -1;
    }

    int highestIndex = 0;

    double highestValue =
        entries.first.value;

    for (
      int index = 1;
      index < entries.length;
      index++
    ) {
      if (entries[index].value >
          highestValue) {
        highestValue =
            entries[index].value;

        highestIndex = index;
      }
    }

    return highestIndex;
  }
}