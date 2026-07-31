import 'package:flutter/material.dart';

import '../../../../models/blocked_app_model.dart';
import 'blocked_app_tile.dart';

class BlockedAppsCard extends StatelessWidget {
  final List<BlockedAppModel> apps;
<<<<<<< HEAD
  final void Function(
    int index,
    bool value,
  ) onChanged;
=======
  final Function(int index, bool value) onChanged;
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52

  const BlockedAppsCard({
    super.key,
    required this.apps,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    final ThemeData theme =
        Theme.of(context);

    if (apps.isEmpty) {
      return const SizedBox.shrink();
    }

    return Semantics(
      container: true,
      explicitChildNodes: true,
      child: Container(
        width: double.infinity,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          color: theme.cardColor,
          borderRadius:
              BorderRadius.circular(20),
          border: Border.all(
            color: theme.dividerColor
                .withValues(
              alpha: 0.4,
            ),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: List<Widget>.generate(
            apps.length,
            (int index) {
              final BlockedAppModel app =
                  apps[index];

              return BlockedAppTile(
                key: ValueKey<String>(
                  app.name,
                ),
                app: app,
                showDivider:
                    index != apps.length - 1,
                onChanged: (
                  bool value,
                ) {
                  onChanged(
                    index,
                    value,
                  );
                },
              );
            },
          ),
=======
    final theme = Theme.of(context);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: theme.dividerColor.withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        children: List.generate(
          apps.length,
          (index) {
            return BlockedAppTile(
              app: apps[index],
              showDivider: index != apps.length - 1,
              onChanged: (value) {
                onChanged(index, value);
              },
            );
          },
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
        ),
      ),
    );
  }
}