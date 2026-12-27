import 'package:applya/app.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Login screen renders all required elements', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ApplyaApp());

    expect(find.text('APPLYA'), findsOneWidget);
    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.text('Email'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Remember me'), findsOneWidget);
    expect(find.text('Forgot password?'), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Login'), findsOneWidget);
    expect(find.text('Create account'), findsOneWidget);
  });

  testWidgets('Password visibility and remember me toggle properly', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ApplyaApp());

    final editableFields = find.byType(EditableText);
    expect(tester.widget<EditableText>(editableFields.at(1)).obscureText, true);

    await tester.tap(find.byTooltip('Show password'));
    await tester.pump();
    expect(
      tester.widget<EditableText>(editableFields.at(1)).obscureText,
      false,
    );

    final checkboxFinder = find.byType(Checkbox);
    expect(tester.widget<Checkbox>(checkboxFinder).value, false);
    await tester.tap(checkboxFinder);
    await tester.pump();
    expect(tester.widget<Checkbox>(checkboxFinder).value, true);
  });

  testWidgets('Login validates inputs and shows demo notice when valid', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ApplyaApp());

    await tester.ensureVisible(find.widgetWithText(FilledButton, 'Login'));
    await tester.tap(find.widgetWithText(FilledButton, 'Login'));
    await tester.pump();

    expect(find.text('Please enter your email address'), findsOneWidget);
    expect(find.text('Please enter your password'), findsOneWidget);

    await tester.enterText(
      find.byType(TextFormField).at(0),
      'citizen@example.com',
    );
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'secret123',
    );

    await tester.tap(find.widgetWithText(FilledButton, 'Login'));
    await tester.pump();

    expect(
      find.textContaining('Backend authentication is not connected yet.'),
      findsOneWidget,
    );
  });

  testWidgets('Login screen renders without overflow on wide screens', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const ApplyaApp());

    expect(find.text('Welcome back'), findsOneWidget);
    expect(
      find.text('Stay organized with every government application.'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });
}
