import 'package:flutter/material.dart';

<<<<<<< HEAD
import '../../../l10n/app_localizations.dart';
import '../../../models/badge_model.dart';
import '../../../services/profile/badge_service.dart';
import 'badge_card.dart';

class BadgesSection extends StatefulWidget {
  const BadgesSection({
    super.key,
  });

  @override
  State<BadgesSection> createState() =>
      _BadgesSectionState();
}

class _BadgesSectionState
    extends State<BadgesSection> {
  final BadgeService _badgeService =
      BadgeService();

  bool _isLoading = true;
  bool _hasLoadError = false;

  List<Map<String, dynamic>> _badgeRows = [];

  static const Map<String, String>
      _badgeEmojis = {
    'early_bird': '🌅',
    'night_owl': '🦉',
    'streak_7': '🔥',
    'focus_100': '⚡',
    'planner_pro': '📅',
    'zen_master': '🧘',
  };

  static const List<String> _badgeOrder = [
    'early_bird',
    'night_owl',
    'streak_7',
    'focus_100',
    'planner_pro',
    'zen_master',
  ];

  @override
  void initState() {
    super.initState();

    _loadBadges();
  }

  Future<void> _loadBadges() async {
    if (mounted) {
      setState(() {
        _isLoading = true;
        _hasLoadError = false;
      });
    }

    try {

      final List<Map<String, dynamic>>
          badgeRows =
          await _badgeService.getBadges();

      if (!mounted) {
        return;
      }

      setState(() {
        _badgeRows = badgeRows;
        _isLoading = false;
        _hasLoadError = false;
      });
    } catch (error) {
      debugPrint(
        'Unable to load badges: $error',
      );

      if (!mounted) {
        return;
      }

      setState(() {
        _isLoading = false;
        _hasLoadError = true;
      });
    }
  }

  String _localizedBadgeName(
    AppLocalizations localizations,
    String badgeKey,
  ) {
    switch (badgeKey) {
      case 'early_bird':
        return localizations.earlyBird;

      case 'night_owl':
        return localizations.nightOwl;

      case 'streak_7':
        return localizations.streakSeven;

      case 'focus_100':
        return localizations.focusOneHundredHours;

      case 'planner_pro':
        return localizations.plannerPro;

      case 'zen_master':
        return localizations.zenMaster;

      default:
        return localizations.badge;
    }
  }

  List<BadgeModel> _buildLocalizedBadges(
    AppLocalizations localizations,
  ) {
    return _badgeOrder.map(
      (String badgeKey) {
        final Map<String, dynamic> badgeRow =
            _badgeRows.firstWhere(
          (Map<String, dynamic> row) {
            return row['badge_key']
                    ?.toString() ==
                badgeKey;
          },
          orElse: () {
            return <String, dynamic>{
              'badge_key': badgeKey,
              'unlocked': false,
            };
          },
        );

        return BadgeModel(
          emoji:
              _badgeEmojis[badgeKey] ??
                  '🏅',
          title: _localizedBadgeName(
            localizations,
            badgeKey,
          ),
          earned:
              badgeRow['unlocked']
                      as bool? ??
                  false,
        );
      },
    ).toList();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations =
        AppLocalizations.of(context)!;

    final ColorScheme colorScheme =
        Theme.of(context).colorScheme;

    if (_isLoading) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child:
              CircularProgressIndicator(),
        ),
      );
    }

    if (_hasLoadError) {
      return Center(
        child: Column(
          mainAxisSize:
              MainAxisSize.min,
          children: [
            Text(
              localizations
                  .unableToLoadBadges,
              textAlign:
                  TextAlign.center,
              style: TextStyle(
                color:
                    colorScheme.error,
              ),
            ),
            const SizedBox(
              height: 12,
            ),
            TextButton.icon(
              onPressed: _loadBadges,
              icon: const Icon(
                Icons.refresh,
              ),
              label: Text(
                localizations.tryAgain,
              ),
            ),
          ],
        ),
      );
    }

    final List<BadgeModel> badges =
        _buildLocalizedBadges(
      localizations,
    );

    final int earnedCount =
        badges
            .where(
              (BadgeModel badge) =>
                  badge.earned,
            )
            .length;
=======
import '../../../models/badge_model.dart';
import 'badge_card.dart';

class BadgesSection extends StatelessWidget {
  const BadgesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    final badges = [
      const BadgeModel(
        emoji: "🌅",
        title: "Early Bird",
        earned: true,
      ),
      const BadgeModel(
        emoji: "🦉",
        title: "Night Owl",
        earned: true,
      ),
      const BadgeModel(
        emoji: "🔥",
        title: "Streak 7",
        earned: true,
      ),
      const BadgeModel(
        emoji: "⚡",
        title: "Focus 100h",
        earned: false,
      ),
      const BadgeModel(
        emoji: "📅",
        title: "Planner Pro",
        earned: true,
      ),
      const BadgeModel(
        emoji: "🧘",
        title: "Zen Master",
        earned: false,
      ),
    ];
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52

    return SizedBox(
      width: double.infinity,
      child: Column(
<<<<<<< HEAD
        crossAxisAlignment:
            CrossAxisAlignment.start,
=======
        crossAxisAlignment: CrossAxisAlignment.start,
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
        children: [
          Row(
            children: [
              Text(
<<<<<<< HEAD
                localizations.badges
                    .toUpperCase(),
                style: TextStyle(
                  color: colorScheme
                      .onSurfaceVariant,
                  fontWeight:
                      FontWeight.bold,
=======
                "BADGES",
                style: TextStyle(
                  color: colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.bold,
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
                ),
              ),
              const Spacer(),
              Text(
<<<<<<< HEAD
                localizations.badgesEarned(
                  earnedCount,
                  badges.length,
                ),
                style: TextStyle(
                  color:
                      colorScheme.primary,
                  fontWeight:
                      FontWeight.bold,
=======
                "4/6 earned",
                style: TextStyle(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.bold,
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
                ),
              ),
            ],
          ),
<<<<<<< HEAD
          const SizedBox(
            height: 18,
          ),
          LayoutBuilder(
            builder: (
              BuildContext context,
              BoxConstraints constraints,
            ) {
              int crossAxisCount = 3;

              if (constraints.maxWidth >=
                  1000) {
                crossAxisCount = 6;
              } else if (constraints
                      .maxWidth >=
                  700) {
=======
          const SizedBox(height: 18),
          LayoutBuilder(
            builder: (context, constraints) {
              int crossAxisCount = 3;

              if (constraints.maxWidth >= 1000) {
                crossAxisCount = 6;
              } else if (constraints.maxWidth >= 700) {
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
                crossAxisCount = 4;
              }

              return GridView.builder(
                shrinkWrap: true,
<<<<<<< HEAD
                physics:
                    const NeverScrollableScrollPhysics(),
                itemCount:
                    badges.length,
                gridDelegate:
                    SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount:
                      crossAxisCount,
                  crossAxisSpacing:
                      12,
                  mainAxisSpacing:
                      12,
                  childAspectRatio:
                      1.1,
                ),
                itemBuilder: (
                  BuildContext context,
                  int index,
                ) {
                  return BadgeCard(
                    badge:
                        badges[index],
=======
                physics: const NeverScrollableScrollPhysics(),
                itemCount: badges.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 1.1,
                ),
                itemBuilder: (context, index) {
                  return BadgeCard(
                    badge: badges[index],
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}