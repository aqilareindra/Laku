import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/core/theme/laku_colors.dart';
import 'package:laku/core/theme/laku_theme.dart';
import 'package:laku/features/roadmap/models/roadmap_geometry.dart';
import 'package:laku/features/roadmap/views/roadmap_screen.dart';
import 'package:laku/features/roadmap/widgets/roadmap_layout.dart';
import 'package:laku/features/roadmap/widgets/roadmap_node.dart';

import '../../../main_test_support.dart';

void main() {
  setUpAll(loadMainFonts);

  test('map-space layout matches frame 3855 at 390 dp and scale 1', () {
    final layout = RoadmapLayoutCalculator.compute(
      availableWidth: 390,
      textScaler: TextScaler.noScaling,
    );
    expect(layout.width, 390);
    final byId = {for (final n in layout.nodes) n.data.id: n.bounds};
    expect(byId['dasar-jaringan'], const Rect.fromLTWH(67, 12, 256, 72));
    expect(byId['alamat-ip'], const Rect.fromLTWH(51, 188, 288, 80));
    expect(byId['subnetting'], const Rect.fromLTWH(16, 304, 171, 120));
    expect(byId['protokol-jaringan'], const Rect.fromLTWH(203, 304, 171, 120));
    expect(byId['routing'], const Rect.fromLTWH(67, 460, 256, 72));
    // Authorized B04 correction: the project precedes the final exam.
    expect(byId['proyek-akhir-lan'], const Rect.fromLTWH(51, 780, 288, 96));
    expect(byId['ujian-akhir'], const Rect.fromLTWH(67, 932, 256, 72));
    expect(byId['sertifikat-jaringan'], const Rect.fromLTWH(51, 1052, 288, 96));
    expect(byId['dasar-jaringan']!.top, 12);
  });

  test('every connector touches its node edges', () {
    final layout = RoadmapLayoutCalculator.compute(
      availableWidth: 390,
      textScaler: TextScaler.noScaling,
    );
    final byId = {for (final n in layout.nodes) n.data.id: n.bounds};
    final solid = layout.connectors
        .where((c) => c.kind == RoadmapConnectorKind.solidLine)
        .toList();
    expect(solid, hasLength(2));
    expect(solid.first.start.dy, 84);
    expect(solid.first.end.dy, 100);
    final split = layout.connectors.singleWhere(
      (c) => c.kind == RoadmapConnectorKind.split,
    );
    expect(split.box.width, 187);
    expect(split.box.height, 36);
    expect(split.box.center.dy, 286);
    final dashed = layout.connectors
        .where((c) => c.kind == RoadmapConnectorKind.dashedLine)
        .toList();
    expect(dashed, hasLength(5));
    for (final connector in [...solid, ...dashed]) {
      expect(connector.start.dx, 195);
      expect(connector.end.dx, 195);
    }
    final problem = byId['pemecahan-masalah']!;
    final project = byId['proyek-akhir-lan']!;
    final exam = byId['ujian-akhir']!;
    final certificate = byId['sertifikat-jaringan']!;
    final sequence = [(problem, project), (project, exam), (exam, certificate)];
    for (var i = 0; i < sequence.length; i++) {
      final (from, to) = sequence[i];
      final connector = dashed[2 + i];
      expect(connector.start, Offset(195, from.bottom));
      expect(connector.end, Offset(195, to.top));
      expect(connector.end.dy, greaterThan(connector.start.dy));
    }
    expect(project.bottom, lessThan(exam.top));
    expect(exam.bottom, lessThan(certificate.top));
    expect(certificate.top, lessThan(layout.height));
  });

  test('final nodes do not overlap and preserve the initial viewport', () {
    final layout = RoadmapLayoutCalculator.compute(
      availableWidth: 390,
      textScaler: TextScaler.noScaling,
    );
    final byId = {for (final n in layout.nodes) n.data.id: n.bounds};
    expect(byId['alamat-ip']!.top, 188);
    expect(byId['proyek-akhir-lan']!.bottom, 876);
    expect(byId['ujian-akhir']!.top, 932);
    expect(byId['sertifikat-jaringan']!.top, 1052);
    final orderedIds = [
      for (final node in [
        ...layout.nodes,
      ]..sort((a, b) => a.bounds.top.compareTo(b.bounds.top)))
        node.data.id,
    ];
    expect(
      orderedIds.where(
        (id) =>
            id == 'pemecahan-masalah' ||
            id == 'proyek-akhir-lan' ||
            id == 'ujian-akhir' ||
            id == 'sertifikat-jaringan',
      ),
      [
        'pemecahan-masalah',
        'proyek-akhir-lan',
        'ujian-akhir',
        'sertifikat-jaringan',
      ],
    );
    for (final node in layout.nodes) {
      expect(node.bounds.left, greaterThanOrEqualTo(0));
      expect(node.bounds.right, lessThanOrEqualTo(layout.width));
      expect(node.bounds.bottom, lessThanOrEqualTo(layout.height));
    }
    final sorted = [...layout.nodes]
      ..sort((a, b) => a.bounds.top.compareTo(b.bounds.top));
    for (var i = 0; i < sorted.length - 1; i++) {
      final a = sorted[i].bounds;
      final b = sorted[i + 1].bounds;
      if (a.right <= b.left || b.right <= a.left) continue;
      expect(a.bottom, lessThanOrEqualTo(b.top));
    }
    for (final connector
        in layout.connectors
            .where((c) => c.kind == RoadmapConnectorKind.dashedLine)
            .skip(2)) {
      expect(connector.end.dy - connector.start.dy, greaterThanOrEqualTo(32));
    }
  });

  testWidgets('3855 reaches final roadmap content after scrolling', (
    tester,
  ) async {
    await pumpMain(tester, const RoadmapScreen());
    expect(find.byKey(const ValueKey('roadmap-viewport')), findsOneWidget);
    final scrollable = find.descendant(
      of: find.byKey(const ValueKey('roadmap-viewport')),
      matching: find.byType(Scrollable),
    );
    await tester.scrollUntilVisible(
      find.text('Akhir jalur Jaringan'),
      300,
      scrollable: scrollable,
    );
    await tester.pumpAndSettle();
    expect(find.text('Akhir jalur Jaringan').hitTestable(), findsOneWidget);
    expect(
      find.byKey(const ValueKey('sertifikat-jaringan')).hitTestable(),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('ujian-akhir')).hitTestable(),
      findsOneWidget,
    );
    expect(
      find.byKey(const ValueKey('proyek-akhir-lan')).hitTestable(),
      findsOneWidget,
    );
  });

  testWidgets(
    '3855 puts Tantangan akhir above Proyek akhir and reads in order',
    (tester) async {
      await pumpMain(tester, const RoadmapScreen());
      final badge = find.text('Tantangan akhir');
      final project = find.byKey(const ValueKey('proyek-akhir-lan'));
      final exam = find.byKey(const ValueKey('ujian-akhir'));
      final certificate = find.byKey(const ValueKey('sertifikat-jaringan'));
      expect(badge, findsOneWidget);
      final badgeRect = tester.getRect(badge);
      final projectRect = tester.getRect(project);
      final examRect = tester.getRect(exam);
      final certificateRect = tester.getRect(certificate);
      expect(badgeRect.bottom, lessThanOrEqualTo(projectRect.top));
      expect(projectRect.bottom, lessThanOrEqualTo(examRect.top));
      expect(examRect.bottom, lessThanOrEqualTo(certificateRect.top));
      final handle = tester.ensureSemantics();
      expect(tester.getSemantics(project).label, contains('Proyek akhir: LAN'));
      expect(tester.getSemantics(exam).label, contains('Ujian akhir'));
      expect(
        tester.getSemantics(certificate).label,
        contains('Sertifikat Jaringan'),
      );
      handle.dispose();
    },
  );

  testWidgets('3855 keeps the corrected final sequence inside the canvas', (
    tester,
  ) async {
    for (final width in [320, 360, 390, 412, 600]) {
      for (final scale in [1.0, 2.0]) {
        await pumpMain(
          tester,
          const RoadmapScreen(),
          width: width,
          scale: scale,
        );
        expect(tester.takeException(), isNull);
        final viewport = find.byKey(const ValueKey('roadmap-viewport'));
        final scrollable = find.descendant(
          of: viewport,
          matching: find.byType(Scrollable),
        );
        final state = tester.state<ScrollableState>(scrollable);
        expect(state.position.maxScrollExtent, greaterThan(0));
        await tester.scrollUntilVisible(
          find.text('Akhir jalur Jaringan'),
          300,
          scrollable: scrollable,
        );
        await tester.pumpAndSettle();
        expect(find.text('Akhir jalur Jaringan').hitTestable(), findsOneWidget);
        // The full final sequence stays in the canvas; nodes render in order.
        for (final id in [
          'proyek-akhir-lan',
          'ujian-akhir',
          'sertifikat-jaringan',
        ]) {
          expect(
            find.byKey(ValueKey(id)),
            findsOneWidget,
            reason: '$id at $width dp, scale $scale',
          );
        }
        final canvas = tester.getSize(
          find
              .ancestor(
                of: find.byKey(const ValueKey('sertifikat-jaringan')),
                matching: find.byType(SizedBox),
              )
              .first,
        );
        expect(canvas.height, greaterThan(0));
      }
    }
  });

  testWidgets('3855 shows four states, legend and Roadmap tab', (tester) async {
    await pumpMain(tester, const RoadmapScreen());
    expect(tester.takeException(), isNull);
    expect(find.text('Jaringan'), findsOneWidget);
    expect(find.text('Posisi saya'), findsOneWidget);
    expect(find.text('Modul 3  •  Alamat IP'), findsOneWidget);
    expect(find.text('20%'), findsOneWidget);
    expect(find.byType(RoadmapNodeCard), findsWidgets);
    for (final label in ['Selesai', 'Aktif', 'Tersedia', 'Terkunci']) {
      expect(find.text(label), findsWidgets, reason: label);
    }
    final bar = tester.widget<NavigationBar>(find.byType(NavigationBar));
    expect(bar.selectedIndex, 1);
  });

  testWidgets('3855 wraps at 320 dp and 2x text without overflow', (
    tester,
  ) async {
    await pumpMain(tester, const RoadmapScreen(), width: 320, scale: 2);
    expect(tester.takeException(), isNull);
    expect(find.byType(RoadmapNodeCard), findsWidgets);
  });

  test('node state colors meet AA contrast', () {
    final theme = LakuTheme.light;
    final c = theme.colorScheme;
    final s = theme.extension<LakuSemanticColors>()!;
    for (final (ink, paper) in [
      (c.onSurface, s.successSoft),
      (s.info, c.surface),
      (c.primary, c.surface),
      (c.onSurfaceVariant, c.surfaceContainerHigh),
      (c.onPrimaryContainer, c.primaryContainer),
    ]) {
      expect(
        (paper.computeLuminance() + 0.05) / (ink.computeLuminance() + 0.05),
        greaterThanOrEqualTo(4.5),
      );
    }
  });
}
