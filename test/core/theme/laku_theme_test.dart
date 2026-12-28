import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/app/app.dart';
import 'package:laku/core/theme/laku_colors.dart';
import 'package:laku/main.dart' as app;

Future<ThemeData> _inheritedTheme(WidgetTester tester) async {
  await tester.pumpWidget(const LakuApp());
  return Theme.of(tester.element(find.text('Laku')));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('Material roles use the light palette and F1 additions', (
    tester,
  ) async {
    final theme = await _inheritedTheme(tester);
    final colors = theme.colorScheme;
    expect(colors.brightness, Brightness.light);
    expect(theme.scaffoldBackgroundColor, const Color(0xFFF6FBF7));
    expect(colors.surface, const Color(0xFFFFFFFF));
    expect(colors.onSurface, const Color(0xFF17211C));
    expect(colors.onSurfaceVariant, const Color(0xFF475B52));
    expect(colors.surfaceContainerLow, const Color(0xFFEFF5F1));
    expect(colors.surfaceContainerHigh, const Color(0xFFE3EBE6));
    expect(colors.surfaceContainerHighest, const Color(0xFFD9E4DD));
    expect(colors.primary, const Color(0xFF006B4D));
    expect(colors.onPrimary, const Color(0xFFFFFFFF));
    expect(colors.primaryContainer, const Color(0xFFA1F3CD));
    expect(colors.onPrimaryContainer, const Color(0xFF003826));
    expect(colors.secondary, const Color(0xFF415F68));
    expect(colors.onSecondary, const Color(0xFFFFFFFF));
    expect(colors.secondaryContainer, const Color(0xFFD1E9EF));
    expect(colors.onSecondaryContainer, const Color(0xFF173840));
    expect(colors.tertiary, const Color(0xFF585D90));
    expect(colors.onTertiary, const Color(0xFFFFFFFF));
    expect(colors.tertiaryContainer, const Color(0xFFE1E3FF));
    expect(colors.onTertiaryContainer, const Color(0xFF323863));
    expect(colors.outline, const Color(0xFF6B7E74));
    expect(colors.outlineVariant, const Color(0xFFCBDAD1));
    expect(colors.inverseSurface, const Color(0xFF21372E));
    expect(colors.onInverseSurface, const Color(0xFFF6FBF7));
    expect(colors.inversePrimary, const Color(0xFFA1F3CD));
    expect(colors.error, const Color(0xFFB3261E));
    expect(colors.onError, const Color(0xFFFFFFFF));
    expect(colors.errorContainer, const Color(0xFFFFE4E0));
    expect(colors.onErrorContainer, const Color(0xFFB3261E));
  });

  testWidgets('semantic roles preserve status pairs and opaque states', (
    tester,
  ) async {
    final theme = await _inheritedTheme(tester);
    final colors = theme.extension<LakuSemanticColors>()!;
    expect(colors.accent, const Color(0xFFFFC65A));
    expect(colors.onAccent, const Color(0xFF1F351F));
    expect(colors.success, const Color(0xFF246B3F));
    expect(colors.successSoft, const Color(0xFFD0F5D8));
    expect(colors.warning, const Color(0xFF815100));
    expect(colors.warningSoft, const Color(0xFFFFF0CD));
    expect(colors.info, const Color(0xFF155799));
    expect(colors.infoSoft, const Color(0xFFE0EFFF));
    expect(colors.review, const Color(0xFF704395));
    expect(colors.reviewSoft, const Color(0xFFF2E6FF));
    expect(colors.focus, const Color(0xFF005BAD));
    expect(colors.disabled, const Color(0xFF596960));
    expect(LakuColors.transparent, const Color(0x00000000));
  });

  test('semantic colors copy and interpolate roles independently', () {
    const original = LakuSemanticColors.light;
    final start = original.copyWith(review: Colors.black);
    final end = start.copyWith(review: Colors.white, disabled: Colors.black);
    expect(original.review, const Color(0xFF704395));
    expect(start.reviewSoft, const Color(0xFFF2E6FF));
    expect(start.lerp(end, 0).review, Colors.black);
    expect(start.lerp(end, 1).review, Colors.white);
    expect(start.lerp(end, 0.5).review.toARGB32(), 0xFF808080);
    expect(start.lerp(end, 0.5).infoSoft, const Color(0xFFE0EFFF));
    expect(start.lerp(end, 1).disabled, Colors.black);
    expect(start.lerp(null, 0.5), same(start));
  });

  testWidgets('all inherited text slots match S:1 through S:15', (
    tester,
  ) async {
    final text = (await _inheritedTheme(tester)).textTheme;
    final slots = [
      (text.displayLarge, 57, 64, 700, -1),
      (text.displayMedium, 45, 52, 700, -0.8),
      (text.displaySmall, 36, 44, 700, -0.5),
      (text.headlineLarge, 32, 40, 700, -0.4),
      (text.headlineMedium, 28, 36, 700, -0.3),
      (text.headlineSmall, 24, 32, 700, -0.2),
      (text.titleLarge, 22, 28, 700, 0),
      (text.titleMedium, 16, 24, 600, 0.15),
      (text.titleSmall, 14, 20, 600, 0.1),
      (text.bodyLarge, 16, 24, 400, 0.3),
      (text.bodyMedium, 14, 20, 400, 0.2),
      (text.bodySmall, 12, 16, 400, 0.3),
      (text.labelLarge, 14, 20, 600, 0.1),
      (text.labelMedium, 12, 16, 600, 0.5),
      (text.labelSmall, 11, 16, 600, 0.5),
    ];
    for (final (slot, size, line, weight, spacing) in slots) {
      expect(slot!.fontFamily, 'Figtree');
      expect(slot.fontSize, size);
      expect(slot.fontWeight, FontWeight(weight));
      expect(slot.height, closeTo(line / size, 0.000001));
      expect(slot.letterSpacing, spacing);
    }
    final changed = text.copyWith(
      titleSmall: text.titleSmall!.copyWith(fontSize: 18),
    );
    expect(changed.titleSmall!.fontSize, 18);
    expect(changed.labelLarge!.fontSize, 14);
  });

  test('font manifest loads the three static Figtree weights', () async {
    final manifest =
        jsonDecode(await rootBundle.loadString('FontManifest.json')) as List;
    final figtree = manifest.singleWhere(
      (entry) => entry['family'] == 'Figtree',
    );
    final fonts = figtree['fonts'] as List;
    expect(fonts, hasLength(3));
    for (final (name, weight) in [
      ('Regular', 400),
      ('SemiBold', 600),
      ('Bold', 700),
    ]) {
      final path = 'assets/fonts/figtree/Figtree-$name.ttf';
      expect(
        fonts.singleWhere((font) => font['asset'] == path)['weight'],
        weight,
      );
      final bytes = await rootBundle.load(path);
      expect(bytes.getUint32(0), 0x00010000);
    }
  });

  testWidgets('normal startup registers the complete Figtree license once', (
    tester,
  ) async {
    app.main();
    await tester.pumpAndSettle();
    await tester.runAsync(() async {
      final text = await rootBundle.loadString('assets/fonts/figtree/OFL.txt');
      expect(text, contains('Copyright 2022 The Figtree Project Authors'));
      expect(text, contains('SIL OPEN FONT LICENSE Version 1.1'));
      final entry = await LicenseRegistry.licenses.singleWhere(
        (license) => license.packages.contains('Figtree'),
      );
      expect((entry as LicenseEntryWithLineBreaks).text, text);
    });
  });
}
