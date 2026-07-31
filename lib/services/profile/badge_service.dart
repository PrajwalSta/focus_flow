import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class BadgeService {
  final SupabaseClient _supabase =
      Supabase.instance.client;

  bool _isCheckingBadges = false;

  bool _hasValidSessionFor(
    String userId,
  ) {
    final User? currentUser =
        _supabase.auth.currentUser;

    final Session? currentSession =
        _supabase.auth.currentSession;

    return currentUser != null &&
        currentSession != null &&
        currentUser.id == userId;
  }

  Future<void> checkBadges() async {
    if (_isCheckingBadges) {
      debugPrint(
        'Badge checking skipped: '
        'another badge check is already running.',
      );
      return;
    }

    final User? user =
        _supabase.auth.currentUser;

    final Session? session =
        _supabase.auth.currentSession;

    if (user == null || session == null) {
      debugPrint(
        'Badge checking skipped: '
        'user session is unavailable.',
      );
      return;
    }

    final String userId =
        user.id;

    _isCheckingBadges = true;

    try {
      debugPrint(
        'Checking badges for user: $userId',
      );

      final Map<String, dynamic>? profile =
          await _supabase
              .from('profiles')
              .select(
                'streak, completed_tasks, focus_minutes',
              )
              .eq(
                'id',
                userId,
              )
              .maybeSingle();

      if (!_hasValidSessionFor(userId)) {
        debugPrint(
          'Badge checking stopped: '
          'session became unavailable '
          'after loading profile.',
        );
        return;
      }

      if (profile == null) {
        debugPrint(
          'Badge checking skipped: '
          'profile was not found.',
        );
        return;
      }

      final int streak =
          _readInt(
        profile['streak'],
      );

      final int completedTasks =
          _readInt(
        profile['completed_tasks'],
      );

      final int focusMinutes =
          _readInt(
        profile['focus_minutes'],
      );

      final int focusHours =
          focusMinutes ~/ 60;

      final List<Map<String, dynamic>>
          badgeDefinitions =
          <Map<String, dynamic>>[
        <String, dynamic>{
          'key': 'early_bird',
          'name': 'Early Bird',
          'unlocked':
              completedTasks >= 10,
        },
        <String, dynamic>{
          'key': 'night_owl',
          'name': 'Night Owl',
          'unlocked':
              focusHours >= 20,
        },
        <String, dynamic>{
          'key': 'streak_7',
          'name': 'Streak 7',
          'unlocked':
              streak >= 7,
        },
        <String, dynamic>{
          'key': 'focus_100',
          'name': 'Focus 100h',
          'unlocked':
              focusHours >= 100,
        },
        <String, dynamic>{
          'key': 'planner_pro',
          'name': 'Planner Pro',
          'unlocked':
              completedTasks >= 50,
        },
        <String, dynamic>{
          'key': 'zen_master',
          'name': 'Zen Master',
          'unlocked':
              streak >= 365,
        },
      ];

      for (final Map<String, dynamic> badge
          in badgeDefinitions) {
        if (!_hasValidSessionFor(userId)) {
          debugPrint(
            'Badge checking stopped: '
            'session became unavailable.',
          );
          return;
        }

        final bool saved =
            await _saveBadge(
          userId: userId,
          key: badge['key'] as String,
          name: badge['name'] as String,
          unlocked:
              badge['unlocked'] as bool,
        );

        if (!saved) {
          debugPrint(
            'Badge checking stopped at '
            '${badge['key']}.',
          );
          return;
        }
      }

      debugPrint(
        'Badges checked successfully.',
      );
    } on PostgrestException catch (error, stackTrace) {
      debugPrint(
        'Unable to check badges: '
        '${error.message}',
      );

      debugPrint(
        'Postgrest code: ${error.code}',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );
    } catch (error, stackTrace) {
      debugPrint(
        'Unable to check badges: $error',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );
    } finally {
      _isCheckingBadges = false;
    }
  }

  Future<bool> _saveBadge({
    required String userId,
    required String key,
    required String name,
    required bool unlocked,
  }) async {
    if (!_hasValidSessionFor(userId)) {
      debugPrint(
        'Badge save skipped for $key: '
        'user session is unavailable.',
      );
      return false;
    }

    try {
      debugPrint(
        'Saving badge $key for user $userId',
      );

      final Map<String, dynamic>? existingBadge =
          await _supabase
              .from('badges')
              .select(
                'unlocked, unlocked_at',
              )
              .eq(
                'user_id',
                userId,
              )
              .eq(
                'badge_key',
                key,
              )
              .maybeSingle();

      if (!_hasValidSessionFor(userId)) {
        debugPrint(
          'Badge save stopped for $key: '
          'session became unavailable '
          'after badge lookup.',
        );
        return false;
      }

      final bool wasUnlocked =
          existingBadge?['unlocked'] == true;

      String? unlockedAt =
          existingBadge?['unlocked_at']
              ?.toString();

      if (unlocked && !wasUnlocked) {
        unlockedAt =
            DateTime.now()
                .toUtc()
                .toIso8601String();
      }

      await _supabase
          .from('badges')
          .upsert(
        <String, dynamic>{
          'user_id':
              userId,
          'badge_key':
              key,
          'badge_name':
              name,
          'unlocked':
              unlocked,
          'unlocked_at':
              unlockedAt,
        },
        onConflict:
            'user_id,badge_key',
      );

      if (!_hasValidSessionFor(userId)) {
        debugPrint(
          'Badge save completed but '
          'session is no longer available.',
        );
        return false;
      }

      debugPrint(
        'Badge saved successfully: $key',
      );

      return true;
    } on PostgrestException catch (error, stackTrace) {
      debugPrint(
        'Unable to save badge $key: '
        '${error.message}',
      );

      debugPrint(
        'Postgrest code: ${error.code}',
      );

      debugPrint(
        'Authenticated user: '
        '${_supabase.auth.currentUser?.id}',
      );

      debugPrint(
        'Expected user: $userId',
      );

      debugPrint(
        'Session exists: '
        '${_supabase.auth.currentSession != null}',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );

      return false;
    } catch (error, stackTrace) {
      debugPrint(
        'Unexpected error saving '
        'badge $key: $error',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );

      return false;
    }
  }

  Future<List<Map<String, dynamic>>>
      getBadges() async {
    final User? user =
        _supabase.auth.currentUser;

    final Session? session =
        _supabase.auth.currentSession;

    if (user == null || session == null) {
      debugPrint(
        'Badge loading skipped: '
        'user session is unavailable.',
      );

      return <Map<String, dynamic>>[];
    }

    final String userId =
        user.id;

    try {
      final List<Map<String, dynamic>>
          badges =
          await _supabase
              .from('badges')
              .select()
              .eq(
                'user_id',
                userId,
              )
              .order(
                'created_at',
                ascending: true,
              );

      if (!_hasValidSessionFor(userId)) {
        debugPrint(
          'Badge loading stopped: '
          'session became unavailable.',
        );

        return <Map<String, dynamic>>[];
      }

      debugPrint(
        'Loaded badges: '
        '${badges.length}',
      );

      return badges;
    } on PostgrestException catch (error, stackTrace) {
      debugPrint(
        'Unable to load badges: '
        '${error.message}',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );

      return <Map<String, dynamic>>[];
    } catch (error, stackTrace) {
      debugPrint(
        'Unable to load badges: $error',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );

      return <Map<String, dynamic>>[];
    }
  }

  int _readInt(
    dynamic value,
  ) {
    if (value is int) {
      return value;
    }

    if (value is num) {
      return value.toInt();
    }

    return int.tryParse(
          value?.toString() ?? '',
        ) ??
        0;
  }
}