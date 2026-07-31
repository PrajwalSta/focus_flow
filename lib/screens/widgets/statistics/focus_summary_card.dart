import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';

class FocusSummaryCard extends StatelessWidget {
  final double totalFocusHours;
  final int completedTasks;

  const FocusSummaryCard({
    super.key,
    required this.totalFocusHours,
    required this.completedTasks,
  });

  String formattedFocusTime(
    AppLocalizations localizations,
  ) {
    final int totalMinutes =
        (totalFocusHours * 60).round();

    final int hours =
        totalMinutes ~/ 60;

    final int minutes =
        totalMinutes % 60;

    if (hours == 0) {
      return localizations.minutesShort(
        minutes,
      );
    }

    if (minutes == 0) {
      return '$hours${localizations.hoursShort}';
    }

    return '$hours${localizations.hoursShort} '
        '${localizations.minutesShort(minutes)}';
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    final ThemeData theme =
        Theme.of(context);

    final AppLocalizations localizations =
        AppLocalizations.of(context)!;

    final ColorScheme colorScheme =
        theme.colorScheme;

    return LayoutBuilder(
      builder: (
        BuildContext context,
        BoxConstraints constraints,
      ) {
        final double width =
            constraints.maxWidth;

        final bool isVeryNarrow =
            width < 330;

        final bool isCompact =
            width < 420;

        final double iconSize =
            isVeryNarrow ? 48 : 56;

        final double iconRadius =
            isVeryNarrow ? 14 : 16;

        if (isVeryNarrow) {
          return _buildVerticalCard(
            context: context,
            localizations:
                localizations,
            colorScheme:
                colorScheme,
            iconSize:
                iconSize,
            iconRadius:
                iconRadius,
          );
        }

        return Container(
          width: double.infinity,
          padding:
              const EdgeInsets.all(
            16,
          ),
          decoration: BoxDecoration(
            color:
                colorScheme.primaryContainer,
            borderRadius:
                BorderRadius.circular(
              18,
            ),
            border: Border.all(
              color: colorScheme.primary
                  .withValues(
                alpha: 0.18,
              ),
            ),
          ),
          child: Row(
            children: [
              _buildIcon(
                colorScheme,
                iconSize,
                iconRadius,
              ),
              SizedBox(
                width:
                    isCompact ? 12 : 16,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      localizations
                          .totalFocusTime,
                      maxLines: 2,
                      overflow:
                          TextOverflow.ellipsis,
                      style: theme
                          .textTheme.bodyMedium
                          ?.copyWith(
                        color: colorScheme
                            .onPrimaryContainer
                            .withValues(
                          alpha: 0.82,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    FittedBox(
                      fit:
                          BoxFit.scaleDown,
                      alignment:
                          Alignment.centerLeft,
                      child: Text(
                        formattedFocusTime(
                          localizations,
                        ),
                        style: theme
                            .textTheme
                            .headlineSmall
                            ?.copyWith(
                          color: colorScheme
                              .onPrimaryContainer,
                          fontWeight:
                              FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width:
                    isCompact ? 8 : 12,
              ),
              _buildCompletedSection(
                context: context,
                localizations:
                    localizations,
                colorScheme:
                    colorScheme,
                isCompact:
                    isCompact,
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildVerticalCard({
    required BuildContext context,
    required AppLocalizations
        localizations,
    required ColorScheme colorScheme,
    required double iconSize,
    required double iconRadius,
  }) {
    final ThemeData theme =
        Theme.of(context);

    return Container(
      width: double.infinity,
      padding:
          const EdgeInsets.all(
        16,
      ),
      decoration: BoxDecoration(
        color:
            colorScheme.primaryContainer,
        borderRadius:
            BorderRadius.circular(
          18,
        ),
        border: Border.all(
          color: colorScheme.primary
              .withValues(
            alpha: 0.18,
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _buildIcon(
                colorScheme,
                iconSize,
                iconRadius,
              ),
              const SizedBox(
                width: 12,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Text(
                      localizations
                          .totalFocusTime,
                      maxLines: 2,
                      overflow:
                          TextOverflow.ellipsis,
                      style: theme
                          .textTheme.bodyMedium
                          ?.copyWith(
                        color: colorScheme
                            .onPrimaryContainer
                            .withValues(
                          alpha: 0.82,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    FittedBox(
                      fit:
                          BoxFit.scaleDown,
                      alignment:
                          Alignment.centerLeft,
                      child: Text(
                        formattedFocusTime(
                          localizations,
                        ),
                        style: theme
                            .textTheme
                            .headlineSmall
                            ?.copyWith(
                          color: colorScheme
                              .onPrimaryContainer,
                          fontWeight:
                              FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 14,
          ),
          Container(
            width: double.infinity,
            padding:
                const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 10,
            ),
            decoration: BoxDecoration(
              color: colorScheme
                  .onPrimaryContainer
                  .withValues(
                alpha: 0.08,
              ),
              borderRadius:
                  BorderRadius.circular(
                14,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.task_alt_rounded,
                  size: 20,
                  color: colorScheme
                      .onPrimaryContainer,
                ),
                const SizedBox(
                  width: 8,
                ),
                Text(
                  '$completedTasks',
                  style: theme
                      .textTheme.titleMedium
                      ?.copyWith(
                    color: colorScheme
                        .onPrimaryContainer,
                    fontWeight:
                        FontWeight.w700,
                  ),
                ),
                const SizedBox(
                  width: 6,
                ),
                Expanded(
                  child: Text(
                    completedTasks == 1
                        ? localizations
                            .taskDone
                        : localizations
                            .tasksDonePlural,
                    maxLines: 1,
                    overflow:
                        TextOverflow.ellipsis,
                    style: theme
                        .textTheme.bodySmall
                        ?.copyWith(
                      color: colorScheme
                          .onPrimaryContainer
                          .withValues(
                        alpha: 0.82,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompletedSection({
    required BuildContext context,
    required AppLocalizations
        localizations,
    required ColorScheme colorScheme,
    required bool isCompact,
  }) {
    final ThemeData theme =
        Theme.of(context);

    return Container(
      constraints: BoxConstraints(
        maxWidth:
            isCompact ? 92 : 120,
      ),
      padding:
          const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: colorScheme
            .onPrimaryContainer
            .withValues(
          alpha: 0.08,
        ),
        borderRadius:
            BorderRadius.circular(
          14,
        ),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.end,
        children: [
          Text(
            '$completedTasks',
            maxLines: 1,
            style: theme
                .textTheme.titleLarge
                ?.copyWith(
              color: colorScheme
                  .onPrimaryContainer,
              fontWeight:
                  FontWeight.w700,
            ),
          ),
          const SizedBox(
            height: 2,
          ),
          Text(
            completedTasks == 1
                ? localizations
                    .taskDone
                : localizations
                    .tasksDonePlural,
            maxLines: 2,
            overflow:
                TextOverflow.ellipsis,
            textAlign:
                TextAlign.end,
            style: theme
                .textTheme.bodySmall
                ?.copyWith(
              color: colorScheme
                  .onPrimaryContainer
                  .withValues(
                alpha: 0.82,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIcon(
    ColorScheme colorScheme,
    double size,
    double radius,
  ) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color:
            colorScheme.primary,
        borderRadius:
            BorderRadius.circular(
          radius,
        ),
      ),
      child: Icon(
        Icons.timer_outlined,
        color:
            colorScheme.onPrimary,
        size:
            size * 0.5,
      ),
    );
  }
}