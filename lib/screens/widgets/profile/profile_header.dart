import 'package:flutter/material.dart';

<<<<<<< HEAD
import '../../../l10n/app_localizations.dart';

class ProfileHeader extends StatelessWidget {
  final VoidCallback onEditPressed;

  const ProfileHeader({
    super.key,
    required this.onEditPressed,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme =
        Theme.of(context);

    final AppLocalizations localizations =
        AppLocalizations.of(context)!;

    return Row(
      children: [
        IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          tooltip: MaterialLocalizations.of(
            context,
          ).backButtonTooltip,
          icon: const Icon(
            Icons.arrow_back_ios_new,
          ),
        ),
        Expanded(
          child: Text(
            localizations.profile,
            textAlign: TextAlign.center,
            style:
                theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        IconButton(
          onPressed: onEditPressed,
          tooltip: localizations.editProfile,
          icon: const Icon(
            Icons.edit,
          ),
        ),
      ],
=======
import '../../main_screen.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return SizedBox(
      width: double.infinity,
      child: Row(
        children: [
          _circleButton(
            context,
            Icons.arrow_back_ios_new,
            onTap: () {
              final navigator = Navigator.of(context);

              navigator.maybePop().then((didPop) {
                if (!didPop && context.mounted) {
                  navigator.pushReplacement(
                    MaterialPageRoute(
                      builder: (_) =>
                          const MainScreen(initialIndex: 3),
                    ),
                  );
                }
              });
            },
          ),

          Expanded(
            child: Center(
              child: Text(
                "Profile",
                style: theme.textTheme.headlineSmall?.copyWith(
                  color: colorScheme.onSurface,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),

          _circleButton(
            context,
            Icons.edit,
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _circleButton(
    BuildContext context,
    IconData icon, {
    VoidCallback? onTap,
  }) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(21),
      child: Container(
        width: 42,
        height: 42,
        decoration: BoxDecoration(
          color: theme.cardColor,
          shape: BoxShape.circle,
          border: Border.all(
            color: theme.dividerColor.withValues(alpha: 0.4),
          ),
        ),
        child: Icon(
          icon,
          color: colorScheme.onSurface,
          size: 20,
        ),
      ),
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
    );
  }
}