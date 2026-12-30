import 'package:flutter_test/flutter_test.dart';
import 'package:supplyshare/app/app.dart';
import 'package:supplyshare/components/supplyshare_logo.dart';
import 'package:supplyshare/screens/home_screen.dart';
import 'package:supplyshare/screens/splash_screen.dart';

void main() {
  testWidgets('SplashScreen displays logo, tagline, and navigates to HomeScreen',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SupplyShareApp());

    // Initial frame shows SplashScreen with logo and tagline.
    expect(find.byType(SplashScreen), findsOneWidget);
    expect(find.byType(SupplyShareLogo), findsOneWidget);
    expect(find.text('Rapid Aid. Shared Strength.'), findsOneWidget);
    expect(find.text('Connecting communities & emergency hubs'), findsOneWidget);

    // Advance past the 2200ms splash delay and let route transition settle.
    await tester.pump(const Duration(milliseconds: 2300));
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Food & Water'), findsOneWidget);
    expect(find.text('Medical Aid'), findsOneWidget);
    expect(find.text('Shelter & Warmth'), findsOneWidget);
    expect(find.text('Power & Comms'), findsOneWidget);
  });
}
