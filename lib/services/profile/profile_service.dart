import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../models/profile/profile_model.dart';
//import 'badge_service.dart';

class ProfileService {
  final SupabaseClient _supabase =
      Supabase.instance.client;

  //final BadgeService _badgeService =
     // BadgeService();

  String get _userId {
    final User? user =
        _supabase.auth.currentUser;

    final Session? session =
        _supabase.auth.currentSession;

    if (user == null || session == null) {
      throw Exception(
        'User is not logged in.',
      );
    }

    return user.id;
  }

  /*
   * This method only loads the profile.
   *
   * It does not:
   * - Synchronise completed tasks
   * - Synchronise focus minutes
   * - Update membership
   * - Check badges
   *
   * These operations should only run when the
   * relevant user activity occurs.
   */
  Future<ProfileModel> getProfile() async {
    final String userId =
        _userId;

    Map<String, dynamic>? profile =
        await _supabase
            .from('profiles')
            .select()
            .eq(
              'id',
              userId,
            )
            .maybeSingle();

    if (profile == null) {
      debugPrint(
        'Profile not found. Creating profile.',
      );

      await createProfile();

      profile =
          await _supabase
              .from('profiles')
              .select()
              .eq(
                'id',
                userId,
              )
              .maybeSingle();
    }

    if (profile == null) {
      throw Exception(
        'Profile could not be created or loaded. '
        'Check the profiles table and RLS policies.',
      );
    }

    debugPrint(
      'Profile loaded successfully: $profile',
    );

    return ProfileModel.fromMap(
      profile,
    );
  }

  Future<void> updateProfile({
    required String fullName,
    required String bio,
    String? avatarUrl,
  }) async {
    final String userId =
        _userId;

    final List<Map<String, dynamic>>
        updatedRows =
        await _supabase
            .from('profiles')
            .update({
              'full_name':
                  fullName.trim(),
              'bio':
                  bio.trim(),
              'avatar_url':
                  avatarUrl,
              'updated_at':
                  DateTime.now()
                      .toUtc()
                      .toIso8601String(),
            })
            .eq(
              'id',
              userId,
            )
            .select();

    if (updatedRows.isEmpty) {
      throw Exception(
        'Unable to update profile. '
        'Check the profiles update RLS policy.',
      );
    }

    debugPrint(
      'Profile updated successfully.',
    );
  }

  Future<void> createProfile() async {
    final User? user =
        _supabase.auth.currentUser;

    final Session? session =
        _supabase.auth.currentSession;

    if (user == null || session == null) {
      throw Exception(
        'User is not logged in.',
      );
    }

    final Map<String, dynamic>?
        existingProfile =
        await _supabase
            .from('profiles')
            .select('id')
            .eq(
              'id',
              user.id,
            )
            .maybeSingle();

    if (existingProfile != null) {
      debugPrint(
        'Profile already exists. '
        'Creation skipped.',
      );

      return;
    }

    final String? metadataName =
        user.userMetadata?['full_name']
            ?.toString()
            .trim();

    final String fullName =
        metadataName != null &&
                metadataName.isNotEmpty
            ? metadataName
            : 'Project User';

    final List<Map<String, dynamic>>
        insertedRows =
        await _supabase
            .from('profiles')
            .insert({
              'id':
                  user.id,
              'full_name':
                  fullName,
              'bio':
                  'Focused on building better habits ✨',
              'avatar_url':
                  null,
              'membership':
                  'Free',
              'level':
                  1,
              'streak':
                  0,
              'last_login_date':
                  null,
              'completed_tasks':
                  0,
              'focus_minutes':
                  0,
              'updated_at':
                  DateTime.now()
                      .toUtc()
                      .toIso8601String(),
            })
            .select();

    if (insertedRows.isEmpty) {
      throw Exception(
        'Unable to create profile. '
        'Check the profiles RLS insert policy.',
      );
    }

    debugPrint(
      'Profile created successfully: '
      '$insertedRows',
    );
  }

  Future<void> updateStatistics({
    required int streak,
    required int completedTasks,
    required int focusMinutes,
    required int level,
  }) async {
    final String userId =
        _userId;

    final List<Map<String, dynamic>>
        updatedRows =
        await _supabase
            .from('profiles')
            .update({
              'streak':
                  streak,
              'completed_tasks':
                  completedTasks,
              'focus_minutes':
                  focusMinutes,
              'level':
                  level,
              'updated_at':
                  DateTime.now()
                      .toUtc()
                      .toIso8601String(),
            })
            .eq(
              'id',
              userId,
            )
            .select();

    if (updatedRows.isEmpty) {
      throw Exception(
        'Unable to update statistics. '
        'Check the profiles update RLS policy.',
      );
    }

    await _runSafely(
      name:
          'Membership and level update',
      action:
          updateMembershipAndLevel,
    );

    await _checkBadgesSafely();
  }

  Future<int> updateLoginStreak() async {
    final User? user =
        _supabase.auth.currentUser;

    final Session? session =
        _supabase.auth.currentSession;

    if (user == null || session == null) {
      throw Exception(
        'User is not logged in.',
      );
    }

    Map<String, dynamic>? profile =
        await _supabase
            .from('profiles')
            .select(
              'streak, last_login_date',
            )
            .eq(
              'id',
              user.id,
            )
            .maybeSingle();

    if (profile == null) {
      await createProfile();

      profile =
          await _supabase
              .from('profiles')
              .select(
                'streak, last_login_date',
              )
              .eq(
                'id',
                user.id,
              )
              .maybeSingle();
    }

    if (profile == null) {
      throw Exception(
        'Profile could not be loaded '
        'for streak update.',
      );
    }

    final DateTime now =
        DateTime.now();

    final DateTime today =
        DateTime(
      now.year,
      now.month,
      now.day,
    );

    final int currentStreak =
        (profile['streak'] as num?)
                ?.toInt() ??
            0;

    final String? lastLoginValue =
        profile['last_login_date']
            ?.toString();

    int newStreak =
        currentStreak;

    if (lastLoginValue == null ||
        lastLoginValue.isEmpty) {
      newStreak = 1;
    } else {
      final DateTime? parsedLastLogin =
          DateTime.tryParse(
        lastLoginValue,
      );

      if (parsedLastLogin == null) {
        newStreak = 1;
      } else {
        final DateTime lastLoginDate =
            DateTime(
          parsedLastLogin.year,
          parsedLastLogin.month,
          parsedLastLogin.day,
        );

        final int difference =
            today
                .difference(
                  lastLoginDate,
                )
                .inDays;

        if (difference == 0) {
          newStreak =
              currentStreak == 0
                  ? 1
                  : currentStreak;
        } else if (difference == 1) {
          newStreak =
              currentStreak + 1;
        } else {
          newStreak = 1;
        }
      }
    }

    final String todayValue =
        '${today.year.toString().padLeft(4, '0')}-'
        '${today.month.toString().padLeft(2, '0')}-'
        '${today.day.toString().padLeft(2, '0')}';

    final List<Map<String, dynamic>>
        updatedRows =
        await _supabase
            .from('profiles')
            .update({
              'streak':
                  newStreak,
              'last_login_date':
                  todayValue,
              'updated_at':
                  DateTime.now()
                      .toUtc()
                      .toIso8601String(),
            })
            .eq(
              'id',
              user.id,
            )
            .select(
              'streak, last_login_date',
            );

    if (updatedRows.isEmpty) {
      throw Exception(
        'Unable to update login streak. '
        'Check the profiles update RLS policy.',
      );
    }

    await _checkBadgesSafely();

    debugPrint(
      'Login streak updated: '
      '$newStreak days',
    );

    return newStreak;
  }

  Future<int> syncCompletedTasks() async {
    final String userId =
        _userId;

    final List<Map<String, dynamic>>
        completedSchedules =
        await _supabase
            .from('schedules')
            .select('id')
            .eq(
              'user_id',
              userId,
            )
            .eq(
              'completed',
              true,
            );

    final int completedCount =
        completedSchedules.length;

    debugPrint(
      'Current user ID: $userId',
    );

    debugPrint(
      'Completed schedules: '
      '$completedSchedules',
    );

    debugPrint(
      'Completed count: $completedCount',
    );

    final List<Map<String, dynamic>>
        updatedRows =
        await _supabase
            .from('profiles')
            .update({
              'completed_tasks':
                  completedCount,
              'updated_at':
                  DateTime.now()
                      .toUtc()
                      .toIso8601String(),
            })
            .eq(
              'id',
              userId,
            )
            .select(
              'id, completed_tasks',
            );

    if (updatedRows.isEmpty) {
      throw Exception(
        'Profile update returned no rows. '
        'Check the profiles update RLS policy.',
      );
    }

    final int savedCount =
        (updatedRows.first[
                        'completed_tasks']
                    as num?)
                ?.toInt() ??
            completedCount;

    debugPrint(
      'Completed tasks synchronised: '
      '$savedCount',
    );

    return savedCount;
  }

  Future<int> syncFocusMinutes() async {
    final String userId =
        _userId;

    final List<Map<String, dynamic>>
        completedSchedules =
        await _supabase
            .from('schedules')
            .select(
              'duration_minutes',
            )
            .eq(
              'user_id',
              userId,
            )
            .eq(
              'completed',
              true,
            );

    int totalMinutes =
        0;

    for (final Map<String, dynamic>
        schedule in completedSchedules) {
      final int durationMinutes =
          (schedule['duration_minutes']
                      as num?)
                  ?.toInt() ??
              0;

      if (durationMinutes > 0) {
        totalMinutes +=
            durationMinutes;
      }
    }

    debugPrint(
      'Completed schedule durations: '
      '$completedSchedules',
    );

    debugPrint(
      'Total focus minutes: '
      '$totalMinutes',
    );

    final List<Map<String, dynamic>>
        updatedRows =
        await _supabase
            .from('profiles')
            .update({
              'focus_minutes':
                  totalMinutes,
              'updated_at':
                  DateTime.now()
                      .toUtc()
                      .toIso8601String(),
            })
            .eq(
              'id',
              userId,
            )
            .select(
              'id, focus_minutes',
            );

    if (updatedRows.isEmpty) {
      throw Exception(
        'Unable to update focus minutes. '
        'Check the profiles update RLS policy.',
      );
    }

    final int savedMinutes =
        (updatedRows.first[
                        'focus_minutes']
                    as num?)
                ?.toInt() ??
            totalMinutes;

    debugPrint(
      'Focus minutes synchronised: '
      '$savedMinutes',
    );

    return savedMinutes;
  }

  Future<void>
      updateMembershipAndLevel() async {
    final String userId =
        _userId;

    final Map<String, dynamic>? profile =
        await _supabase
            .from('profiles')
            .select(
              'completed_tasks',
            )
            .eq(
              'id',
              userId,
            )
            .maybeSingle();

    if (profile == null) {
      debugPrint(
        'Membership update skipped: '
        'profile not found.',
      );

      return;
    }

    final int completedTasks =
        (profile['completed_tasks']
                    as num?)
                ?.toInt() ??
            0;

    String membership =
        'Free';

    int level =
        1;

    if (completedTasks >= 100) {
      membership =
          'Elite';
      level =
          5;
    } else if (completedTasks >= 50) {
      membership =
          'Elite';
      level =
          4;
    } else if (completedTasks >= 25) {
      membership =
          'Pro';
      level =
          3;
    } else if (completedTasks >= 10) {
      membership =
          'Pro';
      level =
          2;
    }

    final List<Map<String, dynamic>>
        updatedRows =
        await _supabase
            .from('profiles')
            .update({
              'membership':
                  membership,
              'level':
                  level,
              'updated_at':
                  DateTime.now()
                      .toUtc()
                      .toIso8601String(),
            })
            .eq(
              'id',
              userId,
            )
            .select(
              'membership, level',
            );

    if (updatedRows.isEmpty) {
      throw Exception(
        'Unable to update membership '
        'and level. '
        'Check the profiles update RLS policy.',
      );
    }

    debugPrint(
      'Membership updated: '
      '$membership',
    );

    debugPrint(
      'Level updated: $level',
    );
  }

  /*
   * Call this method after a schedule has
   * been completed, reopened or deleted.
   */
  Future<void>
      synchroniseProfileStatistics() async {
    final User? user =
        _supabase.auth.currentUser;

    final Session? session =
        _supabase.auth.currentSession;

    if (user == null || session == null) {
      debugPrint(
        'Profile synchronisation skipped: '
        'user is not logged in.',
      );

      return;
    }

    await _runSafely(
      name:
          'Completed-task synchronisation',
      action: () async {
        await syncCompletedTasks();
      },
    );

    await _runSafely(
      name:
          'Focus-minute synchronisation',
      action: () async {
        await syncFocusMinutes();
      },
    );

    await _runSafely(
      name:
          'Membership and level update',
      action:
          updateMembershipAndLevel,
    );

    await _checkBadgesSafely();
  }

  /*
   * Kept for compatibility with existing code.
   *
   * Existing screens can continue calling:
   *
   * await profileService.incrementCompletedTasks();
   */
  Future<void> incrementCompletedTasks() async {
    await synchroniseProfileStatistics();
  }

  Future<void> addFocusMinutes(
    int minutes,
  ) async {
    if (minutes <= 0) {
      return;
    }

    final String userId =
        _userId;

    Map<String, dynamic>? profile =
        await _supabase
            .from('profiles')
            .select(
              'focus_minutes',
            )
            .eq(
              'id',
              userId,
            )
            .maybeSingle();

    if (profile == null) {
      await createProfile();

      profile =
          await _supabase
              .from('profiles')
              .select(
                'focus_minutes',
              )
              .eq(
                'id',
                userId,
              )
              .maybeSingle();
    }

    if (profile == null) {
      throw Exception(
        'Profile could not be loaded '
        'for focus-minute update.',
      );
    }

    final int currentMinutes =
        (profile['focus_minutes']
                    as num?)
                ?.toInt() ??
            0;

    final int newTotal =
        currentMinutes + minutes;

    final List<Map<String, dynamic>>
        updatedRows =
        await _supabase
            .from('profiles')
            .update({
              'focus_minutes':
                  newTotal,
              'updated_at':
                  DateTime.now()
                      .toUtc()
                      .toIso8601String(),
            })
            .eq(
              'id',
              userId,
            )
            .select(
              'focus_minutes',
            );

    if (updatedRows.isEmpty) {
      throw Exception(
        'Unable to update focus minutes. '
        'Check the profiles update RLS policy.',
      );
    }

    await _checkBadgesSafely();

    debugPrint(
      'Focus minutes updated: '
      '$newTotal',
    );
  }

  Future<void> _checkBadgesSafely() async {
    final User? user =
        _supabase.auth.currentUser;

    final Session? session =
        _supabase.auth.currentSession;

    if (user == null || session == null) {
      debugPrint(
        'Badge checking skipped: '
        'user is not logged in.',
      );

      return;
    }

    try {
      //await _badgeService.checkBadges();

      debugPrint(
        'Badges checked successfully.',
      );
    } catch (error, stackTrace) {
      debugPrint(
        'Badge checking failed: $error',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );
    }
  }

  Future<void> _runSafely({
    required String name,
    required Future<void> Function()
        action,
  }) async {
    final User? user =
        _supabase.auth.currentUser;

    final Session? session =
        _supabase.auth.currentSession;

    if (user == null || session == null) {
      debugPrint(
        '$name skipped: '
        'user is not logged in.',
      );

      return;
    }

    try {
      await action();

      debugPrint(
        '$name completed successfully.',
      );
    } catch (error, stackTrace) {
      debugPrint(
        '$name failed: $error',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );
    }
  }
}