import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';
import '../../theme/app_constants.dart';
import 'monthly_focus_chart.dart';

class MonthlyFocusCard extends StatelessWidget {
  final Map<String, double> monthlyData;

  const MonthlyFocusCard({
    super.key,
    required this.monthlyData,
  });

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations =
        AppLocalizations.of(context)!;

    final ThemeData theme =
        Theme.of(context);

    final ColorScheme colorScheme =
        theme.colorScheme;

    final bool hasData =
        monthlyData.values.any(
      (double value) => value > 0,
    );

    return LayoutBuilder(
      builder: (
        BuildContext context,
        BoxConstraints constraints,
      ) {
        final bool isSmallScreen =
            constraints.maxWidth < 220;

        return Container(
          width: double.infinity,
          height:
              isSmallScreen ? 185 : 165,
          padding: EdgeInsets.fromLTRB(
            isSmallScreen ? 12 : 14,
            isSmallScreen ? 12 : 14,
            isSmallScreen ? 12 : 14,
            10,
          ),
          decoration: BoxDecoration(
            color: theme.cardColor,
            borderRadius:
                BorderRadius.circular(
              AppConstants.cardRadius,
            ),
            border: Border.all(
              color: theme.dividerColor
                  .withValues(
                alpha: 0.5,
              ),
            ),
          ),
          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,
            children: [
              Text(
                localizations.monthlyFocus,
                maxLines: 2,
                overflow:
                    TextOverflow.ellipsis,
                style: theme
                    .textTheme.titleSmall
                    ?.copyWith(
                  color:
                      colorScheme.onSurface,
                  fontWeight:
                      FontWeight.w600,
                ),
              ),

              const SizedBox(height: 10),

              Expanded(
                child: hasData
                    ? Padding(
                        padding:
                            const EdgeInsets.only(
                          top: 4,
                        ),
                        child:
                            MonthlyFocusChart(
                          monthlyData:
                              monthlyData,
                        ),
                      )
                    : Center(
                        child: Column(
                          mainAxisSize:
                              MainAxisSize.min,
                          children: [
                            Icon(
                              Icons
                                  .show_chart_rounded,
                              size: 34,
                              color: colorScheme
                                  .onSurfaceVariant
                                  .withValues(
                                alpha: 0.6,
                              ),
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Text(
                              localizations
                                  .noData,
                              textAlign:
                                  TextAlign.center,
                              style: theme
                                  .textTheme
                                  .bodySmall
                                  ?.copyWith(
                                color: colorScheme
                                    .onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}