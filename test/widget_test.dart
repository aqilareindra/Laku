import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/app/app.dart';

void main() {
  testWidgets('Laku renders with the light Material 3 theme', (tester) async {
    await tester.pumpWidget(const LakuApp());

    expect(tester.takeException(), isNull);
    expect(find.byType(MaterialApp), findsOneWidget);
    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.themeMode, ThemeMode.light);
    expect(app.title, 'Laku');
    expect(app.debugShowCheckedModeBanner, isFalse);
    final label = find.text('Laku');
    expect(label, findsOneWidget);
    expect(tester.getCenter(label), tester.getCenter(find.byType(Scaffold)));
    final context = tester.element(label);
    final theme = Theme.of(context);
    expect(theme.useMaterial3, isTrue);
    expect(theme.brightness, Brightness.light);
    final inherited = DefaultTextStyle.of(context).style;
    expect(inherited.fontFamily, 'Figtree');
    expect(inherited.fontSize, 14);
    expect(inherited.fontWeight, FontWeight.w400);
    expect(inherited.height, 20 / 14);
    expect(inherited.letterSpacing, 0.2);
    expect(inherited.color, const Color(0xFF17211C));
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

  testWidgets('Laku stays centered and uses system text scaling once', (
    tester,
  ) async {
    addTearDown(() => tester.binding.setSurfaceSize(null));
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    for (final width in [320, 360, 390, 412, 599, 600, 839, 840]) {
      final size = Size(width.toDouble(), width == 320 ? 568 : 844);
      await tester.binding.setSurfaceSize(size);
      for (final scale in [1.0, 1.3, 1.5, 2.0]) {
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        await tester.pumpWidget(const LakuApp());
        final label = find.text('Laku');
        final richText = tester.widget<RichText>(
          find.descendant(of: label, matching: find.byType(RichText)),
        );
        final style = richText.text.style!;
        expect(style.fontFamily, 'Figtree');
        expect(style.fontSize, 14);
        expect(
          richText.textScaler.scale(style.fontSize!),
          closeTo(14 * scale, 0.001),
        );
        final rect = tester.getRect(label);
        expect(rect.center, size.center(Offset.zero));
        expect(rect.width, lessThanOrEqualTo(size.width));
        expect(rect.height, lessThanOrEqualTo(size.height));
        expect(tester.takeException(), isNull, reason: '$width dp, ${scale}x');
      }
    }
  });
}
