import 'package:flutter_test/flutter_test.dart';
import 'package:supplyshare/app/app.dart';

void main() {
  testWidgets('SupplyShareApp renders home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const SupplyShareApp());

    expect(find.text('SupplyShare'), findsWidgets);
    expect(find.text('Ready for development'), findsOneWidget);
  });
}
