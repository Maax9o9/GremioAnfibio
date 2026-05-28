import 'package:flutter_test/flutter_test.dart';

import 'package:anfibios/main.dart';

void main() {
  testWidgets('Login page shows title', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Login'), findsOneWidget);
  });
}
