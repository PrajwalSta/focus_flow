import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';

class StatisticsHeader extends StatelessWidget {
  const StatisticsHeader({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme =
        Theme.of(context);

    final ColorScheme colorScheme =
        theme.colorScheme;

    final AppLocalizations localizations =
        AppLocalizations.of(context)!;

    return LayoutBuilder(
      builder: (
        BuildContext context,
        BoxConstraints constraints,
      ) {
        final bool isCompact =
            constraints.maxWidth < 400;

        return Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            Text(
              localizations.statistics,
              maxLines: 1,
              overflow:
                  TextOverflow.ellipsis,
              style: theme
                  .textTheme
                  .headlineMedium
                  ?.copyWith(
                color:
                    colorScheme.onSurface,
                fontSize:
                    isCompact ? 28 : 32,
                fontWeight:
                    FontWeight.w700,
                letterSpacing: -0.4,
              ),
            ),

            const SizedBox(
              height: 6,
            ),

            Text(
              localizations
                  .productivityInsights,
              maxLines: 2,
              overflow:
                  TextOverflow.ellipsis,
              style: theme
                  .textTheme
                  .bodyMedium
                  ?.copyWith(
                color: colorScheme
                    .onSurfaceVariant,
                fontSize:
                    isCompact ? 14 : 15,
                height: 1.4,
              ),
            ),

            const SizedBox(
              height: 6,
            ),

            Divider(
              thickness: 0.6,
              color: colorScheme
                  .outlineVariant
                  .withValues(
                alpha: 0.45,
              ),
            ),
          ],
        );
      },
    );
  }
}