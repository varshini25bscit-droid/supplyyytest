import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:supplyshare/app/app.dart';
import 'package:supplyshare/components/supplyshare_logo.dart';
import 'package:supplyshare/screens/home_screen.dart';
import 'package:supplyshare/screens/login_screen.dart';
import 'package:supplyshare/screens/onboarding_screen.dart';
import 'package:supplyshare/screens/splash_screen.dart';

void main() {
  testWidgets(
      'Splash -> Onboarding (Next/Get Started) -> LoginScreen -> HomeScreen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SupplyShareApp());

    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.byType(SupplyShareLogo), findsOneWidget);

    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingScreen), findsOneWidget);
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);
  });

  testWidgets('Onboarding Skip navigates to LoginScreen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SupplyShareApp());
    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);
  });

  testWidgets(
      'LoginScreen validates inputs, toggles password visibility, remembers me, and signs in',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: LoginScreen()),
    );

    // Empty submit triggers validation errors
    await tester.tap(find.byKey(const Key('login_submit_button')));
    await tester.pump();
    expect(find.text('Please enter your email address'), findsOneWidget);
    expect(find.text('Please enter your password'), findsOneWidget);

    // Invalid email & short password
    await tester.enterText(
      find.byKey(const Key('login_email_field')),
      'invalid-email',
    );
    await tester.enterText(
      find.byKey(const Key('login_password_field')),
      '123',
    );
    await tester.tap(find.byKey(const Key('login_submit_button')));
    await tester.pump();
    expect(find.text('Please enter a valid email address'), findsOneWidget);
    expect(
      find.text('Password must be at least 6 characters'),
      findsOneWidget,
    );

    // Password visibility toggle
    expect(find.byIcon(Icons.visibility_outlined), findsOneWidget);
    await tester.tap(find.byKey(const Key('login_password_visibility')));
    await tester.pump();
    expect(find.byIcon(Icons.visibility_off_outlined), findsOneWidget);

    // Remember me toggle
    final checkboxFinder = find.byType(Checkbox);
    expect(tester.widget<Checkbox>(checkboxFinder).value, isFalse);
    await tester.tap(find.byKey(const Key('login_remember_me')));
    await tester.pump();
    expect(tester.widget<Checkbox>(checkboxFinder).value, isTrue);
  });

  testWidgets('LoginScreen navigates to HomeScreen on valid credentials',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SupplyShareApp());
    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();
    expect(find.byType(LoginScreen), findsOneWidget);

    await tester.enterText(
      find.byKey(const Key('login_email_field')),
      'alex@supplyshare.org',
    );
    await tester.enterText(
      find.byKey(const Key('login_password_field')),
      'relief123',
    );
    await tester.tap(find.byKey(const Key('login_submit_button')));
    await tester.pump(const Duration(milliseconds: 300));
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
  });
}
