import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';

class CategoryDonutChart extends StatelessWidget {
  final Map<String, double> categoryData;

  const CategoryDonutChart({
    super.key,
    required this.categoryData,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme =
        Theme.of(context);

    final ColorScheme colorScheme =
        theme.colorScheme;

    final List<MapEntry<String, double>>
        entries = categoryData.entries
            .where(
              (
                MapEntry<String, double>
                    entry,
              ) =>
                  entry.value > 0,
            )
            .toList();

    final double totalMinutes =
        entries.fold<double>(
      0,
      (
        double sum,
        MapEntry<String, double> entry,
      ) =>
          sum + entry.value,
    );

    return LayoutBuilder(
      builder: (
        BuildContext context,
        BoxConstraints constraints,
      ) {
        final double availableSize =
            _getAvailableSize(
          constraints,
        );

        if (entries.isEmpty ||
            totalMinutes <= 0) {
          return SizedBox(
            width: availableSize,
            height: availableSize,
            child: Center(
              child: Icon(
                Icons.donut_large_rounded,
                color: colorScheme
                    .onSurfaceVariant
                    .withValues(
                  alpha: 0.6,
                ),
                size:
                    availableSize * 0.45,
              ),
            ),
          );
        }

        final double centerRadius =
            availableSize * 0.28;

        final double sectionRadius =
            availableSize * 0.15;

        return SizedBox(
          width: availableSize,
          height: availableSize,
          child: Stack(
            alignment: Alignment.center,
            children: [
              PieChart(
                PieChartData(
                  startDegreeOffset: -90,
                  centerSpaceRadius:
                      centerRadius,
                  sectionsSpace: 2,
                  borderData:
                      FlBorderData(
                    show: false,
                  ),
                  pieTouchData:
                      PieTouchData(
                    enabled: true,
                  ),
                  sections:
                      List<PieChartSectionData>
                          .generate(
                    entries.length,
                    (
                      int index,
                    ) {
                      final MapEntry<
                              String,
                              double>
                          entry =
                          entries[index];

                      return PieChartSectionData(
                        value: entry.value,
                        color:
                            _getCategoryColor(
                          entry.key,
                          index,
                          theme,
                        ),
                        radius:
                            sectionRadius,
                        showTitle: false,
                        borderSide:
                            BorderSide(
                          color: theme
                              .scaffoldBackgroundColor,
                          width: 1,
                        ),
                      );
                    },
                  ),
                ),
              ),
              IgnorePointer(
                child: Column(
                  mainAxisSize:
                      MainAxisSize.min,
                  children: [
                    Text(
                      _formatTotalTime(
                        totalMinutes,
                      ),
                      maxLines: 1,
                      overflow:
                          TextOverflow
                              .ellipsis,
                      style: theme
                          .textTheme.labelLarge
                          ?.copyWith(
                        color: colorScheme
                            .onSurface,
                        fontWeight:
                            FontWeight.w700,
                        fontSize:
                            availableSize <
                                    80
                                ? 10
                                : 12,
                      ),
                    ),
                    Text(
                      'total',
                      style: theme
                          .textTheme.labelSmall
                          ?.copyWith(
                        color: colorScheme
                            .onSurfaceVariant,
                        fontSize:
                            availableSize <
                                    80
                                ? 8
                                : 9,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  double _getAvailableSize(
    BoxConstraints constraints,
  ) {
    final bool hasBoundedWidth =
        constraints.hasBoundedWidth;

    final bool hasBoundedHeight =
        constraints.hasBoundedHeight;

    if (hasBoundedWidth &&
        hasBoundedHeight) {
      return constraints.maxWidth <
              constraints.maxHeight
          ? constraints.maxWidth
              .clamp(70.0, 100.0)
          : constraints.maxHeight
              .clamp(70.0, 100.0);
    }

    if (hasBoundedWidth) {
      return constraints.maxWidth
          .clamp(70.0, 100.0);
    }

    if (hasBoundedHeight) {
      return constraints.maxHeight
          .clamp(70.0, 100.0);
    }

    return 85;
  }

  String _formatTotalTime(
    double totalMinutes,
  ) {
    if (totalMinutes < 60) {
      return '${totalMinutes.round()}m';
    }

    final double hours =
        totalMinutes / 60;

    if (hours == hours.roundToDouble()) {
      return '${hours.round()}h';
    }

    return '${hours.toStringAsFixed(1)}h';
  }

  Color _getCategoryColor(
    String category,
    int index,
    ThemeData theme,
  ) {
    switch (
        category.trim().toLowerCase()) {
      case 'work':
        return AppColors.primaryLight;

      case 'study':
        return AppColors.cyan;

      case 'health':
        return Colors.green;

      case 'personal':
        return Colors.orange;

      case 'exercise':
        return Colors.redAccent;

      default:
        final List<Color> colors =
            <Color>[
          theme.colorScheme.primary,
          theme.colorScheme.secondary,
          theme.colorScheme.tertiary,
          Colors.pinkAccent,
          Colors.amber,
          Colors.teal,
        ];

        return colors[
            index % colors.length];
    }
  }
}