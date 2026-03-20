import 'package:desi_kitchen/main.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('shows app title after splash', (tester) async {
    await tester.pumpWidget(const DesiKitchenApp());
    await tester.pump(const Duration(seconds: 2));

    expect(find.text('Fresh desi comfort, delivered fast.'), findsOneWidget);
    expect(find.text('Chef specials'), findsOneWidget);
  });
}
