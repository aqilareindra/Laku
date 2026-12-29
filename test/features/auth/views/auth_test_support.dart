import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/core/theme/laku_theme.dart';
import 'package:laku/features/auth/widgets/auth_preview_button.dart';

const authWidths = [320, 360, 390, 412, 599, 600, 839, 840];

Future<void> loadAuthFonts() async {
  final fonts = FontLoader('Figtree');
  for (final weight in ['Regular', 'SemiBold', 'Bold']) {
    fonts.addFont(rootBundle.load('assets/fonts/figtree/Figtree-$weight.ttf'));
  }
  await fonts.load();
}

Future<void> pumpAuth(
  WidgetTester tester,
  Widget screen, {
  int width = 390,
  double scale = 1,
}) async {
  const bars = FakeViewPadding(top: 24, bottom: 24);
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = Size(width.toDouble(), width == 320 ? 568 : 844)
    ..viewPadding = bars
    ..padding = bars;
  tester.platformDispatcher.textScaleFactorTestValue = scale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  await tester.pumpWidget(MaterialApp(theme: LakuTheme.light, home: screen));
  await tester.pumpAndSettle();
}

Future<void> showKeyboard(WidgetTester tester, Finder field) async {
  await tester.ensureVisible(field);
  await tester.tap(field);
  await tester.enterText(field, 'contoh');
  tester.view
    ..padding = const FakeViewPadding(top: 24)
    ..viewInsets = const FakeViewPadding(bottom: 280);
  await tester.pumpAndSettle();
  expect(tester.widget<TextField>(field).focusNode!.hasFocus, isTrue);
  expect(tester.getRect(field).top, greaterThanOrEqualTo(24));
  expect(tester.getRect(field).bottom, lessThanOrEqualTo(288));
}

Future<void> checkAuthAccessibility(WidgetTester tester, Finder content) async {
  await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
  await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  final theme = Theme.of(tester.element(content));
  final texts = find.descendant(of: content, matching: find.byType(RichText));
  for (final element in texts.evaluate()) {
    final paragraph = element.renderObject! as RenderParagraph;
    final label = paragraph.text.toPlainText();
    if (label.trim().isEmpty) continue;
    expect(paragraph.didExceedMaxLines, isFalse, reason: label);
    final background =
        element.findAncestorWidgetOfExactType<FilledButton>() != null
        ? theme.colorScheme.primary
        : theme.colorScheme.surfaceContainerLow;
    // Use the darkest light surface as a conservative bound for all light areas.
    final a = paragraph.text.style!.color!.computeLuminance() + 0.05;
    final b = background.computeLuminance() + 0.05;
    expect(a > b ? a / b : b / a, greaterThanOrEqualTo(4.5), reason: label);
  }
  for (final button
      in find
          .descendant(of: content, matching: find.byType(AuthPreviewButton))
          .evaluate()) {
    final action = find.byWidget(button.widget);
    expect(tester.getSize(action).shortestSide, greaterThanOrEqualTo(48));
    expect(
      tester.getSemantics(action),
      isSemantics(
        isButton: true,
        isEnabled: false,
        hasEnabledState: true,
        hasTapAction: false,
      ),
    );
  }
  expect(tester.takeException(), isNull);
}
