import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/core/theme/laku_theme.dart';

const mainWidths = [320, 360, 390, 412, 599, 600, 839, 840];

Future<void> loadMainFonts() async {
  final fonts = FontLoader('Figtree');
  for (final weight in ['Regular', 'SemiBold', 'Bold']) {
    fonts.addFont(rootBundle.load('assets/fonts/figtree/Figtree-$weight.ttf'));
  }
  await fonts.load();
}

Future<void> pumpMain(
  WidgetTester tester,
  Widget screen, {
  int width = 390,
  double scale = 1,
}) async {
  const bars = FakeViewPadding(top: 24, bottom: 24);
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = Size(
      width.toDouble(),
      width == 320 || width == 600 ? 568 : 844,
    )
    ..viewPadding = bars
    ..padding = bars;
  tester.platformDispatcher.textScaleFactorTestValue = scale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  await tester.pumpWidget(MaterialApp(theme: LakuTheme.light, home: screen));
  await tester.pumpAndSettle();
}
