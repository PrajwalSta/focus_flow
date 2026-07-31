import 'package:flutter/material.dart';
<<<<<<< HEAD
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';

import 'package:flutter_app_focus_glow/l10n/app_localizations.dart';
import 'package:flutter_app_focus_glow/main.dart';
import 'package:flutter_app_focus_glow/providers/language_provider.dart';
import 'package:flutter_app_focus_glow/providers/theme_provider.dart';
import 'package:flutter_app_focus_glow/screens/home/home_screen.dart';
import 'package:flutter_app_focus_glow/screens/notifications/notifications_screen.dart';
import 'package:flutter_app_focus_glow/screens/settings/settings_screen.dart';

void main() {
  testWidgets(
    'App shows splash screen',
    (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MyApp(),
      );

      await tester.pump();

      expect(
        find.text('FocusFlow'),
        findsOneWidget,
      );

      expect(
        find.text('Smart Life Scheduler'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'Tapping Add on home opens the schedule sheet',
    (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: HomeScreen(),
        ),
      );

      await tester.pumpAndSettle();

      final Finder addButton =
          find.text('Add');

      expect(
        addButton,
        findsWidgets,
      );

      await tester.tap(
        addButton.first,
      );

      await tester.pumpAndSettle();

      expect(
        find.text('Add Schedule'),
        findsOneWidget,
      );
    },
  );

  testWidgets(
    'Tapping Notifications opens the notifications screen',
    (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ChangeNotifierProvider<
                LanguageProvider>(
              create: (_) =>
                  LanguageProvider(),
            ),
            ChangeNotifierProvider<
                ThemeProvider>(
              create: (_) =>
                  ThemeProvider(),
            ),
          ],
          child: MaterialApp(
            locale:
                const Locale('en'),
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations
                  .delegate,
              GlobalWidgetsLocalizations
                  .delegate,
              GlobalCupertinoLocalizations
                  .delegate,
            ],
            supportedLocales:
                AppLocalizations
                    .supportedLocales,
            home: SettingsScreen(
              onSleepSettingsUpdated:
                  () {},
            ),
          ),
        ),
      );

      await tester.pump();

      // Allow asynchronous settings loading to start.
      await tester.pump(
        const Duration(
          milliseconds: 500,
        ),
      );

      final Finder notificationsTile =
          find.byKey(
        const Key(
          'notifications_setting_tile',
        ),
      );

      expect(
        notificationsTile,
        findsOneWidget,
      );

      await tester.ensureVisible(
        notificationsTile,
      );

      await tester.tap(
        notificationsTile,
      );

      await tester.pumpAndSettle();

      expect(
        find.byType(
          NotificationsScreen,
        ),
        findsOneWidget,
      );
    },
  );
}
=======
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_app_project/main.dart';
import 'package:flutter_app_project/screens/home/home_screen.dart';
import 'package:flutter_app_project/screens/settings/settings_screen.dart';

void main() {
  testWidgets('App shows splash screen then home screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(MyApp());

    expect(find.text('FocusFlow'), findsOneWidget);
    expect(find.text('Smart Life Scheduler'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(find.text('Good Evening,'), findsOneWidget);
  });

  testWidgets('Tapping Add on home opens the schedule sheet', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: HomeScreen()),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    expect(find.text('Add Schedule'), findsOneWidget);
  });

  testWidgets('Tapping Notifications opens the notifications screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: SettingsScreen()),
    );

    await tester.tap(find.widgetWithText(ListTile, 'Notifications'));
    await tester.pumpAndSettle();

    expect(find.text('CHANNELS'), findsOneWidget);
  });
}
>>>>>>> 6ca8d9bdc038ff7183e228f83d8c82416f5a2a52
