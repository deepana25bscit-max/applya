import 'package:applya/app.dart';
import 'package:applya/screens/app_shell.dart';
import 'package:applya/screens/applications_screen.dart';
import 'package:applya/screens/document_checklist_screen.dart';
import 'package:applya/screens/eligibility_checker_screen.dart';
import 'package:applya/screens/notifications_screen.dart';
import 'package:applya/screens/profile_screen.dart';
import 'package:applya/screens/register_screen.dart';
import 'package:applya/screens/services_screen.dart';
import 'package:applya/theme/app_theme.dart';
import 'package:applya/widgets/applya_bottom_nav_bar.dart';
import 'package:applya/widgets/service_category_card.dart';
import 'package:applya/widgets/service_quick_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });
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
    await tester.pumpAndSettle();

    expect(find.byType(AppShell), findsOneWidget);
    expect(find.text('Welcome back, Citizen'), findsOneWidget);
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

  testWidgets('Home dashboard renders required sections and bottom navigation', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: const AppShell(userName: 'Ananya'),
      ),
    );

    expect(find.text('Welcome back, Ananya'), findsOneWidget);
    expect(find.text('Search government services...'), findsOneWidget);
    expect(find.text('Application Status Summary'), findsOneWidget);
    expect(find.text('Quick Access Services'), findsOneWidget);
    expect(find.text('My Applications'), findsOneWidget);
    expect(find.text('Recent Activities'), findsOneWidget);
    expect(find.byTooltip('Notifications'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Services'), findsOneWidget);
    expect(find.text('Applications'), findsOneWidget);
    expect(find.text('Profile'), findsOneWidget);
  });

  testWidgets('Dashboard search filters services and opens notifications', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: const AppShell(userName: 'Ananya'),
      ),
    );

    await tester.enterText(find.byType(TextField), 'Passport');
    await tester.pump();
    expect(
      find.descendant(
        of: find.byType(ServiceQuickCard),
        matching: find.text('Passport'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byType(ServiceQuickCard),
        matching: find.text('Driving License'),
      ),
      findsNothing,
    );

    await tester.enterText(find.byType(TextField), 'UnknownXYZ');
    await tester.pump();
    expect(find.text('No services match "UnknownXYZ"'), findsOneWidget);

    await tester.tap(find.byTooltip('Notifications'));
    await tester.pumpAndSettle();
    expect(find.byType(NotificationsScreen), findsOneWidget);
    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('Missing documents'), findsOneWidget);
  });

  testWidgets('Bottom navigation switches between Home, Services, Applications, and Profile', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: const AppShell(userName: 'Ananya'),
      ),
    );

    await tester.tap(find.text('Services'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<ApplyaBottomNavBar>(find.byType(ApplyaBottomNavBar)).selectedIndex,
      1,
    );
    expect(find.byType(ServicesScreen), findsOneWidget);
    expect(find.text('Government Services'), findsOneWidget);

    await tester.tap(find.text('Applications'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<ApplyaBottomNavBar>(find.byType(ApplyaBottomNavBar)).selectedIndex,
      2,
    );
    expect(find.byType(ApplicationsScreen), findsOneWidget);
    expect(find.text('Tracked Applications'), findsOneWidget);

    await tester.tap(find.text('Profile'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<ApplyaBottomNavBar>(find.byType(ApplyaBottomNavBar)).selectedIndex,
      3,
    );
    expect(find.byType(ProfileScreen), findsOneWidget);
    expect(find.widgetWithText(OutlinedButton, 'Logout'), findsOneWidget);

    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    expect(
      tester.widget<ApplyaBottomNavBar>(find.byType(ApplyaBottomNavBar)).selectedIndex,
      0,
    );
    expect(find.text('Welcome back, Ananya'), findsOneWidget);
  });

  testWidgets('Services screen shows 5 category cards, filters by tap and search', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: const AppShell(userName: 'Ananya', initialIndex: 1),
      ),
    );

    expect(find.byType(ServiceCategoryCard), findsNWidgets(5));
    for (final category in [
      'Identity',
      'Certificates',
      'Education',
      'Employment',
      'Welfare',
    ]) {
      expect(
        find.descendant(
          of: find.byType(ServiceCategoryCard),
          matching: find.text(category),
        ),
        findsOneWidget,
      );
    }

    await tester.tap(
      find.descendant(
        of: find.byType(ServiceCategoryCard),
        matching: find.text('Education'),
      ),
    );
    await tester.pump();
    expect(find.text('Education Services (3)'), findsOneWidget);
    expect(find.text('Student Scholarship'), findsOneWidget);
    expect(find.text('Passport Application'), findsNothing);

    await tester.tap(find.text('Show all'));
    await tester.pump();
    expect(find.text('All Services (15)'), findsOneWidget);

    await tester.enterText(
      find.descendant(
        of: find.byType(ServicesScreen),
        matching: find.byType(TextField),
      ),
      'Ration',
    );
    await tester.pump();
    expect(find.text('Ration Card Services'), findsOneWidget);
    expect(find.text('Student Scholarship'), findsNothing);

    await tester.tap(find.text('Applications'));
    await tester.pumpAndSettle();

    await tester.tap(find.widgetWithText(ChoiceChip, 'Approved'));
    await tester.pump();
    expect(
      find.descendant(
        of: find.byType(ApplicationsScreen),
        matching: find.text('PAN Card Correction'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byType(ApplicationsScreen),
        matching: find.text('Passport Renewal'),
      ),
      findsNothing,
    );
  });

  testWidgets('Home dashboard renders without overflow on wide screens', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: const AppShell(userName: 'Ananya'),
      ),
    );

    expect(find.text('Welcome back, Ananya'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Services tab navigates to Eligibility Checker and Documents Checklist', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: const AppShell(userName: 'Ananya', initialIndex: 1),
      ),
    );

    await tester.tap(find.text('Eligibility Checker'));
    await tester.pumpAndSettle();
    expect(find.byType(EligibilityCheckerScreen), findsOneWidget);

    await tester.tap(find.byTooltip('Back'));
    await tester.pumpAndSettle();
    expect(find.byType(ServicesScreen), findsOneWidget);

    await tester.tap(find.text('Documents Checklist'));
    await tester.pumpAndSettle();
    expect(find.byType(DocumentChecklistScreen), findsOneWidget);
  });
}
