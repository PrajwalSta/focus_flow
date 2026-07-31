<<<<<<< HEAD
import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'l10n/app_localizations.dart';
import 'providers/language_provider.dart';
import 'providers/theme_provider.dart';
import 'screens/auth/login_screen.dart';
import 'screens/splash/splash_screen.dart';
import 'screens/theme/app_theme.dart';
import 'services/notifications/local_notification_service.dart';

final GlobalKey<NavigatorState> navigatorKey =
    GlobalKey<NavigatorState>();

StreamSubscription<AuthState>? authSubscription;

bool _isHandlingSignOut = false;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url:
        'https://kuqiieuuuurvxtnlpqac.supabase.co',
    publishableKey:
        'sb_publishable_2dn-psJkX9OjFVoPc5rQ9w_h-0KgVR-',
  );

  try {
    await LocalNotificationService.instance
        .initialize();

    debugPrint(
      'Local notification service initialized.',
    );
  } catch (error, stackTrace) {
    debugPrint(
      'Local notification initialization failed: '
      '$error',
    );

    debugPrintStack(
      stackTrace: stackTrace,
    );
  }

  final LanguageProvider languageProvider =
      LanguageProvider();

  final ThemeProvider themeProvider =
      ThemeProvider();

  try {
    await languageProvider.loadSavedLanguage();
  } catch (error, stackTrace) {
    debugPrint(
      'Could not load saved language: $error',
    );

    debugPrintStack(
      stackTrace: stackTrace,
    );
  }

  final Session? initialSession =
      Supabase.instance.client.auth.currentSession;

  if (initialSession != null) {
    try {
      await themeProvider.loadTheme();
    } catch (error, stackTrace) {
      debugPrint(
        'Could not load saved theme: $error',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );
    }
  }

  runApp(
    MultiProvider(
      providers: <ChangeNotifierProvider<dynamic>>[
        ChangeNotifierProvider<ThemeProvider>.value(
          value: themeProvider,
        ),
        ChangeNotifierProvider<LanguageProvider>.value(
          value: languageProvider,
        ),
      ],
      child: const MyApp(),
    ),
  );

  /*
   * Start listening after runApp so MaterialApp
   * and Navigator can be created first.
   */
  WidgetsBinding.instance.addPostFrameCallback(
    (_) {
      _listenToAuthenticationChanges(
        languageProvider: languageProvider,
        themeProvider: themeProvider,
      );
    },
  );
}

void _listenToAuthenticationChanges({
  required LanguageProvider languageProvider,
  required ThemeProvider themeProvider,
}) {
  authSubscription?.cancel();

  authSubscription =
      Supabase.instance.client.auth.onAuthStateChange.listen(
    (AuthState state) async {
      final AuthChangeEvent event =
          state.event;

      final Session? session =
          state.session;

      debugPrint(
        'Supabase authentication event: $event',
      );

      debugPrint(
        'Authentication session user: '
        '${session?.user.id}',
      );

      /*
       * Password recovery creates a temporary
       * authenticated session.
       *
       * The password-reset screens handle
       * navigation for this event.
       */
      if (event ==
          AuthChangeEvent.passwordRecovery) {
        debugPrint(
          'Password recovery session detected.',
        );

        return;
      }

      /*
       * Only handle an actual Supabase signed-out
       * event once.
       */
      if (event == AuthChangeEvent.signedOut) {
        if (_isHandlingSignOut) {
          debugPrint(
            'Sign-out handling already in progress.',
          );

          return;
        }

        _isHandlingSignOut = true;

        try {
          await _handleSignedOut(
            languageProvider: languageProvider,
            themeProvider: themeProvider,
          );
        } finally {
          _isHandlingSignOut = false;
        }

        return;
      }

      /*
       * Supabase refreshes access tokens
       * automatically.
       *
       * Do not reload language and theme every
       * time the token changes.
       */
      if (event ==
          AuthChangeEvent.tokenRefreshed) {
        debugPrint(
          'Supabase session refreshed automatically.',
        );

        return;
      }

      /*
       * Reload user settings only when the user
       * genuinely signs in, the application restores
       * an initial session, or the user is updated.
       */
      final bool shouldReloadUserSettings =
          event == AuthChangeEvent.signedIn ||
              event ==
                  AuthChangeEvent.initialSession ||
              event ==
                  AuthChangeEvent.userUpdated;

      if (!shouldReloadUserSettings) {
        return;
      }

      final User? currentUser =
          session?.user ??
              Supabase.instance.client.auth.currentUser;

      if (currentUser == null) {
        if (event ==
            AuthChangeEvent.initialSession) {
          debugPrint(
            'No saved Supabase session was restored.',
          );
        } else {
          debugPrint(
            'Authentication event has no active user.',
          );
        }

        return;
      }

      debugPrint(
        'Authenticated user available: '
        '${currentUser.id}',
      );

      await _reloadAuthenticatedUserSettings(
        languageProvider: languageProvider,
        themeProvider: themeProvider,
      );
    },
    onError: (
      Object error,
      StackTrace stackTrace,
    ) {
      debugPrint(
        'Supabase authentication listener error: '
        '$error',
      );

      debugPrintStack(
        stackTrace: stackTrace,
      );
    },
    onDone: () {
      debugPrint(
        'Supabase authentication listener closed.',
      );
    },
  );
}

Future<void> _reloadAuthenticatedUserSettings({
  required LanguageProvider languageProvider,
  required ThemeProvider themeProvider,
}) async {
  final User? currentUser =
      Supabase.instance.client.auth.currentUser;

  if (currentUser == null) {
    debugPrint(
      'Cannot load user settings: '
      'no authenticated user.',
    );

    return;
  }

  try {
    await languageProvider.loadSavedLanguage();
  } catch (error, stackTrace) {
    debugPrint(
      'Could not reload language after '
      'authentication: $error',
    );

    debugPrintStack(
      stackTrace: stackTrace,
    );
  }

  /*
   * Check again because an asynchronous operation
   * happened before loading the theme.
   */
  if (Supabase.instance.client.auth.currentUser ==
      null) {
    debugPrint(
      'Theme loading skipped because the '
      'user session is no longer available.',
    );

    return;
  }

  try {
    await themeProvider.loadTheme();
  } catch (error, stackTrace) {
    debugPrint(
      'Could not reload theme after '
      'authentication: $error',
    );

    debugPrintStack(
      stackTrace: stackTrace,
    );
  }
}

Future<void> _handleSignedOut({
  required LanguageProvider languageProvider,
  required ThemeProvider themeProvider,
}) async {
  debugPrint(
    'Handling Supabase sign-out.',
  );

  /*
   * At this point, Supabase has already emitted
   * signedOut. Do not call auth.signOut() again.
   */
  languageProvider.resetLanguage();

  try {
    await themeProvider.resetTheme(
      saveToDatabase: false,
    );

    debugPrint(
      'Theme reset locally without database save.',
    );
  } catch (error, stackTrace) {
    debugPrint(
      'Could not reset theme after logout: '
      '$error',
    );

    debugPrintStack(
      stackTrace: stackTrace,
    );
  }

  try {
    await LocalNotificationService.instance
        .cancelAllNotifications(
      clearInbox: false,
    );

    debugPrint(
      'Local notifications cancelled.',
    );
  } catch (error, stackTrace) {
    debugPrint(
      'Could not cancel local notifications '
      'after logout: $error',
    );

    debugPrintStack(
      stackTrace: stackTrace,
    );
  }

  /*
   * Ensure navigation occurs after the current
   * Flutter frame finishes.
   */
  WidgetsBinding.instance.addPostFrameCallback(
    (_) {
      final NavigatorState? navigator =
          navigatorKey.currentState;

      if (navigator == null) {
        debugPrint(
          'Login navigation skipped: '
          'navigator unavailable.',
        );

        return;
      }

      navigator.pushAndRemoveUntil(
        MaterialPageRoute<void>(
          builder: (_) =>
              const LoginScreen(),
        ),
        (
          Route<dynamic> route,
        ) =>
            false,
      );
    },
  );
}

class MyApp extends StatelessWidget {
  const MyApp({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
=======
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'screens/splash/splash_screen.dart';
import 'screens/theme/app_theme.dart';
import 'screens/theme/theme_provider.dart';


void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
    return const FocusGlowApp();
  }
}

<<<<<<< HEAD
class FocusGlowApp
    extends StatelessWidget {
  const FocusGlowApp({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    final ThemeProvider themeProvider =
        context.watch<ThemeProvider>();

    final LanguageProvider languageProvider =
        context.watch<LanguageProvider>();

    return MaterialApp(
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      title: 'Focus Glow',
      theme: AppTheme.lightTheme(
        primaryColor:
            themeProvider.primaryColor,
        secondaryColor:
            themeProvider.secondaryColor,
      ),
      darkTheme: AppTheme.darkTheme(
        primaryColor:
            themeProvider.primaryColor,
        secondaryColor:
            themeProvider.secondaryColor,
      ),
      themeMode:
          themeProvider.themeMode,
      locale:
          languageProvider.locale,
      localizationsDelegates:
          AppLocalizations
              .localizationsDelegates,
      supportedLocales:
          AppLocalizations.supportedLocales,
      localeResolutionCallback: (
        Locale? locale,
        Iterable<Locale> supportedLocales,
      ) {
        if (locale == null) {
          return const Locale('en');
        }

        for (final Locale supportedLocale
            in supportedLocales) {
          if (supportedLocale.languageCode ==
              locale.languageCode) {
            return supportedLocale;
          }
        }

        return const Locale('en');
      },
      home: const SplashScreen(),
    );
  }
}
=======
class FocusGlowApp extends StatelessWidget {
  const FocusGlowApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeProvider = context.watch<ThemeProvider>();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Focus Glow',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: themeProvider.themeMode,
      home: const SplashScreen(),
    );
  }
}
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
