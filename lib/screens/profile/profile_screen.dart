<<<<<<< HEAD
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../l10n/app_localizations.dart';
import '../../../models/profile/profile_model.dart';
import '../../services/profile/badge_service.dart';
import '../../services/profile/profile_service.dart';
=======
import 'package:flutter/material.dart';

>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
import '../main_screen.dart';
import '../theme/app_constants.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/profile/badges_section.dart';
import '../widgets/profile/profile_avatar.dart';
import '../widgets/profile/profile_header.dart';
import '../widgets/profile/profile_stats.dart';
import '../widgets/profile/recent_activity.dart';
<<<<<<< HEAD
import 'edit_profile_screen.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
  });

  @override
  State<ProfileScreen> createState() {
    return _ProfileScreenState();
  }
}

class _ProfileScreenState extends State<ProfileScreen> {
  final SupabaseClient _supabase =
      Supabase.instance.client;

  final ProfileService _profileService =
      ProfileService();

  final BadgeService _badgeService =
      BadgeService();

  ProfileModel? profile;

  bool isLoading = true;
  bool hasLoadError = false;

  bool _isLoadingProfile = false;
  bool _isUpdatingStreak = false;
  bool _hasUpdatedStreak = false;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback(
      (_) {
        if (!mounted) {
          return;
        }

        unawaited(
          _initialiseProfile(),
        );
      },
    );
  }

  Future<void> _initialiseProfile() async {
    final User? user =
        _supabase.auth.currentUser;

    final Session? session =
        _supabase.auth.currentSession;

    if (user == null || session == null) {
      debugPrint(
        'Profile loading skipped: '
        'user session is unavailable.',
      );

      if (!mounted) {
        return;
      }

      setState(() {
        isLoading = false;
        hasLoadError = true;
      });

      return;
    }

    await _loadProfile(
      updateStreak: true,
    );
  }

  Future<void> _loadProfile({
    bool updateStreak = false,
  }) async {
    if (_isLoadingProfile) {
      return;
    }

    final User? user =
        _supabase.auth.currentUser;

    final Session? session =
        _supabase.auth.currentSession;

    if (user == null || session == null) {
      debugPrint(
        'Profile loading skipped: '
        'user session is unavailable.',
      );

      if (!mounted) {
        return;
      }

      setState(() {
        isLoading = false;
        hasLoadError = true;
      });

      return;
    }

    _isLoadingProfile = true;

    if (mounted) {
      setState(() {
        isLoading = profile == null;
        hasLoadError = false;
      });
    }

    try {
      final ProfileModel loadedProfile =
          await _profileService.getProfile();

      if (!mounted) {
        return;
      }

      setState(() {
        profile = loadedProfile;
        isLoading = false;
        hasLoadError = false;
      });

      if (updateStreak &&
          !_hasUpdatedStreak) {
        _hasUpdatedStreak = true;

        await _updateLoginStreakSafely();
      }

      final User? currentUser =
          _supabase.auth.currentUser;

      final Session? currentSession =
          _supabase.auth.currentSession;

      if (currentUser == null ||
          currentSession == null) {
        debugPrint(
          'Badge checking skipped: '
          'user session became unavailable.',
        );

        return;
      }

      await _badgeService.checkBadges();
    } catch (error, stackTrace) {
      debugPrint(
        'Profile loading error: $error',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );

      if (!mounted) {
        return;
      }

      setState(() {
        isLoading = false;
        hasLoadError = true;
      });
    } finally {
      _isLoadingProfile = false;
    }
  }

  Future<void> _updateLoginStreakSafely() async {
    if (_isUpdatingStreak) {
      return;
    }

    final User? user =
        _supabase.auth.currentUser;

    final Session? session =
        _supabase.auth.currentSession;

    if (user == null || session == null) {
      debugPrint(
        'Login streak update skipped: '
        'user session is unavailable.',
      );

      return;
    }

    _isUpdatingStreak = true;

    try {
      final int updatedStreak =
          await _profileService
              .updateLoginStreak();

      debugPrint(
        'Login streak updated safely: '
        '$updatedStreak',
      );

      final User? currentUser =
          _supabase.auth.currentUser;

      final Session? currentSession =
          _supabase.auth.currentSession;

      if (currentUser == null ||
          currentSession == null) {
        debugPrint(
          'Profile refresh skipped: '
          'user session became unavailable.',
        );

        return;
      }

      final ProfileModel refreshedProfile =
          await _profileService.getProfile();

      if (!mounted) {
        return;
      }

      setState(() {
        profile = refreshedProfile;
      });
    } catch (error, stackTrace) {
      debugPrint(
        'Login streak update failed: $error',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );
    } finally {
      _isUpdatingStreak = false;
    }
  }

  Future<void> _refreshProfile() async {
    await _loadProfile(
      updateStreak: false,
    );
  }

  void _changePage(
    BuildContext context,
    int index,
  ) {
    if (index == 4) {
      return;
    }

=======

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  void _changePage(BuildContext context, int index) {
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => MainScreen(
          initialIndex: index,
        ),
      ),
<<<<<<< HEAD
      (Route<dynamic> route) => false,
    );
  }

  Future<void> _openEditProfile() async {
    final ProfileModel? currentProfile =
        profile;

    if (currentProfile == null) {
      return;
    }

    final bool? updated =
        await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => EditProfileScreen(
          profile: currentProfile,
        ),
      ),
    );

    if (updated != true) {
      return;
    }

    await _refreshProfile();

    if (!mounted) {
      return;
    }

    final AppLocalizations localizations =
        AppLocalizations.of(context)!;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(
            localizations
                .profileUpdatedSuccessfully,
          ),
          behavior:
              SnackBarBehavior.floating,
        ),
      );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    final ThemeData theme =
        Theme.of(context);

    final AppLocalizations localizations =
        AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor:
          theme.scaffoldBackgroundColor,
      bottomNavigationBar: BottomNavBar(
        currentIndex: 4,
        onTap: (int index) {
          _changePage(
            context,
            index,
          );
=======
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      bottomNavigationBar: BottomNavBar(
        currentIndex: 4,
        onTap: (index) {
          _changePage(context, index);
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
        },
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(
            AppConstants.screen,
          ),
<<<<<<< HEAD
          child: _buildBody(
            localizations,
=======
          child: const SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ProfileHeader(),
                SizedBox(height: 24),
                ProfileAvatar(),
                SizedBox(height: 28),
                ProfileStats(),
                SizedBox(height: 30),
                BadgesSection(),
                SizedBox(height: 30),
                RecentActivity(),
                SizedBox(height: 30),
              ],
            ),
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
          ),
        ),
      ),
    );
  }
<<<<<<< HEAD

  Widget _buildBody(
    AppLocalizations localizations,
  ) {
    if (isLoading && profile == null) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (hasLoadError && profile == null) {
      return Center(
        child: Column(
          mainAxisSize:
              MainAxisSize.min,
          children: [
            const Icon(
              Icons.person_off_outlined,
              size: 48,
            ),
            const SizedBox(
              height: 14,
            ),
            Text(
              localizations
                  .unableToLoadProfile,
              textAlign:
                  TextAlign.center,
            ),
            const SizedBox(
              height: 16,
            ),
            ElevatedButton.icon(
              onPressed:
                  _initialiseProfile,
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

    final ProfileModel? currentProfile =
        profile;

    if (currentProfile == null) {
      return Center(
        child: Text(
          localizations
              .profileDataUnavailable,
          textAlign:
              TextAlign.center,
        ),
      );
    }

    return RefreshIndicator(
      onRefresh:
          _refreshProfile,
      child: SingleChildScrollView(
        physics:
            const AlwaysScrollableScrollPhysics(),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [
            ProfileHeader(
              onEditPressed:
                  _openEditProfile,
            ),
            const SizedBox(
              height: 24,
            ),
            ProfileAvatar(
              fullName:
                  currentProfile.fullName,
              bio:
                  currentProfile.bio,
              avatarUrl:
                  currentProfile.avatarUrl,
              membership:
                  currentProfile.membership,
              level:
                  currentProfile.level,
            ),
            const SizedBox(
              height: 28,
            ),
            ProfileStats(
              streak:
                  currentProfile.streak,
              completedTasks:
                  currentProfile.completedTasks,
              focusHours:
                  currentProfile.focusMinutes ~/
                      60,
              membership:
                  currentProfile.membership,
            ),
            const SizedBox(
              height: 30,
            ),
            const BadgesSection(),
            const SizedBox(
              height: 30,
            ),
            const RecentActivity(),
            const SizedBox(
              height: 30,
            ),
          ],
        ),
      ),
    );
  }
=======
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
}