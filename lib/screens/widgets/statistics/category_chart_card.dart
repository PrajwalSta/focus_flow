import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import 'category_donut_chart.dart';
import 'category_legend.dart';

class CategoryChartCard extends StatelessWidget {
  final Map<String, double> categoryData;

  const CategoryChartCard({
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

    final bool hasCategoryData =
        categoryData.values.any(
      (double value) => value > 0,
    );

    return LayoutBuilder(
      builder: (
        BuildContext context,
        BoxConstraints constraints,
      ) {
        final double availableWidth =
            constraints.hasBoundedWidth
                ? constraints.maxWidth
                : MediaQuery.sizeOf(context).width;

        final bool useCompactLayout =
            availableWidth < 230;

        final double cardHeight =
            useCompactLayout ? 240 : 220;

        return Container(
          width: double.infinity,
          height: cardHeight,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius: BorderRadius.circular(
              18,
            ),
            border: Border.all(
              color: theme.dividerColor.withValues(
                alpha: 0.55,
              ),
            ),
          ),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                localizations.byCategory,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style:
                    theme.textTheme.titleMedium?.copyWith(
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(
                height: 14,
              ),
              Expanded(
                child: hasCategoryData
                    ? _buildChartContent(
                        categoryData: categoryData,
                        useVerticalLayout:
                         useCompactLayout,
                      )
                    : _buildNoDataState(
                        context,
                        localizations,
                      ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildChartContent({
  required Map<String, double>
      categoryData,
  required bool useVerticalLayout,
}) {
  if (useVerticalLayout) {
    return Column(
      children: [
        SizedBox(
          width: 92,
          height: 92,
          child: CategoryDonutChart(
            categoryData:
                categoryData,
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        Expanded(
          child: SingleChildScrollView(
            child: CategoryLegend(
              categoryData:
                  categoryData,
            ),
          ),
        ),
      ],
    );
  }

  return Row(
    children: [
      SizedBox(
        width: 105,
        height: 105,
        child: CategoryDonutChart(
          categoryData:
              categoryData,
        ),
      ),
      const SizedBox(
        width: 12,
      ),
      Expanded(
        child: SingleChildScrollView(
          child: CategoryLegend(
            categoryData:
                categoryData,
          ),
        ),
      ),
    ],
  );
}

  Widget _buildNoDataState(
    BuildContext context,
    AppLocalizations localizations,
  ) {
    final ThemeData theme =
        Theme.of(context);

    final ColorScheme colorScheme =
        theme.colorScheme;

    return Center(
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 18,
        ),
        decoration: BoxDecoration(
          color: colorScheme
              .surfaceContainerHighest
              .withValues(
            alpha: 0.35,
          ),
          borderRadius: BorderRadius.circular(
            14,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.donut_large_rounded,
              size: 36,
              color:
                  colorScheme.onSurfaceVariant.withValues(
                alpha: 0.65,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              localizations.noData,
              textAlign: TextAlign.center,
              style:
                  theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}