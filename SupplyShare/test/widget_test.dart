import 'package:flutter_test/flutter_test.dart';
import 'package:supplyshare/app/app.dart';
import 'package:supplyshare/components/supplyshare_logo.dart';

void main() {
  testWidgets('SupplyShareApp renders brand identity and relief categories',
      (WidgetTester tester) async {
    await tester.pumpWidget(const SupplyShareApp());

    expect(find.byType(SupplyShareLogo), findsNWidgets(2));
    expect(find.text('Rapid Aid. Shared Strength.'), findsOneWidget);
    expect(find.text('Food & Water'), findsOneWidget);
    expect(find.text('Medical Aid'), findsOneWidget);
    expect(find.text('Shelter & Warmth'), findsOneWidget);
    expect(find.text('Power & Comms'), findsOneWidget);
  });
}
