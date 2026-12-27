import 'package:applya/screens/settings_screen.dart';
import 'package:applya/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Settings and Help screen displays all required options', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: const SettingsScreen(),
      ),
    );

    expect(find.text('Settings & Help'), findsOneWidget);
    expect(find.text('Dark mode'), findsOneWidget);
    expect(find.text('Notification settings'), findsOneWidget);
    expect(find.text('Privacy Policy'), findsOneWidget);
    expect(find.text('Terms and Conditions'), findsOneWidget);
    expect(find.text('Help and Support'), findsOneWidget);
    expect(find.text('About APPLYA'), findsOneWidget);
    expect(find.text('App version'), findsOneWidget);
    expect(find.text('1.0.0'), findsOneWidget);
  });

  testWidgets('Settings options toggle dark mode and open dialogs/sheets', (
    WidgetTester tester,
  ) async {
    bool darkModeValue = false;

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: SettingsScreen(
          isDarkMode: darkModeValue,
          onDarkModeChanged: (value) {
            darkModeValue = value;
          },
        ),
      ),
    );

    await tester.tap(find.byType(Switch));
    await tester.pump();
    expect(darkModeValue, true);

    await tester.tap(find.text('Notification settings'));
    await tester.pumpAndSettle();
    expect(find.text('Notification Settings'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Done'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Privacy Policy'));
    await tester.tap(find.text('Privacy Policy'));
    await tester.pumpAndSettle();
    expect(find.textContaining('offline-first'), findsOneWidget);
    await tester.tap(find.widgetWithText(TextButton, 'Close'));
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Help and Support'));
    await tester.tap(find.text('Help and Support'));
    await tester.pumpAndSettle();
    expect(find.textContaining('support@applya.example'), findsOneWidget);
    await tester.tap(find.widgetWithText(TextButton, 'Close'));
    await tester.pumpAndSettle();
  });

  testWidgets('Settings and Help renders without overflow on wide screens', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: const SettingsScreen(),
      ),
    );

    expect(find.text('Settings & Help'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
