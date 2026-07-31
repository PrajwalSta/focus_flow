import 'package:flutter/material.dart';

<<<<<<< HEAD
import '../../../l10n/app_localizations.dart';

class ProfileAvatar extends StatelessWidget {
  final String fullName;
  final String bio;
  final String? avatarUrl;
  final String membership;
  final int level;

  const ProfileAvatar({
    super.key,
    required this.fullName,
    required this.bio,
    required this.avatarUrl,
    required this.membership,
    required this.level,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme =
        Theme.of(context);

    final AppLocalizations localizations =
        AppLocalizations.of(context)!;

    final bool hasAvatar =
        avatarUrl != null &&
        avatarUrl!.trim().isNotEmpty;

    final String displayName =
        fullName.trim().isNotEmpty
            ? fullName.trim()
            : localizations.projectUser;

    final String displayBio =
        bio.trim().isNotEmpty
            ? bio.trim()
            : localizations.defaultBio;

    return Center(
      child: Column(
        children: [
          Container(
            width: 104,
            height: 104,
            decoration: BoxDecoration(
              borderRadius:
                  BorderRadius.circular(28),
              border: Border.all(
                color:
                    theme.colorScheme.primary,
                width: 2,
              ),
            ),
            child: ClipRRect(
              borderRadius:
                  BorderRadius.circular(26),
              child: hasAvatar
                  ? Image.network(
                      avatarUrl!,
                      fit: BoxFit.cover,
                      errorBuilder: (
                        context,
                        error,
                        stackTrace,
                      ) {
                        return _buildDefaultAvatar(
                          theme,
                        );
                      },
                    )
                  : _buildDefaultAvatar(
                      theme,
                    ),
            ),
          ),

          const SizedBox(height: 18),

          Text(
            displayName,
            textAlign: TextAlign.center,
            style: theme
                .textTheme.headlineSmall
                ?.copyWith(
              fontWeight:
                  FontWeight.bold,
=======
class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return SizedBox(
      width: double.infinity,
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF2A2250)
                      : const Color(0xFFF1ECFF),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: colorScheme.primary,
                    width: 2,
                  ),
                ),
                child: Icon(
                  Icons.person,
                  size: 56,
                  color: colorScheme.onSurfaceVariant,
                ),
              ),
              Positioned(
                right: -4,
                top: -4,
                child: Container(
                  width: 24,
                  height: 24,
                  decoration: const BoxDecoration(
                    color: Colors.amber,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.star,
                    size: 13,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Text(
            "Project User",
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w700,
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
            ),
          ),

          const SizedBox(height: 6),

          Text(
<<<<<<< HEAD
            displayBio,
            textAlign: TextAlign.center,
            style: theme
                .textTheme.bodyMedium
                ?.copyWith(
              color: theme.colorScheme
                  .onSurfaceVariant,
=======
            "Focused on building better habits ✨",
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
            ),
          ),

          const SizedBox(height: 14),

          Container(
<<<<<<< HEAD
            padding:
                const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: Colors.amber.withValues(
                alpha: 0.18,
              ),
              borderRadius:
                  BorderRadius.circular(
                30,
              ),
            ),
            child: Text(
              '🏆 $membership ${localizations.member} • ${localizations.level} $level',
              style: const TextStyle(
                color: Colors.amber,
                fontWeight:
                    FontWeight.bold,
=======
            padding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: isDark
                  ? const Color(0xFF32270F)
                  : const Color(0xFFFFF4D6),
              borderRadius: BorderRadius.circular(30),
            ),
            child: const Text(
              "🏆 Pro Member • Level 12",
              style: TextStyle(
                color: Colors.amber,
                fontWeight: FontWeight.w600,
                fontSize: 12,
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
              ),
            ),
          ),
        ],
      ),
    );
  }
<<<<<<< HEAD

  Widget _buildDefaultAvatar(
    ThemeData theme,
  ) {
    return Container(
      color: theme
          .colorScheme.primaryContainer,
      child: Icon(
        Icons.person,
        size: 52,
        color: theme.colorScheme
            .onPrimaryContainer,
      ),
    );
  }
=======
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
}