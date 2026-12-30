import 'dart:ui' show Tristate;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/core/theme/laku_colors.dart';
import 'package:laku/features/roadmap/views/roadmap_overview_screen.dart';

import '../../../main_test_support.dart';

void main() {
  setUpAll(loadMainFonts);

  testWidgets(
    'SCR-01 shows the overview hierarchy, metadata and inert action',
    (tester) async {
      await pumpMain(tester, const RoadmapOverviewScreen());
      expect(tester.takeException(), isNull);
      for (final copy in [
        'Jalur belajar',
        'Jaringan',
        'Pemula',
        '6 jam',
        '10 modul',
        'Pelajari cara perangkat bertukar data, dari alamat IP hingga koneksi '
            'antarjaringan.',
        'Tujuan belajar',
        'Mengatur alamat IP dan subnet perangkat.',
        'Menemukan penyebab gangguan koneksi.',
        'Keahlian yang dilatih',
        'IPv4',
        'Subnetting',
        'Routing',
        'Switching',
        'Prasyarat',
        'Bisa mengoperasikan komputer.',
        'Sertifikat Jaringan',
        'Selesaikan seluruh kompetensi, dapatkan persetujuan proyek, dan '
            'lulus ujian akhir.',
        'Lanjut belajar',
      ]) {
        expect(find.text(copy), findsOneWidget, reason: copy);
      }
      expect(find.byType(NavigationBar), findsNothing);
      expect(find.byType(NavigationRail), findsNothing);
      expect(find.bySemanticsLabel('Jalur belajar'), findsOneWidget);
      expect(find.bySemanticsLabel('Tujuan belajar'), findsOneWidget);

      final action = find.text('Lanjut belajar');
      await tester.ensureVisible(action);
      await tester.pumpAndSettle();
      expect(action.hitTestable(), findsOneWidget);
      final semantic = tester.getSemantics(action);
      expect(semantic.label, 'Lanjut belajar');
      expect(
        semantic.getSemanticsData().flagsCollection.isEnabled,
        isNot(Tristate.isTrue),
      );
    },
  );

  testWidgets('SCR-02 wraps long text and keeps the action reachable', (
    tester,
  ) async {
    await pumpMain(tester, const RoadmapOverviewScreen(), width: 320, scale: 2);
    expect(tester.takeException(), isNull);
    final action = find.text('Lanjut belajar');
    await tester.scrollUntilVisible(
      action,
      200,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(action.hitTestable(), findsOneWidget);
    expect(
      tester.getRect(action).bottom,
      lessThanOrEqualTo(tester.view.physicalSize.height - 24),
    );
  });

  testWidgets('overview colors meet AA contrast', (tester) async {
    await pumpMain(tester, const RoadmapOverviewScreen());
    final theme = Theme.of(tester.element(find.byType(Scaffold)));
    final c = theme.colorScheme;
    final semantic = theme.extension<LakuSemanticColors>()!;
    for (final (ink, paper) in [
      (c.onSurface, theme.scaffoldBackgroundColor),
      (c.onSurfaceVariant, theme.scaffoldBackgroundColor),
      (c.primary, c.surfaceContainerLow),
      (semantic.warning, semantic.warningSoft),
    ]) {
      expect(
        (paper.computeLuminance() + 0.05) / (ink.computeLuminance() + 0.05),
        greaterThanOrEqualTo(4.5),
      );
    }
  });
}
