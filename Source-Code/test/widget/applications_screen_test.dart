import 'package:applya/screens/application_detail_screen.dart';
import 'package:applya/screens/applications_screen.dart';
import 'package:applya/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('My Applications opens Application Details and navigates back', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: const Scaffold(body: ApplicationsScreen()),
      ),
    );

    expect(find.widgetWithText(ChoiceChip, 'All'), findsOneWidget);
    expect(find.widgetWithText(ChoiceChip, 'Pending'), findsOneWidget);
    expect(find.widgetWithText(ChoiceChip, 'Approved'), findsOneWidget);
    expect(find.widgetWithText(ChoiceChip, 'Rejected'), findsOneWidget);

    expect(find.text('Passport Renewal'), findsOneWidget);
    expect(find.text('APP-2026-0418'), findsOneWidget);
    expect(find.text('12 Dec 2026'), findsOneWidget);
    expect(find.widgetWithText(OutlinedButton, 'View Details'), findsNWidgets(5));

    await tester.tap(find.widgetWithText(OutlinedButton, 'View Details').first);
    await tester.pumpAndSettle();

    expect(find.byType(ApplicationDetailScreen), findsOneWidget);
    expect(find.text('Application Details'), findsOneWidget);
    expect(find.text('Passport Renewal'), findsOneWidget);
    expect(find.text('APP-2026-0418'), findsOneWidget);
    expect(find.text('Submitted Documents (4)'), findsOneWidget);
    expect(find.text('Proof of Identity'), findsOneWidget);
    expect(find.text('Application Progress Timeline'), findsOneWidget);
    expect(find.text('Under Officer Review'), findsOneWidget);

    await tester.ensureVisible(
      find.widgetWithText(OutlinedButton, 'Back to My Applications'),
    );
    await tester.tap(
      find.widgetWithText(OutlinedButton, 'Back to My Applications'),
    );
    await tester.pumpAndSettle();

    expect(find.byType(ApplicationsScreen), findsOneWidget);
    expect(find.byType(ApplicationDetailScreen), findsNothing);
  });

  testWidgets('My Applications filters by Pending, Approved, and Rejected', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: const Scaffold(body: ApplicationsScreen()),
      ),
    );

    await tester.tap(find.widgetWithText(ChoiceChip, 'Pending'));
    await tester.pump();
    expect(find.text('Passport Renewal'), findsOneWidget);
    expect(find.text('Income Certificate'), findsOneWidget);
    expect(find.text('PAN Card Correction'), findsNothing);
    expect(find.text('Community Certificate'), findsNothing);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Approved'));
    await tester.pump();
    expect(find.text('PAN Card Correction'), findsOneWidget);
    expect(find.text('Passport Renewal'), findsNothing);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Rejected'));
    await tester.pump();
    expect(find.text('Community Certificate'), findsOneWidget);
    expect(find.text('PAN Card Correction'), findsNothing);
  });

  testWidgets('My Applications renders without overflow on wide screens', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: const Scaffold(body: ApplicationsScreen()),
      ),
    );

    expect(find.text('Tracked Applications'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
