import 'package:flutter/material.dart';

class LanguageHeader extends StatelessWidget {
<<<<<<< HEAD
  final String subtitle;

  const LanguageHeader({
    super.key,
    required this.subtitle,
  });
=======
  const LanguageHeader({super.key});
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Text(
<<<<<<< HEAD
      subtitle,
=======
      "Select your preferred display language.",
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
      style: TextStyle(
        color: colorScheme.onSurfaceVariant,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
    );
  }
}