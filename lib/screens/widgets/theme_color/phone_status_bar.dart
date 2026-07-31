import 'package:flutter/material.dart';

class PhoneStatusBar extends StatelessWidget {
<<<<<<< HEAD
  final String timeText;
  final int batteryPercentage;
  final bool isCharging;

  const PhoneStatusBar({
    super.key,
    this.timeText = '9:41',
    this.batteryPercentage = 87,
    this.isCharging = true,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme =
        Theme.of(context);

    final ColorScheme colorScheme =
        theme.colorScheme;

    final int safeBatteryPercentage =
        batteryPercentage.clamp(
      0,
      100,
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(
        22,
        14,
        22,
        8,
      ),
      child: Row(
        children: [
          Text(
            timeText,
            style: TextStyle(
              color: colorScheme
                  .onSurfaceVariant,
              fontSize: 12,
              fontWeight:
                  FontWeight.w600,
=======
  const PhoneStatusBar({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(22, 14, 22, 8),
      child: Row(
        children: [
          Text(
            "9:41",
            style: TextStyle(
              color: colorScheme.onSurfaceVariant,
              fontSize: 12,
              fontWeight: FontWeight.w600,
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
            ),
          ),

          const Spacer(),

          Container(
            width: 72,
            height: 18,
            decoration: BoxDecoration(
              color: theme.cardColor,
<<<<<<< HEAD
              borderRadius:
                  BorderRadius.circular(
                20,
              ),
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
          ),

          const Spacer(),

          Row(
<<<<<<< HEAD
            mainAxisSize:
                MainAxisSize.min,
            children: [
              Icon(
                Icons
                    .signal_cellular_alt_rounded,
                color: colorScheme
                    .onSurfaceVariant,
                size: 14,
              ),

              if (isCharging) ...[
                const SizedBox(
                  width: 4,
                ),
                const Icon(
                  Icons.bolt,
                  color: Color(
                    0xFFFFD166,
                  ),
                  size: 13,
                ),
              ],

              const SizedBox(
                width: 4,
              ),

              Text(
                '$safeBatteryPercentage%',
                style: TextStyle(
                  color: colorScheme
                      .onSurfaceVariant,
                  fontSize: 11,
                  fontWeight:
                      FontWeight.w600,
=======
            children: [
              Icon(
                Icons.signal_cellular_alt_rounded,
                color: colorScheme.onSurfaceVariant,
                size: 14,
              ),
              const SizedBox(width: 4),
              const Icon(
                Icons.bolt,
                color: Color(0xFFFFD166),
                size: 13,
              ),
              const SizedBox(width: 4),
              Text(
                "87%",
                style: TextStyle(
                  color: colorScheme.onSurfaceVariant,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}