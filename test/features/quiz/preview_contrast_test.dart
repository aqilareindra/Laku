import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/core/theme/laku_colors.dart';
import 'package:laku/core/theme/laku_illustration_colors.dart';
import 'package:laku/dev/preview/preview_registry.dart';

import '../../main_test_support.dart';

void main() {
  // Use Flutter's solid test glyphs for pixel sampling. Figtree's antialiased
  // edges at 1x can be sampled instead of the ink. Check the actual pairs too.
  for (final id in ['3867', '5878', '5950', '6174', '6072', '6118', '6553']) {
    testWidgets('$id text contrast', (tester) async {
      final entry = createPreviewRegistry().categories
          .expand((c) => c.entries)
          .singleWhere((e) => e.id == id);
      await pumpMain(tester, Builder(builder: entry.builder));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      await tester.drag(
        find.byType(SingleChildScrollView),
        const Offset(0, -1800),
      );
      await tester.pumpAndSettle();
      await expectLater(tester, meetsGuideline(textContrastGuideline));
    });
  }

  test('text and state colors meet WCAG AA before antialiasing', () {
    const c = LakuColors.lightScheme;
    const s = LakuSemanticColors.light;
    void check(Color ink, Color surface, [double minimum = 4.5]) {
      final a = ink.computeLuminance() + .05;
      final b = surface.computeLuminance() + .05;
      expect(
        a > b ? a / b : b / a,
        greaterThanOrEqualTo(minimum),
        reason: '$ink on $surface',
      );
    }

    for (final surface in [
      LakuColors.background,
      c.surface,
      c.surfaceContainerLow,
    ]) {
      for (final ink in [c.onSurface, c.onSurfaceVariant, c.primary]) {
        check(ink, surface);
      }
    }
    check(c.onPrimary, c.primary);
    check(c.onPrimaryContainer, c.primaryContainer);
    check(LakuIllustrationColors.routerInk, LakuIllustrationColors.mint);
    check(s.warning, c.surfaceContainerLow);
    check(c.primary, c.surfaceContainerHighest, 3);
    check(c.onSurface, c.primaryContainer);
    check(c.outline, c.surface, 3);
    check(c.primary, c.primaryContainer, 3);
    check(c.primary, c.surfaceContainerHigh, 3);
    check(s.success, s.successSoft);
    check(c.onSurface, s.successSoft);
    check(c.onSurface, c.errorContainer);
    check(s.warning, s.warningSoft);
    check(c.error, c.errorContainer);
  });
}
