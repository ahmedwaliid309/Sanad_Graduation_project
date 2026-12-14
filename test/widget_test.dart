import 'package:flutter_test/flutter_test.dart';
import 'package:sanad/main.dart';

void main() {
  testWidgets('app boots to Home screen', (tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('محتاج مساعدة؟'), findsOneWidget);
  });
}
