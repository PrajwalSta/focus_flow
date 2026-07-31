import 'package:flutter/material.dart';

<<<<<<< HEAD
import '../../../../l10n/app_localizations.dart';
=======
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
import '../../../theme/app_constants.dart';
import 'custom_switch.dart';

class FocusModeCard extends StatelessWidget {
  final bool value;
  final ValueChanged<bool> onChanged;

  const FocusModeCard({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    final ThemeData theme =
        Theme.of(context);

    final ColorScheme colorScheme =
        theme.colorScheme;

    final AppLocalizations localizations =
        AppLocalizations.of(context)!;

    return Semantics(
      container: true,
      toggled: value,
      label: localizations.focusMode,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(
          AppConstants.lg,
        ),
        decoration: BoxDecoration(
          color: colorScheme.primary
              .withValues(
            alpha: 0.12,
          ),
          borderRadius:
              BorderRadius.circular(20),
          border: Border.all(
            color: colorScheme.primary
                .withValues(
              alpha: 0.25,
            ),
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    localizations.focusMode,
                    maxLines: 1,
                    overflow:
                        TextOverflow.ellipsis,
                    style: theme
                        .textTheme
                        .titleMedium
                        ?.copyWith(
                      color:
                          colorScheme.onSurface,
                      fontWeight:
                          FontWeight.w600,
                    ),
                  ),

                  const SizedBox(
                    height: AppConstants.xs,
                  ),

                  Text(
                    localizations
                        .focusModeDescription,
                    maxLines: 2,
                    overflow:
                        TextOverflow.ellipsis,
                    style: theme
                        .textTheme
                        .bodySmall
                        ?.copyWith(
                      color: colorScheme
                          .onSurfaceVariant,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(
              width: AppConstants.md,
            ),

            CustomSwitch(
              value: value,
              onChanged: onChanged,
            ),
          ],
        ),
=======
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(AppConstants.lg),
      decoration: BoxDecoration(
        color: colorScheme.primary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: colorScheme.primary.withValues(alpha: 0.25),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Focus Mode",
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w600,
                  ),
                ),

                const SizedBox(height: AppConstants.xs),

                Text(
                  "Block distracting apps while working",
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: AppConstants.md),

          CustomSwitch(
            value: value,
            onChanged: onChanged,
          ),
        ],
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
      ),
    );
  }
}