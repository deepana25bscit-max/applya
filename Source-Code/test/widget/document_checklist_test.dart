import 'package:applya/data/service_catalog.dart';
import 'package:applya/screens/document_checklist_screen.dart';
import 'package:applya/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('Checklist displays required documents and saves progress locally',
      (WidgetTester tester) async {
    final passport = ServiceCatalog.services.first;

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: DocumentChecklistScreen(initialService: passport),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Documents Checklist'), findsOneWidget);
    expect(find.text('0 of 4 documents ready'), findsOneWidget);
    expect(find.text('0%'), findsOneWidget);
    expect(find.text('Proof of Identity'), findsOneWidget);

    await tester.tap(find.text('Proof of Identity'));
    await tester.pumpAndSettle();

    expect(find.text('1 of 4 documents ready'), findsOneWidget);
    expect(find.text('25%'), findsOneWidget);

    // Filter to pending documents only.
    await tester.tap(find.widgetWithText(ChoiceChip, 'Pending (3)'));
    await tester.pumpAndSettle();

    expect(find.text('Proof of Identity'), findsNothing);
    expect(find.text('Proof of Address'), findsOneWidget);

    // Rebuild a fresh screen and confirm progress persisted locally.
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: DocumentChecklistScreen(
          key: const ValueKey('reloaded'),
          initialService: passport,
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('1 of 4 documents ready'), findsOneWidget);
    expect(find.text('25%'), findsOneWidget);
  });

  testWidgets('Checklist switches services and resets progress cleanly',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: const DocumentChecklistScreen(),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Proof of Identity'));
    await tester.pumpAndSettle();
    expect(find.text('1 of 4 documents ready'), findsOneWidget);

    await tester.tap(find.text('Reset'));
    await tester.pumpAndSettle();
    expect(find.text('0 of 4 documents ready'), findsOneWidget);

    final dropdown = find.byType(DropdownButtonFormField<CatalogServiceItem>);
    await tester.ensureVisible(dropdown);
    await tester.tap(dropdown);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Birth Certificate').last);
    await tester.pumpAndSettle();

    expect(find.text('0 of 3 documents ready'), findsOneWidget);
    expect(find.text('Hospital Discharge Summary'), findsOneWidget);
  });

  testWidgets('Checklist renders without overflow on wide screens',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: const DocumentChecklistScreen(),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Checklist Progress'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
