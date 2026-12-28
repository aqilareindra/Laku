import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/app/app.dart';

void main() {
  testWidgets('Laku renders with the light Material 3 theme', (tester) async {
    await tester.pumpWidget(const LakuApp());

    expect(tester.takeException(), isNull);
    expect(find.byType(MaterialApp), findsOneWidget);
    final label = find.text('Laku');
    expect(label, findsOneWidget);
    final theme = Theme.of(tester.element(label));
    expect(theme.useMaterial3, isTrue);
    expect(theme.brightness, Brightness.light);
  });

  testWidgets('Laku is readable at 320 dp with 2x text', (tester) async {
    await tester.binding.setSurfaceSize(const Size(320, 568));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);

    await tester.pumpWidget(const LakuApp());

    expect(tester.takeException(), isNull);
    expect(find.bySemanticsLabel('Laku'), findsOneWidget);
    await expectLater(tester, meetsGuideline(textContrastGuideline));
  });
}
