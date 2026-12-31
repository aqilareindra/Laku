import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/core/theme/laku_colors.dart';
import 'package:laku/core/theme/laku_theme.dart';
import 'package:laku/features/exam/views/exam_result_screen.dart';
import 'package:laku/features/exam/views/exam_review_screen.dart';
import 'package:laku/features/exam/views/exam_screens.dart';
import 'package:laku/shared/widgets/preview_button.dart';
import 'package:laku/shared/widgets/question_review.dart';

import '../../main_test_support.dart';

void main() {
  setUpAll(() async {
    await loadMainFonts();
    await (FontLoader(
      'MaterialIcons',
    )..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'))).load();
  });
  test('exam text and status icon contrast is at least 4.5:1', () {
    final theme = LakuTheme.light;
    final c = theme.colorScheme;
    final s = theme.extension<LakuSemanticColors>()!;
    final bg = theme.scaffoldBackgroundColor;
    for (final (ink, paper) in [
      (c.onSurface, bg),
      (c.onSurfaceVariant, bg),
      (c.primary, bg),
      (s.success, bg),
      (c.onSurface, c.surfaceContainerLow),
      (c.primaryContainer, c.onPrimaryContainer),
      (c.onPrimary, c.onPrimaryContainer),
      (s.disabled, c.surfaceContainerHigh),
      (c.primary, c.surfaceContainerLow),
      (c.onSurface, c.surface),
      (c.primary, c.surface),
      (c.onPrimaryContainer, c.primaryContainer),
      (c.onPrimary, c.primary),
      (c.onSurfaceVariant, c.surface),
      (c.onSurfaceVariant, c.surfaceContainerLow),
      (s.warning, c.surfaceContainerLow),
      (s.warning, s.warningSoft),
      (s.warning, bg),
      (c.onSurface, s.warningSoft),
      (c.onSurface, c.primaryContainer),
      (c.primary, c.primaryContainer),
      (s.success, s.successSoft),
      (c.primary, c.surfaceContainerHigh),
      (s.warning, c.surfaceContainerHigh),
    ]) {
      final a = ink.computeLuminance() + .05;
      final b = paper.computeLuminance() + .05;
      expect(
        a > b ? a / b : b / a,
        greaterThanOrEqualTo(4.5),
        reason: '$ink on $paper',
      );
    }
  });
  for (final (id, screen, tail) in const [
    ('6607', ExamIntroductionScreen(), 'Mulai ujian'),
    ('6677', ExamQuestionScreen(), 'Periksa dan akhiri ujian'),
    ('6730', ExamReviewScreen(), 'Lanjutkan ujian'),
    (
      '6936',
      ExamResultScreen(variant: ExamResultVariant.passed),
      'Kembali ke roadmap',
    ),
    (
      '6997',
      ExamResultScreen(variant: ExamResultVariant.failed),
      'Tinjau roadmap',
    ),
  ]) {
    for (final width in [...mainWidths, 384]) {
      testWidgets('$id responsive and inert at $width dp', (tester) async {
        addTearDown(() => tester.binding.setSurfaceSize(null));
        final height = width == 320 || width == 600
            ? 568.0
            : width == 384
            ? 853.0
            : 844.0;
        await tester.binding.setSurfaceSize(Size(width.toDouble(), height));
        for (final scale in [1.0, 1.3, 1.5, 2.0]) {
          await pumpExam(tester, screen, scale: scale);
          final leading = find.bySemanticsLabel(
            id == '6677' ? 'Keluar dari ujian' : 'Kembali',
          );
          await verifyInert(tester, leading);
          if (id == '6677') {
            expect(find.text('Soal 24 dari 40'), findsOneWidget);
            expect(
              find.text(
                'Berapa alamat broadcast untuk subnet yang memuat host 10.24.8.70/26?',
              ),
              findsOneWidget,
            );
            expect(find.byIcon(Icons.radio_button_unchecked), findsNWidgets(4));
            for (final icon in tester.widgetList<Icon>(
              find.byIcon(Icons.radio_button_unchecked),
            )) {
              expect(icon.color, LakuTheme.light.colorScheme.onSurfaceVariant);
            }
            final progress = tester.widget<LinearProgressIndicator>(
              find.byType(LinearProgressIndicator),
            );
            expect(progress.value, .6);
            expect(progress.semanticsValue, '60%');
            expect(
              find.bySemanticsLabel('Sisa waktu 42 menit 18 detik'),
              findsOneWidget,
            );
            expect(find.text('42:18').hitTestable(), findsOneWidget);
            for (final option in [
              '10.24.8.63',
              '10.24.8.95',
              '10.24.8.127',
              '10.24.8.255',
            ]) {
              final choice = find.bySemanticsLabel(option);
              await tester.ensureVisible(choice);
              await tester.pump();
              final node = tester.getSemantics(choice);
              expect(node.flagsCollection.isChecked, ui.CheckedState.isFalse);
              expect(node.flagsCollection.isSelected, ui.Tristate.isFalse);
              expect(node.flagsCollection.isInMutuallyExclusiveGroup, isTrue);
              await verifyInert(tester, choice);
              expect(
                tester.getSemantics(choice).flagsCollection.isChecked,
                ui.CheckedState.isFalse,
              );
              expect(find.text('42:18').hitTestable(), findsOneWidget);
            }
          } else if (id == '6730') {
            await verifyReview(tester, checkAll: width == 390 && scale == 1);
          } else if (id == '6936' || id == '6997') {
            verifyResult(tester, passed: id == '6936');
          } else {
            expect(find.byIcon(Icons.check), findsNWidgets(3));
            expect(find.text('10 dari 10 selesai'), findsOneWidget);
            final prerequisites = find.text(
              'Proyek disetujui • Email terverifikasi',
            );
            expect(prerequisites, findsOneWidget);
            await tester.ensureVisible(prerequisites);
            await tester.pump();
            expect(prerequisites.hitTestable(), findsOneWidget);
            expect(find.text('40 soal'), findsOneWidget);
            expect(find.text('60 menit'), findsOneWidget);
            expect(find.text('80%'), findsOneWidget);
            final agreement = find.bySemanticsLabel(
              'Persetujuan ketentuan ujian',
            );
            await tester.ensureVisible(agreement);
            await tester.pump();
            final node = tester.getSemantics(agreement);
            expect(
              tester.getSize(agreement).shortestSide,
              greaterThanOrEqualTo(48),
            );
            expect(node.flagsCollection.isChecked, ui.CheckedState.isFalse);
            expect(node.flagsCollection.isEnabled, ui.Tristate.isFalse);
            expect(
              node.getSemanticsData().hasAction(SemanticsAction.tap),
              isFalse,
            );
            await tester.tap(agreement);
            await tester.pump();
            expect(
              tester.getSemantics(agreement).flagsCollection.isChecked,
              ui.CheckedState.isFalse,
            );
          }
          final buttons = tester
              .widgetList<PreviewButton>(find.byType(PreviewButton))
              .toList();
          expect(buttons.last.label, tail);
          for (final button in buttons) {
            await tester.ensureVisible(find.byWidget(button));
            await tester.pump();
            await verifyInert(tester, find.bySemanticsLabel(button.label));
          }
          await tester.pump(const Duration(minutes: 1));
          expect(find.text(tail).hitTestable(), findsOneWidget);
          if (id == '6677') {
            expect(find.text('42:18').hitTestable(), findsOneWidget);
          } else if (id == '6730') {
            expect(find.text('06:42').hitTestable(), findsOneWidget);
          }
          expect(find.textContaining('pembahasan'), findsNothing);
          expect(tester.takeException(), isNull);
        }
      });
    }
    final capture = Platform.environment['LAKU_EXAM_CAPTURE'];
    if (capture != null) {
      testWidgets('capture $id at 390x844', (tester) async {
        await tester.binding.setSurfaceSize(const Size(390, 844));
        addTearDown(() => tester.binding.setSurfaceSize(null));
        final key = GlobalKey();
        await pumpExam(tester, RepaintBoundary(key: key, child: screen));
        await tester.runAsync(() async {
          final boundary =
              key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
          final image = await boundary.toImage();
          final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
          await File('$capture/$id.png')
              .writeAsBytes(bytes!.buffer.asUint8List());
          image.dispose();
        });
      });
    }
  }
}

void verifyResult(WidgetTester tester, {required bool passed}) {
  final score = passed ? 90 : 70;
  expect(find.bySemanticsLabel('Nilai $score dari 100'), findsOneWidget);
  expect(
    tester
        .widget<CircularProgressIndicator>(
          find.byType(CircularProgressIndicator),
        )
        .value,
    score / 100,
  );
  expect(
    find.text(passed ? 'Ujian akhir\nlulus' : 'Ujian akhir\nbelum lulus'),
    findsOneWidget,
  );
  expect(
    find.text(passed ? 'Ambang lulus: 80' : 'Nilai minimum: 80'),
    findsOneWidget,
  );
  expect(find.text('Ringkasan ujian • 40 soal'), findsOneWidget);
  expect(
    find.text(
      passed
          ? '36 benar  /  4 salah\nNilai minimum 80'
          : '28 benar  /  12 salah atau kosong\nNilai minimum 80',
    ),
    findsOneWidget,
  );
  final values = passed ? [10, 9, 8, 9] : [8, 6, 7, 7];
  const labels = [
    'Dasar Jaringan',
    'IP Address dan Subnetting',
    'Protokol Jaringan',
    'Routing dan troubleshooting',
  ];
  for (var i = 0; i < labels.length; i++) {
    expect(
      find.bySemanticsLabel('${labels[i]}, ${values[i]} dari 10'),
      findsOneWidget,
    );
  }
  final bars = tester.widgetList<LinearProgressIndicator>(
    find.byType(LinearProgressIndicator),
  );
  expect(bars.map((bar) => bar.value), values.map((v) => v / 10));
  for (final text in [
    'Sertifikat sudah terbit',
    'Lihat Sertifikat',
    '+500 XP',
  ]) {
    expect(find.text(text), passed ? findsOneWidget : findsNothing);
  }
  for (final text in [
    'Prioritas belajar ulang',
    'IP Address dan Subnetting, Protokol Jaringan, serta Routing dan troubleshooting.',
    'Ulangi ujian',
  ]) {
    expect(find.text(text), passed ? findsNothing : findsOneWidget);
  }
  expect(find.byType(PreviewButton), findsNWidgets(2));
  expect(
    find.textContaining(
      RegExp('pembahasan|kunci jawaban|10[.]24[.]8[.]', caseSensitive: false),
    ),
    findsNothing,
  );
}

Future<void> verifyReview(WidgetTester tester, {required bool checkAll}) async {
  expect(find.text('Total 40 soal'), findsOneWidget);
  expect(find.bySemanticsLabel('Sisa waktu 6 menit 42 detik'), findsOneWidget);
  expect(
    find.text('4 soal kosong dihitung salah jika dikirim.'),
    findsOneWidget,
  );
  final summaries = tester.widgetList<ReviewSummary>(
    find.byType(ReviewSummary),
  );
  expect(summaries.map((s) => (s.value, s.label)), [
    ('36', 'Dijawab'),
    ('4', 'Kosong'),
    ('5', 'Ditandai'),
  ]);
  const empty = {9, 19, 27, 39};
  const flagged = {9, 12, 24, 33, 38};
  expect(find.bySemanticsLabel(RegExp(r'^Soal \d+, ')), findsNWidgets(40));
  for (var n = 1; n <= 40; n++) {
    final state = empty.contains(n) ? 'belum dijawab' : 'terjawab';
    final prefix = flagged.contains(n)
        ? 'ditandai, '
        : n == 40
        ? 'aktif, '
        : '';
    final cell = find.bySemanticsLabel('Soal $n, $prefix$state');
    expect(tester.getSize(cell).shortestSide, greaterThanOrEqualTo(48));
    if (!checkAll && n < 34) continue;
    await tester.ensureVisible(cell);
    await tester.pump();
    final selected = tester.getSemantics(cell).flagsCollection.isSelected;
    expect(selected, n == 40 ? ui.Tristate.isTrue : ui.Tristate.isFalse);
    await verifyInert(tester, cell);
    expect(find.text('06:42').hitTestable(), findsOneWidget);
  }
  expect(find.byIcon(Icons.flag), findsNWidgets(6));
  expect(find.byIcon(Icons.radio_button_checked), findsNWidgets(2));
  expect(find.byIcon(Icons.radio_button_unchecked), findsNWidgets(2));
}

Future<void> verifyInert(WidgetTester tester, Finder target) async {
  expect(target.hitTestable(), findsOneWidget);
  expect(tester.getSize(target).shortestSide, greaterThanOrEqualTo(48));
  final node = tester.getSemantics(target);
  expect(node.flagsCollection.isEnabled, ui.Tristate.isFalse);
  expect(node.getSemanticsData().hasAction(SemanticsAction.tap), isFalse);
  await tester.tap(target);
  await tester.pump();
  expect(target, findsOneWidget);
}

Future<void> pumpExam(
  WidgetTester tester,
  Widget screen, {
  double scale = 1,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: LakuTheme.light,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(
          textScaler: TextScaler.linear(scale),
          padding: const EdgeInsets.symmetric(vertical: 24),
          viewPadding: const EdgeInsets.symmetric(vertical: 24),
        ),
        child: child!,
      ),
      home: KeyedSubtree(key: ValueKey(scale), child: screen),
    ),
  );
  await tester.pumpAndSettle();
}
