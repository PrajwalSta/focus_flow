import 'package:flutter/material.dart';

<<<<<<< HEAD
import '../../../l10n/app_localizations.dart';
=======
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
import '../../../models/stat_model.dart';
import '../../theme/app_colors.dart';
import 'stat_card.dart';

class ProfileStats extends StatelessWidget {
<<<<<<< HEAD
  final int streak;
  final int completedTasks;
  final int focusHours;
  final String membership;

  const ProfileStats({
    super.key,
    required this.streak,
    required this.completedTasks,
    required this.focusHours,
    required this.membership,
  });

  @override
  Widget build(BuildContext context) {
    final AppLocalizations localizations =
        AppLocalizations.of(context)!;

    final List<StatModel> stats = [
      StatModel(
        icon: Icons.local_fire_department,
        value: streak.toString(),
        label: localizations.days,
        color: AppColors.orange,
      ),
      StatModel(
        icon: Icons.check_box,
        value: completedTasks.toString(),
        label: localizations.done,
        color: AppColors.cyan,
      ),
      StatModel(
        icon: Icons.bolt,
        value: focusHours.toString(),
        label: localizations.hours,
        color: AppColors.primary,
      ),
      StatModel(
        icon: Icons.emoji_events,
        value: membership,
        label: localizations.membership,
=======
  const ProfileStats({super.key});

  @override
  Widget build(BuildContext context) {
    final stats = [
      StatModel(
        icon: Icons.local_fire_department,
        value: "7",
        label: "days",
        color: AppColors.orange,
      ),
      const StatModel(
        icon: Icons.check_box,
        value: "142",
        label: "done",
        color: AppColors.cyan,
      ),
      const StatModel(
        icon: Icons.bolt,
        value: "98",
        label: "hours",
        color: AppColors.primary,
      ),
      const StatModel(
        icon: Icons.emoji_events,
        value: "12",
        label: "pro",
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
        color: AppColors.yellow,
      ),
    ];

    return SizedBox(
      width: double.infinity,
      child: LayoutBuilder(
<<<<<<< HEAD
        builder: (
          BuildContext context,
          BoxConstraints constraints,
        ) {
=======
        builder: (context, constraints) {
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
          int crossAxisCount = 4;

          if (constraints.maxWidth < 700) {
            crossAxisCount = 2;
          }

          return GridView.builder(
            shrinkWrap: true,
<<<<<<< HEAD
            physics:
                const NeverScrollableScrollPhysics(),
            itemCount: stats.length,
            gridDelegate:
                SliverGridDelegateWithFixedCrossAxisCount(
=======
            physics: const NeverScrollableScrollPhysics(),
            itemCount: stats.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.45,
            ),
<<<<<<< HEAD
            itemBuilder: (
              BuildContext context,
              int index,
            ) {
=======
            itemBuilder: (context, index) {
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
              return StatCard(
                stat: stats[index],
              );
            },
          );
        },
      ),
    );
  }
}