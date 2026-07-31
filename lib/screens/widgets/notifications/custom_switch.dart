import 'package:flutter/material.dart';

class CustomSwitch extends StatelessWidget {
  final bool value;
<<<<<<< HEAD
  final ValueChanged<bool>? onChanged;
=======
  final ValueChanged<bool> onChanged;
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52

  const CustomSwitch({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    return Switch(
      value: value,
      onChanged: onChanged,
=======
    final colorScheme = Theme.of(context).colorScheme;

    return Transform.scale(
      scale: 0.82,
      child: Switch(
        value: value,
        onChanged: onChanged,
        activeThumbColor: colorScheme.onPrimary,
        activeTrackColor: colorScheme.primary,
        inactiveThumbColor: colorScheme.onSurfaceVariant,
        inactiveTrackColor:
            colorScheme.outlineVariant.withValues(alpha: 0.9),
      ),
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
    );
  }
}