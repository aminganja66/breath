// End-to-end smoke test: home grid -> method detail -> guided session
// (including pause/resume) -> completion summary.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:breathe/core/di/injection_container.dart';
import 'package:breathe/main.dart';

void main() {
  testWidgets('full journey: home -> detail -> session -> summary', (
    WidgetTester tester,
  ) async {
    initDependencies();
    await tester.pumpWidget(const BreatheApp());
    await tester.pumpAndSettle();

    // Home grid shows the method catalogue.
    expect(find.text('Box Breathing'), findsOneWidget);

    await tester.tap(find.text('Box Breathing'));
    await tester.pumpAndSettle();

    // Detail page shows the sourced blurb and lets rounds be configured.
    expect(find.textContaining('Mark Divine'), findsOneWidget);
    expect(find.text('Begin Session'), findsOneWidget);

    await tester.tap(find.text('Begin Session'));
    await tester.pump();
    await tester.pump();

    // Session page shows a phase label and countdown.
    expect(find.text('Inhale'), findsOneWidget);
    expect(find.text('4s'), findsOneWidget);
    expect(find.text('Round 1 / 3'), findsOneWidget);

    // Pause then resume without advancing the phase.
    await tester.tap(find.byIcon(Icons.pause_rounded));
    await tester.pump(const Duration(seconds: 2));
    expect(find.text('4s'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.play_arrow_rounded));
    await tester.pump();

    // Fast-forward through the whole session (3 rounds x 4 cycles x 16s).
    for (var i = 0; i < 200; i++) {
      await tester.pump(const Duration(seconds: 1));
    }
    await tester.pump();

    // Completion summary.
    expect(find.text('Session complete'), findsOneWidget);
    expect(find.text('You practiced Box Breathing'), findsOneWidget);
    expect(find.text('3'), findsOneWidget);

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();

    expect(find.text('Breathe'), findsOneWidget);
  });
}
