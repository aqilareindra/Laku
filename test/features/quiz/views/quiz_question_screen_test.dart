import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/features/quiz/views/quiz_question_screen.dart';

import '../../../main_test_support.dart';

void main() {
  setUpAll(() async {
    await loadMainFonts();
    await (FontLoader(
      'MaterialIcons',
    )..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'))).load();
  });
  testWidgets('one static selection, no grading, accessible navigation', (
    tester,
  ) async {
    await pumpMain(tester, const QuizQuestionScreen());
    for (final ip in ['8.8.8.8', '192.168.1.10', '192.168.1.300', '1.1.1.1']) {
      final choice = find.bySemanticsLabel(ip);
      expect(
        tester.getSemantics(choice),
        isSemantics(
          isSelected: ip == '8.8.8.8',
          isChecked: ip == '8.8.8.8',
          isEnabled: false,
          hasTapAction: false,
        ),
      );
      expect(tester.getSize(choice).shortestSide, greaterThanOrEqualTo(48));
    }
    await tester.tap(find.text('192.168.1.10'));
    await tester.pumpAndSettle();
    expect(
      tester.getSemantics(find.bySemanticsLabel('8.8.8.8')),
      isSemantics(isSelected: true),
    );
    expect(
      find.bySemanticsLabel(RegExp('benar|salah', caseSensitive: false)),
      findsNothing,
    );
    expect(
      tester.getSemantics(find.bySemanticsLabel('Progres kuis')).value,
      '10%',
    );
    for (final label in [
      'Kembali',
      'Sebelumnya',
      'Berikutnya',
      'Kirim jawaban',
    ]) {
      final node = tester.getSemantics(find.bySemanticsLabel(label));
      expect(
        node,
        isSemantics(isButton: true, isEnabled: false, hasTapAction: false),
      );
      expect(node.rect.shortestSide, greaterThanOrEqualTo(48));
    }
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  });
  for (final width in mainWidths) {
    for (final scale in [1.0, 1.3, 1.5, 2.0]) {
      testWidgets('question content stays reachable at $width/$scale', (
        tester,
      ) async {
        await pumpMain(
          tester,
          const QuizQuestionScreen(),
          width: width,
          scale: scale,
        );
        expect(
          tester
              .widget<LinearProgressIndicator>(
                find.byType(LinearProgressIndicator),
              )
              .value,
          .1,
        );
        expect(find.byIcon(Icons.radio_button_checked), findsOneWidget);
        expect(
          tester.getTopLeft(find.byIcon(Icons.radio_button_checked)).dy,
          lessThan(tester.getTopLeft(find.text('192.168.1.10')).dy),
        );
        expect(find.text('8.8.8.8'), findsOneWidget);
        final action = find.widgetWithText(FilledButton, 'Kirim jawaban');
        await tester.ensureVisible(action);
        await tester.pumpAndSettle();
        expect(action.hitTestable(), findsOneWidget);
        expect(tester.widget<FilledButton>(action).onPressed, isNull);
        expect(tester.takeException(), isNull);
      });
    }
  }
  final capture = Platform.environment['LAKU_QUESTION_CAPTURE'];
  if (capture != null) {
    testWidgets('capture reference question viewport', (tester) async {
      final key = GlobalKey();
      await pumpMain(
        tester,
        RepaintBoundary(key: key, child: const QuizQuestionScreen()),
      );
      for (final label in [
        'Kuis alamat IP',
        'Soal 2 dari 20',
        'Manakah alamat IPv4 privat yang valid?',
        '8.8.8.8',
        'Satu jawaban dipilih',
        'Kirim jawaban',
      ]) {
        debugPrint('$label: ${tester.getRect(find.text(label))}');
      }
      await tester.runAsync(() async {
        final boundary =
            key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
        final image = await boundary.toImage();
        final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
        await File(capture).writeAsBytes(bytes!.buffer.asUint8List());
        image.dispose();
      });
    });
  }
}
