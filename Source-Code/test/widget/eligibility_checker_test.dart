import 'package:applya/screens/eligibility_checker_screen.dart';
import 'package:applya/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Eligibility Checker validates required inputs', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: const EligibilityCheckerScreen(),
      ),
    );

    expect(find.text('Eligibility Checker'), findsOneWidget);
    expect(find.text('Age'), findsOneWidget);
    expect(find.text('Education'), findsOneWidget);
    expect(find.text('Annual family income (₹)'), findsOneWidget);
    expect(find.text('State'), findsOneWidget);

    final submitButton = find.widgetWithText(FilledButton, 'Check Eligibility');
    await tester.ensureVisible(submitButton);
    await tester.tap(submitButton);
    await tester.pump();

    expect(find.text('Please enter your age'), findsOneWidget);
    expect(find.text('Please select your education level'), findsOneWidget);
    expect(find.text('Please enter annual family income'), findsOneWidget);
    expect(find.text('Please select your state'), findsOneWidget);
  });

  testWidgets('Eligibility Checker displays sample results after valid submission', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: const EligibilityCheckerScreen(),
      ),
    );

    await tester.enterText(find.byType(TextFormField).at(0), '21');
    await tester.enterText(find.byType(TextFormField).at(1), '200000');

    final educationDropdown = find.byType(DropdownButtonFormField<String>).at(0);
    await tester.ensureVisible(educationDropdown);
    await tester.tap(educationDropdown);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Undergraduate').last);
    await tester.pumpAndSettle();

    final stateDropdown = find.byType(DropdownButtonFormField<String>).at(1);
    await tester.ensureVisible(stateDropdown);
    await tester.tap(stateDropdown);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tamil Nadu').last);
    await tester.pumpAndSettle();

    final submitButton = find.widgetWithText(FilledButton, 'Check Eligibility');
    await tester.ensureVisible(submitButton);
    await tester.tap(submitButton);
    await tester.pumpAndSettle();

    expect(find.text('Sample Eligibility Result'), findsOneWidget);
    expect(find.text('4 of 5 sample services may match'), findsOneWidget);
    expect(find.text('Student Scholarship'), findsOneWidget);
    expect(find.text('Likely Match'), findsNWidgets(4));
    expect(find.text('Not Matched'), findsOneWidget);

    final resetButton = find.text('Reset form');
    await tester.ensureVisible(resetButton);
    await tester.tap(resetButton);
    await tester.pump();

    expect(find.text('Sample Eligibility Result'), findsNothing);
  });

  testWidgets('Eligibility Checker renders without overflow on wide screens', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: const EligibilityCheckerScreen(),
      ),
    );

    expect(find.text('Check your sample eligibility'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
