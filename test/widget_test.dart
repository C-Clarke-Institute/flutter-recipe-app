import 'package:flutter_test/flutter_test.dart';
import 'package:food_reciepe/main.dart';

void main() {
  testWidgets('Savor starts on onboarding', (tester) async {
    await tester.pumpWidget(const SavorApp());
    expect(find.text('Discover delicious recipes'), findsOneWidget);
    expect(find.text('Continue'), findsOneWidget);
  });
}
