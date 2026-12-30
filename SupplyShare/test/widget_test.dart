import 'package:flutter_test/flutter_test.dart';
import 'package:supplyshare/app/app.dart';
import 'package:supplyshare/components/supplyshare_logo.dart';
import 'package:supplyshare/screens/home_screen.dart';
import 'package:supplyshare/screens/onboarding_screen.dart';
import 'package:supplyshare/screens/splash_screen.dart';

void main() {
  testWidgets(
      'SplashScreen navigates to OnboardingScreen and Next/Get Started reaches HomeScreen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SupplyShareApp());

    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.byType(SupplyShareLogo), findsOneWidget);

    // Advance past the splash delay to reach OnboardingScreen.
    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingScreen), findsOneWidget);
    expect(find.text('List & Share Critical Aid'), findsOneWidget);
    expect(find.text('Skip'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);

    // Page 1 -> Page 2
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Track Active Relief Hubs'), findsOneWidget);

    // Page 2 -> Page 3
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();
    expect(find.text('Coordinate Fast Response'), findsOneWidget);
    expect(find.text('Get Started'), findsOneWidget);

    // Get Started -> HomeScreen
    await tester.tap(find.text('Get Started'));
    await tester.pumpAndSettle();
    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Food & Water'), findsOneWidget);
  });

  testWidgets('OnboardingScreen Skip button navigates directly to HomeScreen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SupplyShareApp());
    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pumpAndSettle();

    expect(find.byType(OnboardingScreen), findsOneWidget);
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
  });
}
