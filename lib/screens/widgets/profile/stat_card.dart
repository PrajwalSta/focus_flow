import 'package:flutter/material.dart';

import '../../../models/stat_model.dart';

class StatCard extends StatelessWidget {
  final StatModel stat;

  const StatCard({
    super.key,
    required this.stat,
  });

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    final ThemeData theme =
        Theme.of(context);

    final ColorScheme colorScheme =
        theme.colorScheme;
=======
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52

    return Container(
      width: double.infinity,
      height: 95,
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
<<<<<<< HEAD
          color: theme.dividerColor.withValues(
            alpha: 0.4,
          ),
        ),
      ),
      child: Column(
        mainAxisAlignment:
            MainAxisAlignment.center,
=======
          color: theme.dividerColor.withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
        children: [
          Icon(
            stat.icon,
            color: stat.color,
            size: 22,
          ),

          const SizedBox(height: 8),

          Text(
            stat.value,
            style: TextStyle(
              color: stat.color,
<<<<<<< HEAD
              fontWeight:
                  FontWeight.bold,
=======
              fontWeight: FontWeight.bold,
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
              fontSize: 18,
            ),
          ),

          const SizedBox(height: 3),

          Text(
            stat.label,
<<<<<<< HEAD
            textAlign: TextAlign.center,
            style: TextStyle(
              color: colorScheme
                  .onSurfaceVariant,
=======
            style: TextStyle(
              color: colorScheme.onSurfaceVariant,
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }
}