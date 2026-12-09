import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:first_mobile_app/main.dart';

void main() {
  testWidgets('Adds and removes a glass of water', (WidgetTester tester) async {
    await tester.pumpWidget(const FirstMobileApp());

    // Initial state
    expect(find.text('0 / 8'), findsOneWidget);
    expect(find.text('No glasses logged yet.'), findsOneWidget);

    // Tap "+1 Glass (250 ml)"
    await tester.tap(find.text('1 Glass (250 ml)'));
    await tester.pumpAndSettle();

    expect(find.text('1 / 8'), findsOneWidget);
    expect(find.text('250 / 2000 ml'), findsOneWidget);
    expect(find.text('Glass #1 (250 ml)'), findsOneWidget);

    // Tap "- 1"
    await tester.tap(find.text('1'));
    await tester.pumpAndSettle();

    expect(find.text('0 / 8'), findsOneWidget);
    expect(find.text('No glasses logged yet.'), findsOneWidget);
  });

  testWidgets('Changes daily goal chip', (WidgetTester tester) async {
    await tester.pumpWidget(const FirstMobileApp());

    await tester.tap(find.text('10 glasses'));
    await tester.pumpAndSettle();

    expect(find.text('0 / 10'), findsOneWidget);
    expect(find.text('0 / 2500 ml'), findsOneWidget);
  });
}
