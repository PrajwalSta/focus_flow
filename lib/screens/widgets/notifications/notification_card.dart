import 'package:flutter/material.dart';

class NotificationCard extends StatelessWidget {
  final Widget child;

  const NotificationCard({
    super.key,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    final ThemeData theme =
        Theme.of(context);
=======
    final theme = Theme.of(context);
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52

    return Container(
      decoration: BoxDecoration(
        color: theme.cardColor,
<<<<<<< HEAD
        borderRadius:
            BorderRadius.circular(20),
        border: Border.all(
          color: theme.dividerColor
              .withValues(
            alpha: 0.4,
          ),
=======
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: theme.dividerColor.withValues(alpha: 0.4),
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
        ),
      ),
      child: child,
    );
  }
}