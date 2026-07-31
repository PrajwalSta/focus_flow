import 'package:flutter/material.dart';

<<<<<<< HEAD
import '../../../l10n/app_localizations.dart';

=======
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
class ThemeHeader extends StatelessWidget {
  final VoidCallback? onBack;

  const ThemeHeader({
    super.key,
    this.onBack,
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

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        20,
        10,
        20,
        0,
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
=======
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 20, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
        children: [
          // Header Row
          Row(
            children: [
              GestureDetector(
<<<<<<< HEAD
                onTap:
                    onBack ??
                    () =>
                        Navigator.pop(
                          context,
                        ),
=======
                onTap: onBack ?? () => Navigator.pop(context),
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
                child: Container(
                  height: 42,
                  width: 42,
                  decoration: BoxDecoration(
                    color: theme.cardColor,
<<<<<<< HEAD
                    borderRadius:
                        BorderRadius.circular(
                      12,
                    ),
                    border: Border.all(
                      color: theme
                          .dividerColor
                          .withValues(
                        alpha: 0.4,
                      ),
                    ),
                  ),
                  child: Icon(
                    Icons
                        .arrow_back_ios_new_rounded,
                    color:
                        colorScheme
                            .onSurface,
=======
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: theme.dividerColor.withValues(alpha: 0.4),
                    ),
                  ),
                  child: Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: colorScheme.onSurface,
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
                    size: 18,
                  ),
                ),
              ),

<<<<<<< HEAD
              const SizedBox(
                width: 14,
              ),

              Expanded(
                child: Text(
                  localizations
                      .themeColor,
                  maxLines: 1,
                  overflow:
                      TextOverflow
                          .ellipsis,
                  style: theme
                      .textTheme
                      .headlineSmall
                      ?.copyWith(
                    color:
                        colorScheme
                            .onSurface,
                    fontWeight:
                        FontWeight
                            .w700,
                  ),
=======
              const SizedBox(width: 14),

              Text(
                "Theme Color",
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.w700,
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
                ),
              ),
            ],
          ),

<<<<<<< HEAD
          const SizedBox(
            height: 18,
          ),

          Text(
            localizations
                .themeColorDescription,
            style: theme
                .textTheme
                .bodyMedium
                ?.copyWith(
              color: colorScheme
                  .onSurfaceVariant,
=======
          const SizedBox(height: 18),

          Text(
            "Choose your accent color. Changes apply\nacross the entire app instantly.",
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
              height: 1.5,
            ),
          ),

<<<<<<< HEAD
          const SizedBox(
            height: 24,
          ),
=======
          const SizedBox(height: 24),
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
        ],
      ),
    );
  }
}