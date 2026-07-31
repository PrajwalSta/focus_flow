import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../theme/app_colors.dart';

class CategoryLegend extends StatelessWidget {
  final Map<String, double> categoryData;

  const CategoryLegend({
    super.key,
    required this.categoryData,
  });

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations =
        AppLocalizations.of(context)!;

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
            .toList()
          ..sort(
            (
              MapEntry<String, double> first,
              MapEntry<String, double> second,
            ) =>
                second.value.compareTo(
              first.value,
            ),
          );

    if (entries.isEmpty) {
      return Center(
        child: Text(
          localizations.noData,
          textAlign: TextAlign.center,
          style: TextStyle(
            color:
                colorScheme.onSurfaceVariant,
            fontSize: 11,
            fontWeight: FontWeight.w500,
          ),
        ),
      );
    }

    final double total =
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
        final bool isNarrow =
            constraints.maxWidth < 130;

        final int visibleItemCount =
            constraints.maxHeight < 75
                ? 3
                : entries.length;

        final List<MapEntry<String, double>>
            visibleEntries =
            entries
                .take(visibleItemCount)
                .toList();

        return SingleChildScrollView(
          physics:
              const BouncingScrollPhysics(),
          child: Column(
            mainAxisAlignment:
                MainAxisAlignment.center,
            children:
                List<Widget>.generate(
              visibleEntries.length,
              (
                int index,
              ) {
                final MapEntry<String, double>
                    entry =
                    visibleEntries[index];

                final int percentage =
                    total <= 0
                        ? 0
                        : ((entry.value /
                                    total) *
                                100)
                            .round();

                return Padding(
                  padding:
                      EdgeInsets.symmetric(
                    vertical:
                        isNarrow ? 2 : 3,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width:
                            isNarrow ? 6 : 7,
                        height:
                            isNarrow ? 6 : 7,
                        decoration:
                            BoxDecoration(
                          shape:
                              BoxShape.circle,
                          color:
                              _getCategoryColor(
                            entry.key,
                            entries.indexOf(
                              entry,
                            ),
                            theme,
                          ),
                        ),
                      ),
                      SizedBox(
                        width:
                            isNarrow ? 4 : 6,
                      ),
                      Expanded(
                        child: Text(
                          _localizedCategory(
                            localizations,
                            entry.key,
                          ),
                          maxLines: 1,
                          overflow:
                              TextOverflow
                                  .ellipsis,
                          style: TextStyle(
                            color: colorScheme
                                .onSurfaceVariant,
                            fontSize:
                                isNarrow
                                    ? 8
                                    : 9,
                            fontWeight:
                                FontWeight
                                    .w500,
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 4,
                      ),
                      Text(
                        _formatTime(
                          entry.value,
                        ),
                        style: TextStyle(
                          color: colorScheme
                              .onSurfaceVariant,
                          fontSize:
                              isNarrow
                                  ? 8
                                  : 9,
                        ),
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      Text(
                        '$percentage%',
                        style: TextStyle(
                          color: colorScheme
                              .onSurface,
                          fontSize:
                              isNarrow
                                  ? 8
                                  : 9,
                          fontWeight:
                              FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }

  String _localizedCategory(
    AppLocalizations localizations,
    String category,
  ) {
    switch (
        category.trim().toLowerCase()) {
      case 'work':
        return localizations.work;

      case 'study':
        return localizations.study;

      case 'health':
        return localizations.health;

      case 'personal':
        return localizations.personal;

      case 'social':
        return localizations.social;

      case 'exercise':
        return localizations.exercise;

      default:
        return category;
    }
  }

  String _formatTime(
    double minutes,
  ) {
    if (minutes < 60) {
      return '${minutes.round()}m';
    }

    final double hours =
        minutes / 60;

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

      case 'social':
        return AppColors.scheduleSocial;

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