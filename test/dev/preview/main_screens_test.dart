import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/app/main_scaffold.dart';
import 'package:laku/core/theme/laku_theme.dart';
import 'package:laku/dev/preview/preview_gallery_app.dart';
import 'package:laku/dev/preview/preview_registry.dart';

import '../../main_test_support.dart';

void main() {
  setUpAll(loadMainFonts);
  final entries = createPreviewRegistry().categories
      .singleWhere((c) => c.id == 'main')
      .entries;
  const screens = [
    ('7974', MainDestination.home, 'Halo, Dinda!', 'Robotika'),
    (
      '3849',
      MainDestination.roadmap,
      'Jelajahi bidang',
      'Coba tes minat dan bakat',
    ),
    ('8473', MainDestination.forum, 'Raka Pratama', '7'),
    (
      '8522',
      MainDestination.project,
      'Tantangan',
      'Konfigurasi Keamanan Sistem',
    ),
    ('8568', MainDestination.profile, 'Dinda Ayu', 'Tes Minat dan Bakat'),
  ];
  test('main text and foreground pairs meet AA contrast', () {
    final c = LakuTheme.light.colorScheme;
    for (final (ink, background) in [
      (c.onSurface, c.surfaceContainerLow),
      (c.onSurfaceVariant, c.surfaceContainerLow),
      (c.onPrimaryContainer, c.primaryContainer),
      (c.onSurface, c.primaryContainer),
      (c.primary, LakuTheme.light.scaffoldBackgroundColor),
      (c.onPrimary, c.primary),
      (c.onTertiaryContainer, c.tertiaryContainer),
    ]) {
      final a = ink.computeLuminance() + .05;
      final b = background.computeLuminance() + .05;
      expect(a > b ? a / b : b / a, greaterThanOrEqualTo(4.5));
    }
  });
  test('main previews follow navigation order', () {
    expect(entries.map((e) => e.id), screens.map((s) => s.$1));
  });
  for (final (id, destination, title, last) in screens) {
    final preview = Builder(
      builder: entries.singleWhere((e) => e.id == id).builder,
    );
    testWidgets('$id opens lazily from the scrolled gallery and returns', (
      tester,
    ) async {
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = const Size(320, 568);
      addTearDown(tester.view.reset);
      await tester.pumpWidget(const PreviewGalleryApp());
      final scaffold = find.byType(MainScaffold, skipOffstage: false);
      expect(scaffold, findsNothing);
      final entry = find.text('ID: $id');
      await tester.scrollUntilVisible(entry, 120);
      await tester.pumpAndSettle();
      await tester.tap(entry);
      await tester.pumpAndSettle();
      expect(tester.widget<MainScaffold>(scaffold).destination, destination);
      expect(find.text(title), findsOneWidget);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(scaffold, findsNothing);
      expect(entry.hitTestable(), findsOneWidget);
    });
    for (final width in mainWidths) {
      for (final scale in [1.0, 2.0]) {
        testWidgets('$id at $width x$scale reaches $last', (tester) async {
          await pumpMain(tester, preview, width: width, scale: scale);
          expect(tester.takeException(), isNull);
          expect(find.text(title), findsOneWidget);
          await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
          await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
          await tester.dragFrom(Offset(width * .6, 70), const Offset(0, -4500));
          await tester.pumpAndSettle();
          if (id == '8473') {
            final fab = tester.getRect(find.byType(FloatingActionButton));
            expect(fab.size, const Size.square(56));
            expect(tester.getRect(find.text(last)).bottom, lessThan(fab.top));
            if (width == 390 && scale == 1) {
              final rows = [
                'Semua',
                'Troubleshooting',
                'Jaringan',
                'Keamanan Siber',
                'IoT',
                'Robotika',
              ].map((s) => tester.getCenter(find.text(s)).dy).toSet();
              expect(rows.length, 2);
            }
          }
          await tester.pumpAndSettle();
          final end = tester.getRect(find.text(last));
          expect(end.top, greaterThanOrEqualTo(24));
          expect(
            end.bottom,
            lessThan(
              tester.view.physicalSize.height - (width < 600 ? 104 : 24),
            ),
          );
          expect(tester.takeException(), isNull);
        });
      }
    }
  }
  testWidgets('8568 displays statistics and six menu rows', (tester) async {
    await pumpMain(tester, Builder(builder: entries[4].builder));
    for (final label in [
      '7',
      'Hari beruntun',
      '840',
      'XP',
      '0',
      'Portofolio',
      'CV Builder',
      'Roadmap Saya',
      'Riwayat Belajar',
      'Tes Minat dan Bakat',
    ]) {
      expect(find.text(label), findsOneWidget);
    }
    expect(find.text('Sertifikat'), findsNWidgets(2));
    expect(tester.getSize(find.byType(OutlinedButton)), const Size(108, 48));
  });
  testWidgets('3849 keeps the search label inside the 64 dp field', (
    tester,
  ) async {
    await pumpMain(tester, Builder(builder: entries[1].builder));
    final field = tester.getRect(find.byType(TextField));
    expect(field.height, 64);
    expect(tester.getRect(find.text('Cari bidang')).top, field.top + 10);
    expect(find.bySemanticsLabel(RegExp('Cari bidang')), findsOneWidget);
  });
  testWidgets('8522 shows one available alternative and four locks', (
    tester,
  ) async {
    await pumpMain(tester, Builder(builder: entries[3].builder));
    expect(
      find.text('Selesaikan seluruh kompetensi Jaringan.'),
      findsOneWidget,
    );
    expect(find.byIcon(Icons.lock_outline), findsNWidgets(4));
    expect(find.text('Troubleshooting · Pemula · Tersedia'), findsOneWidget);
    expect(tester.getTopLeft(find.text('Tantangan lainnya')).dy, 392);
  });
  testWidgets('3849 focus and final action clear a short keyboard viewport', (
    tester,
  ) async {
    await pumpMain(
      tester,
      Builder(builder: entries[1].builder),
      width: 320,
      scale: 2,
    );
    final field = find.byType(TextField);
    await tester.tap(field);
    tester.view
      ..padding = const FakeViewPadding(top: 24)
      ..viewInsets = const FakeViewPadding(bottom: 280);
    await tester.pumpAndSettle();
    expect(
      tester.widget<EditableText>(find.byType(EditableText)).focusNode.hasFocus,
      isTrue,
    );
    expect(tester.getRect(field).bottom, lessThanOrEqualTo(288));
    await tester.dragFrom(const Offset(20, 250), const Offset(0, -4000));
    await tester.pumpAndSettle();
    expect(
      tester.getRect(find.text('Coba tes minat dan bakat')).bottom,
      lessThan(288),
    );
    expect(tester.takeException(), isNull);
  });
  testWidgets('7974 has a 358 x 224 continue card and 52 dp rows', (
    tester,
  ) async {
    await pumpMain(tester, Builder(builder: entries.first.builder));
    expect(tester.getSize(find.byType(FilledButton)), const Size(318, 48));
    expect(tester.getTopLeft(find.byType(FilledButton)), const Offset(36, 332));
    expect(
      tester
          .widget<LinearProgressIndicator>(find.byType(LinearProgressIndicator))
          .value,
      .2,
    );
    expect(
      tester.getCenter(find.text('Robotika')).dy -
          tester.getCenter(find.text('Keamanan Siber')).dy,
      156,
    );
  });
}
