// Smoke test verifying the app boots into the home grid.

import 'package:flutter_test/flutter_test.dart';

import 'package:breathe/core/di/injection_container.dart';
import 'package:breathe/main.dart';

void main() {
  testWidgets('App launches and shows the home grid title', (
    WidgetTester tester,
  ) async {
    initDependencies();
    await tester.pumpWidget(const BreatheApp());
    await tester.pumpAndSettle();

    expect(find.text('Breathe'), findsOneWidget);
    expect(find.text('Box Breathing'), findsOneWidget);
  });
}
