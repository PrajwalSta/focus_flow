import 'package:flutter/material.dart';

<<<<<<< HEAD
import '../../theme/app_constants.dart';

=======
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
class ScheduleItem extends StatelessWidget {
  final String title;
  final String time;
  final String emoji;

  const ScheduleItem({
    super.key,
    required this.title,
    required this.time,
    required this.emoji,
  });

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    final ThemeData theme =
        Theme.of(context);

    final ColorScheme colorScheme =
        theme.colorScheme;

    return Container(
      margin: const EdgeInsets.only(
        bottom: 10,
      ),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius:
            BorderRadius.circular(
          AppConstants.largeRadius,
        ),
        border: Border.all(
          color: theme.dividerColor
              .withValues(
            alpha: 0.4,
          ),
        ),
      ),
      child: Material(
        color: Colors.transparent,
        borderRadius:
            BorderRadius.circular(
          AppConstants.largeRadius,
        ),
        child: InkWell(
          borderRadius:
              BorderRadius.circular(
            AppConstants.largeRadius,
          ),
          onTap: () {},
          child: ListTile(
            leading: Text(
              emoji,
              style: const TextStyle(
                fontSize: 24,
              ),
            ),
            title: Text(
              title,
              maxLines: 1,
              overflow:
                  TextOverflow.ellipsis,
              style: TextStyle(
                color:
                    colorScheme.onSurface,
                fontWeight:
                    FontWeight.bold,
              ),
            ),
            subtitle: Text(
              time,
              maxLines: 1,
              overflow:
                  TextOverflow.ellipsis,
              style: TextStyle(
                color: colorScheme
                    .onSurfaceVariant,
              ),
=======
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.dividerColor.withValues(alpha: 0.4),
        ),
      ),
      child: Material(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        child: ListTile(
          leading: Text(
            emoji,
            style: const TextStyle(
              fontSize: 24,
            ),
          ),
          title: Text(
            title,
            style: TextStyle(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.bold,
            ),
          ),
          subtitle: Text(
            time,
            style: TextStyle(
              color: colorScheme.onSurfaceVariant,
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
            ),
          ),
        ),
      ),
    );
  }
}