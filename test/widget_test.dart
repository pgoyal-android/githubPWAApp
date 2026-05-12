import 'package:flutter_test/flutter_test.dart';

import 'package:github_pwa_app/main.dart';

void main() {
  testWidgets('shows welcome and snackbar on tap', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Welcome'), findsOneWidget);
    expect(find.text('Get started'), findsOneWidget);

    await tester.tap(find.text('Get started'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.text('Thanks for visiting!'), findsOneWidget);
  });
}
