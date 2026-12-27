import 'package:applya/screens/app_shell.dart';
import 'package:applya/screens/applications_screen.dart';
import 'package:applya/screens/login_screen.dart';
import 'package:applya/screens/profile_screen.dart';
import 'package:applya/screens/settings_screen.dart';
import 'package:applya/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });
  testWidgets('Profile screen displays initials, contact info, and actions', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: const AppShell(
          userName: 'Ananya Sharma',
          userEmail: 'ananya@example.com',
          initialIndex: 3,
        ),
      ),
    );

    expect(find.text('AS'), findsOneWidget);
    expect(find.text('Ananya Sharma'), findsOneWidget);
    expect(find.text('ananya@example.com'), findsOneWidget);
    expect(find.text('+91 98765 43210'), findsOneWidget);
    expect(find.widgetWithText(OutlinedButton, 'Edit Profile'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(ProfileScreen),
        matching: find.text('My Applications'),
      ),
      findsOneWidget,
    );
    expect(find.text('Settings'), findsOneWidget);
    expect(find.widgetWithText(OutlinedButton, 'Logout'), findsOneWidget);
  });

  testWidgets('Edit Profile updates sample name and Settings opens', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: const AppShell(
          userName: 'Ananya Sharma',
          userEmail: 'ananya@example.com',
          initialIndex: 3,
        ),
      ),
    );

    await tester.tap(find.widgetWithText(OutlinedButton, 'Edit Profile'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'Rohan Verma');
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await tester.pumpAndSettle();

    expect(find.text('RV'), findsOneWidget);
    expect(find.text('Rohan Verma'), findsOneWidget);

    final settingsTile = find.text('Settings');
    await tester.ensureVisible(settingsTile);
    await tester.tap(settingsTile);
    await tester.pumpAndSettle();
    expect(find.byType(SettingsScreen), findsOneWidget);
    expect(find.text('Settings & Help'), findsOneWidget);
    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.byType(ProfileScreen), findsOneWidget);
  });

  testWidgets('My Applications shortcut and Logout navigate properly', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: const AppShell(
          userName: 'Ananya Sharma',
          userEmail: 'ananya@example.com',
          initialIndex: 3,
        ),
      ),
    );

    final myAppsShortcut = find.descendant(
      of: find.byType(ProfileScreen),
      matching: find.text('My Applications'),
    );
    await tester.ensureVisible(myAppsShortcut);
    await tester.tap(myAppsShortcut);
    await tester.pumpAndSettle();
    expect(find.byType(ApplicationsScreen), findsOneWidget);
    expect(find.text('Tracked Applications'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();

    final logoutButton = find.widgetWithText(OutlinedButton, 'Logout');
    await tester.ensureVisible(logoutButton);
    await tester.tap(logoutButton);
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);
  });

  testWidgets('Profile screen renders without overflow on wide screens', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: const AppShell(
          userName: 'Ananya Sharma',
          userEmail: 'ananya@example.com',
          initialIndex: 3,
        ),
      ),
    );

    expect(find.text('Ananya Sharma'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
