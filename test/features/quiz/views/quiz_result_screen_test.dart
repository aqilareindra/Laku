import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/features/quiz/views/quiz_result_screen.dart';

import '../../../main_test_support.dart';

void main() {
  setUpAll(loadMainFonts);

  for (final scenario in [
    (
      QuizResultVariant.passed,
      [
        '85',
        '17 benar  /  3 salah atau kosong',
        '+100 XP',
        'Selesaikan Kompetensi',
        'Lihat pembahasan',
      ],
      <String>[],
    ),
    (
      QuizResultVariant.failed,
      [
        '60',
        '12 benar  /  8 salah atau kosong',
        'Materi yang disarankan',
        'IP privat dan publik',
        'Latihan IPv4 dan batas nilai oktet',
        'Ulangi kuis',
        'Pelajari materi lagi',
      ],
      ['+100 XP', 'Lihat pembahasan'],
    ),
  ]) {
    for (final width in mainWidths) {
      for (final scale in [1.0, if (width == 390) 1.4, 2.0]) {
        testWidgets('${scenario.$1} $width x$scale', (tester) async {
          await pumpMain(
            tester,
            QuizResultScreen(variant: scenario.$1),
            width: width,
            scale: scale,
          );
          expect(tester.takeException(), isNull);
          for (final label in scenario.$2) {
            expect(find.text(label), findsOneWidget);
          }
          for (final label in scenario.$3) {
            expect(find.text(label), findsNothing);
          }
          expect(find.text('Hasil kuis'), findsOneWidget);
          expect(find.text('Nilai minimum 80'), findsOneWidget);
          expect(find.byType(NavigationBar), findsNothing);
          expect(find.byType(NavigationRail), findsNothing);

          for (final label in [
            scenario.$1 == QuizResultVariant.passed
                ? 'Selesaikan Kompetensi'
                : 'Ulangi kuis',
            scenario.$1 == QuizResultVariant.passed
                ? 'Lihat pembahasan'
                : 'Pelajari materi lagi',
          ]) {
            final button = find.ancestor(
              of: find.text(label),
              matching: find.byWidgetPredicate(
                (widget) => widget is ButtonStyleButton,
              ),
            );
            expect(tester.widget<ButtonStyleButton>(button).enabled, isFalse);
            expect(
              tester.getSize(button).shortestSide,
              greaterThanOrEqualTo(48),
            );
          }
          expect(find.byType(SingleChildScrollView), findsOneWidget);
        });
      }
    }
  }
}
