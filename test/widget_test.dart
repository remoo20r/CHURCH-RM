import 'package:flutter_test/flutter_test.dart';
import 'package:coptic_app/main.dart';

void main() {
  testWidgets('App builds and shows title', (WidgetTester tester) async {
    await tester.pumpWidget(const CopticApp());
    expect(find.text('تطبيق الكنيسة والخدمة'), findsOneWidget);
  });
}
