import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
<<<<<<< HEAD
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/language_provider.dart';
import '../../providers/theme_provider.dart';
import '../../services/focus_mode/focus_mode_service.dart';
=======

>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
import '../auth/login_screen.dart';
import '../notifications/notifications_screen.dart';
import '../privacy/privacy_screen.dart';
import '../profile/profile_screen.dart';
import '../settings/focus_mode/focus_dnd_screen.dart';
import '../settings/language/language_screen.dart';
<<<<<<< HEAD
import '../settings/sleep_mode/sleep_mode_screen.dart';
import '../theme/app_colors.dart';
=======
import '../theme/app_colors.dart';
import '../theme/theme_provider.dart';
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
import '../theme_color/theme_color_screen.dart';
import '../widgets/settings/setting_tile.dart';
import '../widgets/settings/switch_setting_tile.dart';
import '../widgets/settings/toggle_tile.dart';

class SettingsScreen extends StatefulWidget {
<<<<<<< HEAD
  final VoidCallback onSleepSettingsUpdated;

  const SettingsScreen({
    super.key,
    required this.onSleepSettingsUpdated,
  });

  @override
  State<SettingsScreen> createState() =>
      _SettingsScreenState();
}

class _SettingsScreenState
    extends State<SettingsScreen> {
  final FocusModeService _focusModeService =
      FocusModeService();

  bool focusModeEnabled = false;
  int selectedBreak = 25;

  bool instagramBlocked = true;
  bool twitterBlocked = true;
  bool youtubeBlocked = true;
  bool tiktokBlocked = false;
  bool whatsappBlocked = false;

  bool doNotDisturb = true;

  TimeOfDay dndStartTime =
      const TimeOfDay(
    hour: 22,
    minute: 0,
  );

  TimeOfDay dndEndTime =
      const TimeOfDay(
    hour: 7,
    minute: 0,
  );

  bool isLoadingFocusSettings = true;
  bool isSavingDnd = false;

  @override
  void initState() {
    super.initState();
    _loadFocusModeSettings();
  }

  String _getCurrentLanguageLabel(
    String languageCode,
    AppLocalizations localizations,
  ) {
    switch (languageCode) {
      case 'ne':
        return localizations.nepali;
      case 'hi':
        return localizations.hindi;
      default:
        return localizations.english;
    }
  }

  Future<void> _loadFocusModeSettings({
    bool showError = true,
  }) async {
    try {
      final settings =
          await _focusModeService.loadSettings();

      if (!mounted) {
        return;
      }

      setState(() {
        focusModeEnabled =
            settings.focusModeEnabled;
        selectedBreak =
            settings.breakIntervalMinutes;
        instagramBlocked =
            settings.blockInstagram;
        twitterBlocked =
            settings.blockTwitter;
        youtubeBlocked =
            settings.blockYoutube;
        tiktokBlocked =
            settings.blockTiktok;
        whatsappBlocked =
            settings.blockWhatsapp;
        doNotDisturb =
            settings.dndEnabled;
        dndStartTime =
            settings.dndStartTime;
        dndEndTime =
            settings.dndEndTime;
        isLoadingFocusSettings = false;
      });
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        isLoadingFocusSettings = false;
      });

      if (showError) {
        final AppLocalizations localizations =
            AppLocalizations.of(context)!;

        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(
            SnackBar(
              content: Text(
                localizations
                    .unableToLoadDndSettings(
                  error.toString(),
                ),
              ),
            ),
          );
      }
    }
  }

  Future<void> _updateDoNotDisturb(
    bool value,
  ) async {
    if (isSavingDnd ||
        isLoadingFocusSettings) {
      return;
    }

    final bool previousValue =
        doNotDisturb;

    setState(() {
      doNotDisturb = value;
      isSavingDnd = true;
    });

    try {
      await _focusModeService.saveSettings(
        focusModeEnabled:
            focusModeEnabled,
        breakIntervalMinutes:
            selectedBreak,
        blockInstagram:
            instagramBlocked,
        blockTwitter:
            twitterBlocked,
        blockYoutube:
            youtubeBlocked,
        blockTiktok:
            tiktokBlocked,
        blockWhatsapp:
            whatsappBlocked,
        dndEnabled:
            doNotDisturb,
        dndStartTime:
            dndStartTime,
        dndEndTime:
            dndEndTime,
      );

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
              doNotDisturb
                  ? localizations.dndEnabled
                  : localizations.dndDisabled,
            ),
            behavior:
                SnackBarBehavior.floating,
          ),
        );
    } catch (error) {
      if (!mounted) {
        return;
      }

      setState(() {
        doNotDisturb =
            previousValue;
      });

      final AppLocalizations localizations =
          AppLocalizations.of(context)!;

      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(
            content: Text(
              localizations.unableToUpdateDnd(
                error.toString(),
              ),
            ),
          ),
        );
    } finally {
      if (mounted) {
        setState(() {
          isSavingDnd = false;
        });
      }
    }
  }

  Future<void> _openFocusModeScreen() async {
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const FocusDndScreen(),
      ),
    );

    if (!mounted) {
      return;
    }

    await _loadFocusModeSettings(
      showError: false,
    );
  }

  Future<void> _openSleepModeScreen() async {
    final bool? updated =
        await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) =>
            const SleepModeScreen(),
      ),
    );

    if (updated == true && mounted) {
      widget.onSleepSettingsUpdated();

      final AppLocalizations localizations =
          AppLocalizations.of(context)!;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            localizations
                .sleepModeSettingsUpdated,
          ),
          behavior:
              SnackBarBehavior.floating,
        ),
      );
    }
  }

  String _formatShortTime(
    TimeOfDay time,
    AppLocalizations localizations,
  ) {
    final int hour =
        time.hourOfPeriod == 0
            ? 12
            : time.hourOfPeriod;

    final String period =
        time.period == DayPeriod.am
            ? localizations.am
            : localizations.pm;

    if (time.minute == 0) {
      return '$hour $period';
    }

    final String minute =
        time.minute
            .toString()
            .padLeft(2, '0');

    return '$hour:$minute $period';
  }

  String _getDndSubtitle(
    AppLocalizations localizations,
  ) {
    if (isLoadingFocusSettings) {
      return localizations.loadingSettings;
    }

    if (!doNotDisturb) {
      return localizations.off;
    }

    return '${_formatShortTime(dndStartTime, localizations)} – '
        '${_formatShortTime(dndEndTime, localizations)} · '
        '${localizations.on}';
  }

  void signOutDialog() {
    final ThemeData theme =
        Theme.of(context);

    final ColorScheme colorScheme =
        theme.colorScheme;

    final AppLocalizations localizations =
        AppLocalizations.of(context)!;
=======
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool doNotDisturb = true;

  void openPage(String title) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => DemoPage(title: title),
      ),
    );
  }

  void signOutDialog() {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
<<<<<<< HEAD
          backgroundColor:
              theme.cardColor,
          shape:
              RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(18),
          ),
          title: Text(
            localizations.signOut,
            style: TextStyle(
              color:
                  colorScheme.onSurface,
              fontWeight:
                  FontWeight.w700,
            ),
          ),
          content: Text(
            localizations.signOutConfirmation,
            style: TextStyle(
              color: colorScheme
                  .onSurfaceVariant,
=======
          backgroundColor: theme.cardColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
          title: Text(
            'Sign Out',
            style: TextStyle(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w700,
            ),
          ),
          content: Text(
            'Are you sure you want to sign out?',
            style: TextStyle(
              color: colorScheme.onSurfaceVariant,
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
<<<<<<< HEAD
                Navigator.pop(
                  dialogContext,
                );
              },
              child: Text(
                localizations.cancel,
                style: TextStyle(
                  color: colorScheme
                      .onSurfaceVariant,
=======
                Navigator.pop(dialogContext);
              },
              child: Text(
                'Cancel',
                style: TextStyle(
                  color: colorScheme.onSurfaceVariant,
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
                ),
              ),
            ),
            TextButton(
<<<<<<< HEAD
              onPressed: () async {
                Navigator.pop(
                  dialogContext,
                );

                try {
                  await Supabase
                      .instance
                      .client
                      .auth
                      .signOut();

                  if (!mounted) {
                    return;
                  }

                  Navigator.of(context)
                      .pushAndRemoveUntil(
                    MaterialPageRoute(
                      builder: (_) =>
                          const LoginScreen(),
                    ),
                    (route) => false,
                  );
                } on AuthException catch (
                  error
                ) {
                  if (!mounted) {
                    return;
                  }

                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(
                    SnackBar(
                      content: Text(
                        error.message,
                      ),
                    ),
                  );
                } catch (error) {
                  if (!mounted) {
                    return;
                  }

                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(
                    SnackBar(
                      content: Text(
                        localizations.signOutFailed(
                          error.toString(),
                        ),
                      ),
                    ),
                  );
                }
              },
              child: Text(
                localizations.signOut,
                style: TextStyle(
                  color:
                      colorScheme.error,
                  fontWeight:
                      FontWeight.w700,
=======
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const LoginScreen(),
                  ),
                  (route) => false,
                );
              },
              child: Text(
                'Sign Out',
                style: TextStyle(
                  color: colorScheme.error,
                  fontWeight: FontWeight.w700,
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    final ThemeData theme =
        Theme.of(context);

    final ColorScheme colorScheme =
        theme.colorScheme;

    final AppLocalizations localizations =
        AppLocalizations.of(context)!;

    final LanguageProvider languageProvider =
        context.watch<LanguageProvider>();

    return Scaffold(
      backgroundColor:
          theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding:
              const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 8,
          ),
          child: LayoutBuilder(
            builder: (
              context,
              constraints,
            ) {
              return SingleChildScrollView(
                physics:
                    const BouncingScrollPhysics(),
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    minHeight:
                        constraints.maxHeight,
                  ),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      const SizedBox(
                        height: 8,
                      ),

                      sectionTitleWidget(
                        context,
                        localizations.profileSection,
                      ),

                      SettingsGroup(
                        children: [
                          SettingTile(
                            icon:
                                Icons.person_outline,
                            iconColor:
                                colorScheme.primary,
                            title:
                                localizations.profile,
                            subtitle:
                                localizations.profileSubtitle,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      const ProfileScreen(),
                                ),
                              );
                            },
                          ),

                          divider(context),

                          SettingTile(
                            icon:
                                Icons.lock_outline,
                            iconColor:
                                colorScheme.secondary,
                            title:
                                localizations.privacyAndSecurity,
                            subtitle:
                                localizations.privacySubtitle,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      const PrivacySecurityScreen(),
                                ),
                              );
                            },
                          ),
                        ],
                      ),

                      sectionTitleWidget(
                        context,
                        localizations.preferencesSection,
                      ),

                      SettingsGroup(
                        children: [
                          Consumer<ThemeProvider>(
                            builder: (
                              context,
                              themeProvider,
                              child,
                            ) {
                              return SwitchSettingTile(
                                icon: Icons
                                    .dark_mode_outlined,
                                iconColor:
                                    colorScheme.primary,
                                title:
                                    localizations.darkMode,
                                subtitle:
                                    themeProvider.isDarkMode
                                        ? localizations.darkModeOn
                                        : localizations.darkModeOff,
                                value:
                                    themeProvider.isDarkMode,
                                onChanged:
                                    themeProvider.toggleTheme,
                              );
                            },
                          ),

                          divider(context),

                          SettingTile(
                            key:const Key('notifications_setting_tile'),
                            icon: Icons
                                .notifications_none,
                            iconColor:
                                AppColors.yellow,
                            title:
                                localizations.notifications,
                            subtitle:
                                localizations.notificationsSubtitle,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      const NotificationsScreen(),
                                ),
                              );
                            },
                          ),

                          divider(context),

                          SettingTile(
                            icon: Icons
                                .color_lens_outlined,
                            iconColor:
                                AppColors.orange,
                            title:
                                localizations.themeColor,
                            subtitle:
                                localizations.themeColorSubtitle,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      const ThemeColorScreen(),
                                ),
                              );
                            },
                          ),

                          divider(context),

                          SettingTile(
                            icon:
                                Icons.language,
                            iconColor:
                                colorScheme.secondary,
                            title:
                                localizations.language,
                            subtitle:
                                _getCurrentLanguageLabel(
                              languageProvider.languageCode,
                              localizations,
                            ),
                            onTap: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      const LanguageScreen(),
                                ),
                              );

                              if (mounted) {
                                setState(() {});
                              }
                            },
                          ),
                        ],
                      ),

                      sectionTitleWidget(
                        context,
                        localizations.focusModesSection,
                      ),

                      SettingsGroup(
                        children: [
                          SettingTile(
                            icon:
                                Icons.phone_iphone,
                            iconColor:
                                colorScheme.primary,
                            title:
                                localizations.focusMode,
                            subtitle:
                                localizations.focusModeSubtitle,
                            onTap:
                                _openFocusModeScreen,
                          ),

                          divider(context),

                          SettingTile(
                            icon: Icons
                                .nightlight_rounded,
                            iconColor:
                                AppColors.yellow,
                            title:
                                localizations.sleepMode,
                            subtitle:
                                localizations.sleepModeSubtitle,
                            onTap:
                                _openSleepModeScreen,
                          ),

                          divider(context),

                          SwitchSettingTile(
                            icon:
                                Icons.shield_outlined,
                            iconColor:
                                colorScheme.error,
                            title:
                                localizations.doNotDisturb,
                            subtitle:
                                _getDndSubtitle(
                              localizations,
                            ),
                            value:
                                doNotDisturb,
                            onChanged:
                                _updateDoNotDisturb,
                          ),
                        ],
                      ),

                      const SizedBox(
                        height: 12,
                      ),

                      SizedBox(
                        width:
                            double.infinity,
                        height: 52,
                        child:
                            ElevatedButton.icon(
                          onPressed:
                              signOutDialog,
                          icon: Icon(
                            Icons.logout_rounded,
                            color:
                                colorScheme.error,
                            size: 20,
                          ),
                          label: Text(
                            localizations.signOut,
                            style: TextStyle(
                              color:
                                  colorScheme.error,
                              fontSize: 15,
                              fontWeight:
                                  FontWeight.w700,
                            ),
                          ),
                          style:
                              ElevatedButton.styleFrom(
                            backgroundColor:
                                colorScheme.error
                                    .withValues(
                              alpha: 0.12,
                            ),
                            foregroundColor:
                                colorScheme.error,
                            elevation: 0,
                            shape:
                                RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(
                                16,
                              ),
                              side: BorderSide(
                                color:
                                    colorScheme.error
                                        .withValues(
                                  alpha: 0.35,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(
                        height: 12,
                      ),
                    ],
                  ),
                ),
              );
            },
=======
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 8,
          ),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 8),

                sectionTitleWidget(
                  context,
                  'PROFILE',
                ),

                SettingsGroup(
                  children: [
                    SettingTile(
                      icon: Icons.person_outline,
                      iconColor: colorScheme.primary,
                      title: 'Profile',
                      subtitle: 'Name, photo, bio',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ProfileScreen(),
                          ),
                        );
                      },
                    ),
                    divider(context),
                    SettingTile(
                      icon: Icons.lock_outline,
                      iconColor: colorScheme.secondary,
                      title: 'Privacy & Security',
                      subtitle: 'Password, 2FA, biometrics',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const PrivacySecurityScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),

                sectionTitleWidget(
                  context,
                  'PREFERENCES',
                ),

                SettingsGroup(
                  children: [
                    Consumer<ThemeProvider>(
                      builder: (
                        context,
                        themeProvider,
                        child,
                      ) {
                        return SwitchSettingTile(
                          icon: Icons.dark_mode_outlined,
                          iconColor: colorScheme.primary,
                          title: 'Dark Mode',
                          subtitle: themeProvider.isDarkMode
                              ? 'On — dark interface'
                              : 'Off — light interface',
                          value: themeProvider.isDarkMode,
                          onChanged: themeProvider.toggleTheme,
                        );
                      },
                    ),
                    divider(context),
                    SettingTile(
                      icon: Icons.notifications_none,
                      iconColor: AppColors.yellow,
                      title: 'Notifications',
                      subtitle: 'Push, email, reminders',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const NotificationsScreen(),
                          ),
                        );
                      },
                    ),
                    divider(context),
                    SettingTile(
                      icon: Icons.color_lens_outlined,
                      iconColor: AppColors.orange,
                      title: 'Theme Color',
                      subtitle: 'Customize app color scheme',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const ThemeColorScreen(),
                          ),
                        );
                      },
                    ),
                    divider(context),
                    SettingTile(
                      icon: Icons.language,
                      iconColor: colorScheme.secondary,
                      title: 'Language',
                      subtitle: 'English (US)',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const LanguageScreen(),
                          ),
                        );
                      },
                    ),
                  ],
                ),

                sectionTitleWidget(
                  context,
                  'FOCUS MODES',
                ),

                SettingsGroup(
                  children: [
                    SettingTile(
                      icon: Icons.phone_iphone,
                      iconColor: colorScheme.primary,
                      title: 'Focus Mode',
                      subtitle: 'Blocked apps, break intervals',
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                const FocusDndScreen(),
                          ),
                        );
                      },
                    ),
                    divider(context),
                    SwitchSettingTile(
                      icon: Icons.shield_outlined,
                      iconColor: colorScheme.error,
                      title: 'Do Not Disturb',
                      subtitle: doNotDisturb
                          ? '10 PM – 7 AM · On'
                          : 'Off',
                      value: doNotDisturb,
                      onChanged: (value) {
                        setState(() {
                          doNotDisturb = value;
                        });
                      },
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                SizedBox(
                  width: double.infinity,
                  height: 52,
                  child: ElevatedButton.icon(
                    onPressed: signOutDialog,
                    icon: Icon(
                      Icons.logout_rounded,
                      color: colorScheme.error,
                      size: 20,
                    ),
                    label: Text(
                      'Sign Out',
                      style: TextStyle(
                        color: colorScheme.error,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          colorScheme.error.withValues(
                        alpha: 0.12,
                      ),
                      foregroundColor: colorScheme.error,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(
                          color: colorScheme.error.withValues(
                            alpha: 0.35,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 12),
              ],
            ),
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
          ),
        ),
      ),
    );
  }

  Widget sectionTitleWidget(
    BuildContext context,
    String title,
  ) {
<<<<<<< HEAD
    final ColorScheme colorScheme =
        Theme.of(context).colorScheme;

    return Padding(
      padding:
          const EdgeInsets.only(
=======
    final colorScheme = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
        top: 22,
        bottom: 8,
      ),
      child: Text(
<<<<<<< HEAD
        title.toUpperCase(),
        style: TextStyle(
          color:
              colorScheme.onSurfaceVariant,
          fontSize: 11,
          fontWeight:
              FontWeight.bold,
=======
        title,
        style: TextStyle(
          color: colorScheme.onSurfaceVariant,
          fontSize: 11,
          fontWeight: FontWeight.bold,
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
          letterSpacing: 0.4,
        ),
      ),
    );
  }

<<<<<<< HEAD
  Widget divider(
    BuildContext context,
  ) {
    final ThemeData theme =
        Theme.of(context);

    return Padding(
      padding:
          const EdgeInsets.only(
=======
  Widget divider(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.only(
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
        left: 66,
        right: 16,
      ),
      child: Divider(
        height: 1,
<<<<<<< HEAD
        color:
            theme.dividerColor.withValues(
          alpha: 0.4,
        ),
=======
        color: theme.dividerColor.withValues(alpha: 0.4),
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
      ),
    );
  }
}

class DemoPage extends StatelessWidget {
  final String title;

  const DemoPage({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
<<<<<<< HEAD
    final ThemeData theme =
        Theme.of(context);

    final ColorScheme colorScheme =
        theme.colorScheme;

    final AppLocalizations localizations =
        AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor:
          theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor:
            theme.scaffoldBackgroundColor,
        foregroundColor:
            colorScheme.onSurface,
=======
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: theme.scaffoldBackgroundColor,
        foregroundColor: colorScheme.onSurface,
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
        elevation: 0,
        title: Text(title),
      ),
      body: Center(
        child: Text(
<<<<<<< HEAD
          localizations.pageTitle(title),
          style: TextStyle(
            color:
                colorScheme.onSurface,
            fontSize: 22,
            fontWeight:
                FontWeight.w600,
=======
          '$title Page',
          style: TextStyle(
            color: colorScheme.onSurface,
            fontSize: 22,
            fontWeight: FontWeight.w600,
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
          ),
        ),
      ),
    );
  }
<<<<<<< HEAD
}
=======
}
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
