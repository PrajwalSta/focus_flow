import 'package:flutter/material.dart';

import '../../../../models/blocked_app_model.dart';
import '../../../theme/app_constants.dart';
import 'custom_switch.dart';

class BlockedAppTile extends StatelessWidget {
  final BlockedAppModel app;
  final bool showDivider;
  final ValueChanged<bool> onChanged;

  const BlockedAppTile({
    super.key,
    required this.app,
    required this.showDivider,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    final ThemeData theme =
        Theme.of(context);

    final ColorScheme colorScheme =
        theme.colorScheme;

    return Semantics(
      container: true,
      toggled: app.isBlocked,
      label: app.name,
      child: Container(
        width: double.infinity,
        padding:
            const EdgeInsets.symmetric(
          horizontal: AppConstants.md,
          vertical: 14,
        ),
        decoration: BoxDecoration(
          border: showDivider
              ? Border(
                  bottom: BorderSide(
                    color: theme
                        .dividerColor
                        .withValues(
                      alpha: 0.5,
                    ),
                  ),
                )
              : null,
        ),
        child: Row(
          children: [
            _buildIcon(
              context,
            ),

            const SizedBox(
              width: AppConstants.md,
            ),

            Expanded(
              child: Text(
                app.name,
                maxLines: 1,
                overflow:
                    TextOverflow.ellipsis,
                style: theme
                    .textTheme.bodyMedium
                    ?.copyWith(
                  color:
                      colorScheme.onSurface,
                  fontWeight:
                      FontWeight.w600,
                ),
              ),
            ),

            const SizedBox(
              width: 12,
            ),

            CustomSwitch(
              value: app.isBlocked,
              onChanged: onChanged,
            ),
          ],
        ),
=======
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.md,
        vertical: 14,
      ),
      decoration: BoxDecoration(
        border: showDivider
            ? Border(
                bottom: BorderSide(
                  color: theme.dividerColor.withValues(alpha: 0.5),
                ),
              )
            : null,
      ),
      child: Row(
        children: [
          _buildIcon(context),

          const SizedBox(width: AppConstants.md),

          Expanded(
            child: Text(
              app.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          const SizedBox(width: 12),

          CustomSwitch(
            value: app.isBlocked,
            onChanged: onChanged,
          ),
        ],
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
      ),
    );
  }

<<<<<<< HEAD
  Widget _buildIcon(
    BuildContext context,
  ) {
    final ThemeData theme =
        Theme.of(context);

    final ColorScheme colorScheme =
        theme.colorScheme;
=======
  Widget _buildIcon(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52

    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
<<<<<<< HEAD
        color: colorScheme.primary
            .withValues(
          alpha: 0.12,
        ),
        borderRadius:
            BorderRadius.circular(
          14,
        ),
        border: Border.all(
          color: colorScheme.primary
              .withValues(
            alpha: 0.18,
          ),
=======
        color: colorScheme.primary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: colorScheme.primary.withValues(alpha: 0.18),
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
        ),
      ),
      child: Icon(
        app.icon,
        color: colorScheme.primary,
        size: 21,
      ),
    );
  }
}