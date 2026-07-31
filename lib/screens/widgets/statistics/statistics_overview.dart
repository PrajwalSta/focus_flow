import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import 'statistic_small_card.dart';

class StatisticsOverview extends StatelessWidget {
  final int totalTasks;
  final int completedTasks;
  final double completionPercentage;

  const StatisticsOverview({
    super.key,
    required this.totalTasks,
    required this.completedTasks,
    required this.completionPercentage,
  });

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations =
        AppLocalizations.of(context)!;

    final double safePercentage =
        completionPercentage.clamp(
      0.0,
      100.0,
    );

    final String percentage =
        '${safePercentage.toStringAsFixed(0)}%';

    return LayoutBuilder(
      builder: (
        BuildContext context,
        BoxConstraints constraints,
      ) {
        final double width =
            constraints.hasBoundedWidth
                ? constraints.maxWidth
                : MediaQuery.sizeOf(context).width;

        if (width < 320) {
          return Column(
            crossAxisAlignment:
                CrossAxisAlignment.stretch,
            children: [
              StatisticSmallCard(
                value:
                    completedTasks.toString(),
                label:
                    localizations.tasksDone,
              ),
              const SizedBox(
                height: 10,
              ),
              StatisticSmallCard(
                value:
                    totalTasks.toString(),
                label:
                    localizations.totalTasks,
              ),
              const SizedBox(
                height: 10,
              ),
              StatisticSmallCard(
                value: percentage,
                label:
                    localizations.completed,
              ),
            ],
          );
        }

        final double spacing =
            width < 700 ? 10 : 14;

        return IntrinsicHeight(
          child: Row(
            crossAxisAlignment:
                CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: StatisticSmallCard(
                  value:
                      completedTasks.toString(),
                  label:
                      localizations.tasksDone,
                ),
              ),
              SizedBox(
                width: spacing,
              ),
              Expanded(
                child: StatisticSmallCard(
                  value:
                      totalTasks.toString(),
                  label:
                      localizations.totalTasks,
                ),
              ),
              SizedBox(
                width: spacing,
              ),
              Expanded(
                child: StatisticSmallCard(
                  value: percentage,
                  label:
                      localizations.completed,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}