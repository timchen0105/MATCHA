import 'package:flutter_test/flutter_test.dart';

import 'package:matcha/main.dart';

void main() {
  testWidgets('MATCHA lens picker smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(find.text('MATCHA · 視角切換'), findsOneWidget);
    expect(find.text('青年視角'), findsOneWidget);
    expect(find.text('政府視角'), findsOneWidget);
  });
}
