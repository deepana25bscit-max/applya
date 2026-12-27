import 'package:applya/screens/notifications_screen.dart';
import 'package:applya/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Notifications screen shows all 4 event types and dates', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: const NotificationsScreen(),
      ),
    );

    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('3 unread notifications'), findsOneWidget);
    expect(find.text('Missing documents'), findsOneWidget);
    expect(find.text('Application status updated'), findsOneWidget);
    expect(find.text('Application approved'), findsOneWidget);
    expect(find.text('Application submitted'), findsOneWidget);
    expect(find.text('27 Dec 2026'), findsOneWidget);
  });

  testWidgets('Mark as read and Mark all read update unread state', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: const NotificationsScreen(),
      ),
    );

    expect(find.text('Mark as read'), findsNWidgets(3));

    await tester.tap(find.text('Mark as read').first);
    await tester.pump();

    expect(find.text('2 unread notifications'), findsOneWidget);
    expect(find.text('Mark as read'), findsNWidgets(2));

    await tester.tap(find.text('Mark all read'));
    await tester.pump();

    expect(find.text('All caught up'), findsOneWidget);
    expect(find.text('Mark as read'), findsNothing);
    expect(find.text('Read'), findsNWidgets(4));
  });

  testWidgets('Notifications screen renders without overflow on wide screens', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: const NotificationsScreen(),
      ),
    );

    expect(find.text('Notifications'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
