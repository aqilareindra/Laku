import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/features/learning/views/competency_completion_screen.dart';
import 'package:laku/shared/widgets/preview_button.dart';

import '../../../main_test_support.dart';

void main() {
  setUpAll(loadMainFonts);

  testWidgets('6553 renders completed competency, progress and XP', (
    tester,
  ) async {
    await pumpMain(tester, const CompetencyCompletionScreen());
    expect(tester.takeException(), isNull);
    expect(find.text('Kompetensi selesai'), findsOneWidget);
    expect(find.text('IP Address selesai'), findsOneWidget);
    expect(
      find.text(
        'Semua kegiatan wajib untuk kompetensi IP Address sudah selesai.',
      ),
      findsOneWidget,
    );
    expect(find.text('Materi IP Address selesai'), findsOneWidget);
    expect(find.text('Uji Pemahaman selesai'), findsOneWidget);
    expect(find.text('Kuis pilihan ganda lulus'), findsOneWidget);
    expect(find.text('+150 XP total'), findsOneWidget);
    expect(find.text('Progres roadmap'), findsOneWidget);
    expect(find.text('30% • 3 dari 10'), findsOneWidget);
    expect(find.text('Kompetensi yang baru terbuka'), findsOneWidget);
    expect(find.text('Subnetting  /  Protokol Jaringan'), findsOneWidget);
    expect(find.text('Lanjut belajar'), findsOneWidget);
    expect(find.text('Kembali ke roadmap'), findsOneWidget);
    expect(find.textContaining('sertifikat'), findsNothing);
  });

  testWidgets('6553 actions stay inert', (tester) async {
    await pumpMain(tester, const CompetencyCompletionScreen());
    final buttons = tester.widgetList<PreviewButton>(
      find.byType(PreviewButton),
    );
    expect(buttons.map((b) => b.label), [
      'Lanjut belajar',
      'Kembali ke roadmap',
    ]);
    for (final button in buttons) {
      expect(button.disabled, isFalse);
    }
    expect(
      find.byWidgetPredicate(
        (widget) => widget is ButtonStyleButton && widget.onPressed == null,
      ),
      findsNWidgets(2),
    );
    expect(find.byType(ButtonStyleButton).hitTestable(), findsNothing);
  });

  testWidgets('6553 scrolls to actions and fits 320 dp at 2x', (tester) async {
    await pumpMain(
      tester,
      const CompetencyCompletionScreen(),
      width: 320,
      scale: 2,
    );
    expect(tester.takeException(), isNull);
    final scroll = find.descendant(
      of: find.byKey(const ValueKey('completion-scroll')),
      matching: find.byType(Scrollable),
    );
    await tester.scrollUntilVisible(
      find.text('Kembali ke roadmap'),
      300,
      scrollable: scroll,
    );
    await tester.pumpAndSettle();
    expect(find.text('Kembali ke roadmap').hitTestable(), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
