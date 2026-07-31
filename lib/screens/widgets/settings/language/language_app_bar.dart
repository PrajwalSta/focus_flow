import 'package:flutter/material.dart';

class LanguageAppBar extends StatelessWidget {
<<<<<<< HEAD
  final String title;

  const LanguageAppBar({
    super.key,
    required this.title,
  });
=======
  const LanguageAppBar({super.key});
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      children: [
        GestureDetector(
          onTap: () => Navigator.pop(context),
          child: Container(
            height: 36,
            width: 36,
            decoration: BoxDecoration(
              color: theme.cardColor,
              shape: BoxShape.circle,
              border: Border.all(
                color: theme.dividerColor.withValues(alpha: 0.4),
              ),
            ),
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: colorScheme.onSurface,
              size: 16,
            ),
          ),
        ),

        const SizedBox(width: 14),

        Text(
<<<<<<< HEAD
          title,
=======
          "Language",
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
          style: theme.textTheme.headlineSmall?.copyWith(
            color: colorScheme.onSurface,
            fontSize: 24,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}