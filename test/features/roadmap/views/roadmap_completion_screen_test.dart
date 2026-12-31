import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/features/roadmap/views/roadmap_completion_screen.dart';
import 'package:laku/shared/widgets/preview_button.dart';

import '../../../main_test_support.dart';

void main() {
  setUpAll(loadMainFonts);

  testWidgets('7560 keeps completion separate from exam and certification', (
    tester,
  ) async {
    await pumpMain(tester, const RoadmapCompletionScreen());
    for (final copy in [
      'Roadmap Jaringan',
      'Jaringan',
      '10 dari 10 kompetensi wajib selesai',
      'Evaluasi roadmap',
      'Project Challenge: Terbuka',
      'Seluruh kompetensi telah selesai. Saatnya menerapkan kemampuanmu melalui proyek.',
      'Tahap berikutnya',
      'Kirim proyekmu. Setelah admin menyetujuinya, verifikasi email untuk membuka ujian akhir.',
      'Ujian Akhir • Menunggu persetujuan proyek',
      'Sertifikat • Menunggu kelulusan ujian akhir',
    ]) {
      expect(find.text(copy), findsOneWidget);
    }
    expect(find.byIcon(Icons.lock_outline), findsNWidgets(2));
    expect(find.byType(NavigationBar), findsNothing);
    expect(find.byType(NavigationRail), findsNothing);
    expect(find.text('30% • 3 dari 10'), findsNothing);
    final semantics = tester.ensureSemantics();
    expect(find.bySemanticsLabel('Progres kompetensi wajib'), findsOneWidget);
    expect(
      tester
          .getSemantics(find.bySemanticsLabel('Progres kompetensi wajib'))
          .value,
      '100',
    );
    for (final label in [
      'Mulai Tantangan Proyek',
      'Kembali ke roadmap interaktif',
    ]) {
      final finder = find.bySemanticsLabel(label);
      await tester.ensureVisible(finder);
      final node = tester.getSemantics(finder);
      expect(node.flagsCollection.isButton, isTrue);
      expect(node.flagsCollection.isEnabled, ui.Tristate.isFalse);
      expect(node.getSemanticsData().hasAction(SemanticsAction.tap), isFalse);
      await tester.tap(finder, warnIfMissed: false);
      await tester.pumpAndSettle();
      expect(find.byType(RoadmapCompletionScreen), findsOneWidget);
    }
    semantics.dispose();
  });

  for (final width in mainWidths) {
    for (final scale in [1.0, 1.3, 1.5, 2.0]) {
      testWidgets('7560 wraps and reaches last action at $width x$scale', (
        tester,
      ) async {
        await pumpMain(
          tester,
          const RoadmapCompletionScreen(),
          width: width,
          scale: scale,
        );
        expect(tester.takeException(), isNull);
        final last = find.text('Kembali ke roadmap interaktif');
        await tester.ensureVisible(last);
        await tester.pumpAndSettle();
        expect(last.hitTestable(), findsOneWidget);
        final bounds = tester.getRect(last);
        expect(bounds.left, greaterThanOrEqualTo(0));
        expect(bounds.right, lessThanOrEqualTo(width));
        expect(
          bounds.bottom,
          lessThanOrEqualTo(tester.view.physicalSize.height - 24),
        );
        expect(tester.takeException(), isNull);
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        for (final button in tester.widgetList<PreviewButton>(
          find.byType(PreviewButton),
        )) {
          expect(
            button.disabled,
            isFalse,
          ); // Visual availability, not functional interaction.
        }
      });
    }
  }

  testWidgets('7560 reference render and action positions', (tester) async {
    await pumpMain(
      tester,
      const RepaintBoundary(
        key: ValueKey('capture'),
        child: RoadmapCompletionScreen(),
      ),
    );
    expect(tester.getTopLeft(find.text('Jaringan')).dy, 110);
    const output = String.fromEnvironment('B06_RENDER_DIR');
    if (output.isNotEmpty) {
      final boundary = tester.renderObject<RenderRepaintBoundary>(
        find.byKey(const ValueKey('capture')),
      );
      await tester.runAsync(() async {
        final image = await boundary.toImage();
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        await Directory(output).create(recursive: true);
        await File('$output/7560.png')
            .writeAsBytes(bytes!.buffer.asUint8List());
        image.dispose();
      });
    }
  });
}
