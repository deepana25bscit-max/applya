import 'package:applya/app.dart';
import 'package:applya/screens/register_screen.dart';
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

  testWidgets('Create account link navigates to registration screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const ApplyaApp());

    final createAccountBtn = find.text('Create account');
    await tester.ensureVisible(createAccountBtn);
    await tester.tap(createAccountBtn);
    await tester.pumpAndSettle();

    expect(find.byType(RegisterScreen), findsOneWidget);
    expect(find.text('Create your account'), findsOneWidget);
    expect(find.text('Full name'), findsOneWidget);
    expect(find.text('Email address'), findsOneWidget);
    expect(find.text('Mobile number'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Confirm password'), findsOneWidget);
    expect(find.text('Terms and Conditions'), findsOneWidget);
    expect(
      find.widgetWithText(FilledButton, 'Create Account'),
      findsOneWidget,
    );
    expect(find.text('Already have an account?'), findsOneWidget);

    final loginLink = find.text('Login');
    await tester.ensureVisible(loginLink);
    await tester.tap(loginLink);
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
  });

  testWidgets('Registration validates fields, toggles passwords, and checks terms', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(home: const RegisterScreen()),
    );

    final editableFields = find.byType(EditableText);
    expect(tester.widget<EditableText>(editableFields.at(3)).obscureText, true);
    expect(tester.widget<EditableText>(editableFields.at(4)).obscureText, true);

    await tester.ensureVisible(find.byTooltip('Show password'));
    await tester.tap(find.byTooltip('Show password'));
    await tester.pump();
    expect(
      tester.widget<EditableText>(editableFields.at(3)).obscureText,
      false,
    );

    await tester.ensureVisible(find.byTooltip('Show confirm password'));
    await tester.tap(find.byTooltip('Show confirm password'));
    await tester.pump();
    expect(
      tester.widget<EditableText>(editableFields.at(4)).obscureText,
      false,
    );

    final submitBtn = find.widgetWithText(FilledButton, 'Create Account');
    await tester.ensureVisible(submitBtn);
    await tester.tap(submitBtn);
    await tester.pump();

    expect(find.text('Please enter your full name'), findsOneWidget);
    expect(find.text('Please enter your email address'), findsOneWidget);
    expect(find.text('Please enter your mobile number'), findsOneWidget);
    expect(find.text('Please create a password'), findsOneWidget);
    expect(find.text('Please confirm your password'), findsOneWidget);
    expect(find.text('Please accept the Terms and Conditions'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(0), 'Ananya Sharma');
    await tester.enterText(
      find.byType(TextFormField).at(1),
      'ananya@example.com',
    );
    await tester.enterText(find.byType(TextFormField).at(2), '9876543210');
    await tester.enterText(find.byType(TextFormField).at(3), 'secret123');
    await tester.enterText(find.byType(TextFormField).at(4), 'different123');

    await tester.ensureVisible(submitBtn);
    await tester.tap(submitBtn);
    await tester.pump();
    expect(find.text('Passwords do not match'), findsOneWidget);

    await tester.enterText(find.byType(TextFormField).at(4), 'secret123');
    final termsCheckbox = find.byType(Checkbox);
    await tester.ensureVisible(termsCheckbox);
    await tester.tap(termsCheckbox);
    await tester.pump();

    await tester.ensureVisible(submitBtn);
    await tester.tap(submitBtn);
    await tester.pump();

    expect(
      find.textContaining('Backend authentication is not connected yet.'),
      findsOneWidget,
    );
  });

  testWidgets('Registration screen renders without overflow on wide screens', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      const MaterialApp(home: RegisterScreen()),
    );

    expect(find.text('Create your account'), findsOneWidget);
    expect(
      find.text('Start organizing your citizen applications in minutes.'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });
}
