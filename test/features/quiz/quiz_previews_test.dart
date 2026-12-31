import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/dev/preview/preview_registry.dart';
import 'package:laku/features/learning/widgets/learning_diagrams.dart';
import 'package:laku/shared/widgets/preview_button.dart';

import '../../main_test_support.dart';

Future<void> _open(
  WidgetTester tester,
  String id, {
  int width = 390,
  double scale = 1,
}) {
  final entry = createPreviewRegistry().categories
      .expand((c) => c.entries)
      .singleWhere((e) => e.id == id);
  return pumpMain(
    tester,
    Builder(builder: entry.builder),
    width: width,
    scale: scale,
  );
}

void _inert(WidgetTester tester, String label, {bool? selected}) {
  final node = tester.getSemantics(find.bySemanticsLabel(label));
  expect(
    node,
    isSemantics(
      isButton: true,
      hasEnabledState: true,
      isEnabled: false,
      isSelected: selected,
      isFocusable: false,
      hasTapAction: false,
    ),
  );
  expect(node.rect.shortestSide, greaterThanOrEqualTo(48), reason: label);
}

void main() {
  setUpAll(loadMainFonts);
  const controls = {
    '5878': ['Mulai kuis', 'Pelajari materi lagi'],
    '3867': ['Sebelumnya', 'Berikutnya', 'Kirim jawaban'],
    '5950': ['Kirim kuis', 'Kembali ke soal'],
    '6174': ['Buka materi IP privat dan publik', 'Sebelumnya', 'Berikutnya'],
    '6072': ['Selesaikan Kompetensi', 'Lihat pembahasan'],
    '6118': ['Ulangi kuis', 'Pelajari materi lagi'],
    '6553': ['Lanjut belajar', 'Kembali ke roadmap'],
  };
  for (final id in controls.keys) {
    testWidgets('$id controls are labelled, disabled and skipped by Tab', (
      tester,
    ) async {
      await _open(tester, id);
      _inert(tester, 'Kembali');
      for (final label in controls[id]!) {
        _inert(tester, label);
      }
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pumpAndSettle();
      for (final element in find.bySubtype<ButtonStyleButton>().evaluate()) {
        expect((element.widget as ButtonStyleButton).enabled, isFalse);
      }
      // A scroll view may take Tab focus. Inspect the button's own subtree.
      for (final label in controls[id]!) {
        expect(
          Focus.of(tester.element(find.text(label))).hasFocus,
          isFalse,
          reason: label,
        );
        _inert(tester, label);
      }
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    });
    for (final width in mainWidths) {
      for (final scale in [1.0, 1.3, 1.5, 2.0]) {
        testWidgets('$id fits and scrolls at $width/$scale', (tester) async {
          await _open(tester, id, width: width, scale: scale);
          expect(tester.takeException(), isNull);
          for (final paragraph in tester.renderObjectList<RenderParagraph>(
            find.byType(RichText),
          )) {
            expect(
              paragraph.didExceedMaxLines,
              isFalse,
              reason: paragraph.text.toPlainText(),
            );
            final rect = paragraph.localToGlobal(Offset.zero) & paragraph.size;
            expect(rect.left, greaterThanOrEqualTo(-.01));
            expect(rect.right, lessThanOrEqualTo(width + .01));
          }
          if (id == '5950') {
            final grid = [
              for (var i = 1; i <= 20; i++)
                tester.getRect(find.text('$i').last),
            ];
            for (var i = 1; i < grid.length; i++) {
              expect(grid[i].overlaps(grid[i - 1]), isFalse);
              expect(grid[i].top, greaterThanOrEqualTo(grid[i - 1].top));
            }
            expect(
              grid.where((r) => r.top == grid.first.top).length,
              scale == 1 ? 5 : lessThanOrEqualTo(5),
            );
          }
          if (id == '3867' && (width == 320 || scale >= 1.5)) {
            expect(
              find.ancestor(
                of: find.text('Kirim jawaban'),
                matching: find.byType(SingleChildScrollView),
              ),
              findsOneWidget,
            );
          }
          for (final label in [
            if (id == '6174') 'Mengapa 192.168.1.10 benar?',
            if (id == '5950') 'Soal aktif',
            ...controls[id]!,
          ]) {
            final target = find.text(label);
            await tester.ensureVisible(target);
            await tester.pumpAndSettle();
            expect(target.hitTestable(), findsOneWidget, reason: label);
          }
          for (final button in tester.widgetList<PreviewButton>(
            find.byType(PreviewButton),
          )) {
            expect(button.disabled, isFalse);
          }
          for (final element
              in find.bySubtype<ButtonStyleButton>().evaluate()) {
            expect(element.size!.shortestSide, greaterThanOrEqualTo(48));
          }
          expect(tester.takeException(), isNull);
        });
      }
    }
  }

  testWidgets('5878 shows unlocked quiz, diagram, estimate and threshold', (
    tester,
  ) async {
    await _open(tester, '5878');
    expect(find.byType(LocalNetworkDiagram), findsOneWidget);
    for (final text in [
      'Kuis IP Address',
      '20 soal',
      '80%',
      'Estimasi 15 menit',
      'Uji Pemahaman selesai • Kuis terbuka',
    ]) {
      expect(find.text(text), findsOneWidget);
    }
    expect(find.bySemanticsLabel(RegExp('Diagram router')), findsOneWidget);
    expect(find.byIcon(Icons.timer), findsNothing);
    expect(find.widgetWithText(FilledButton, 'Mulai kuis'), findsOneWidget);
    expect(
      find.widgetWithText(OutlinedButton, 'Pelajari materi lagi'),
      findsOneWidget,
    );
  });

  testWidgets('5950 numbered states, legend and totals agree', (tester) async {
    await _open(tester, '5950');
    for (final text in [
      '17 dari 20',
      'Sudah dijawab',
      'Terjawab',
      'Ditandai',
      'Soal aktif',
    ]) {
      expect(find.text(text), findsOneWidget);
    }
    expect(find.text('Belum dijawab'), findsNWidgets(2));
    expect(find.textContaining('3 soal masih kosong'), findsOneWidget);
    const special = {
      5: 'ditandai, belum dijawab',
      8: 'ditandai, terjawab',
      13: 'belum dijawab',
      16: 'ditandai, terjawab',
      19: 'belum dijawab',
      20: 'aktif, terjawab',
    };
    for (var i = 1; i <= 20; i++) {
      _inert(tester, 'Soal $i, ${special[i] ?? 'terjawab'}', selected: i == 20);
    }
    expect(find.byIcon(Icons.flag), findsNWidgets(4));
    expect(find.byIcon(Icons.check), findsNWidgets(15));
    await tester.tap(find.text('2'));
    await tester.pumpAndSettle();
    _inert(tester, 'Soal 20, aktif, terjawab', selected: true);
  });

  testWidgets('6174 identifies both answers and the selected filter', (
    tester,
  ) async {
    await _open(tester, '6174');
    expect(find.text('85/100'), findsOneWidget);
    expect(find.text('Soal 2 dari 20'), findsOneWidget);
    expect(find.text('Manakah alamat IPv4 privat yang valid?'), findsOneWidget);
    expect(find.bySemanticsLabel('Jawabanmu • Salah: 8.8.8.8'), findsOneWidget);
    expect(
      find.bySemanticsLabel('Jawaban benar: 192.168.1.10'),
      findsOneWidget,
    );
    expect(find.byIcon(Icons.close), findsOneWidget);
    expect(find.byIcon(Icons.check), findsNWidgets(2));
    expect(find.textContaining('192.168.0.0/16'), findsOneWidget);
    await tester.tap(find.text('Salah'));
    await tester.pumpAndSettle();
    for (final label in ['Semua', 'Benar', 'Salah']) {
      _inert(tester, label, selected: label == 'Semua');
    }
  });

  testWidgets('only a pass exposes explanation access', (tester) async {
    await _open(tester, '6072');
    _inert(tester, 'Lihat pembahasan');
    expect(find.bySemanticsLabel('Nilai 85 dari 100'), findsOneWidget);
    await _open(tester, '6118');
    expect(find.bySemanticsLabel('Nilai 60 dari 100'), findsOneWidget);
    final restricted = RegExp(
      r'pembahasan|penjelasan|jawaban benar|kunci jawaban|8\.8\.8\.8|192\.168|selesaikan kompetensi',
      caseSensitive: false,
    );
    expect(
      find.bySemanticsLabel(restricted, skipOffstage: false),
      findsNothing,
    );
    expect(find.textContaining(restricted, skipOffstage: false), findsNothing);
    expect(
      tester
          .widgetList<PreviewButton>(find.byType(PreviewButton))
          .map((b) => b.label),
      controls['6118'],
    );
  });
}
