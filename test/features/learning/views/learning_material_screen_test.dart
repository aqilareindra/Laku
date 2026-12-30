import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/features/learning/views/learning_material_screen.dart';
import 'package:laku/features/learning/widgets/learning_diagrams.dart';
import 'package:laku/shared/widgets/preview_button.dart';

import '../../../main_test_support.dart';

void main() {
  setUpAll(loadMainFonts);

  testWidgets('3861 renders the IPv4 article and disabled quiz', (
    tester,
  ) async {
    await pumpMain(
      tester,
      const LearningMaterialScreen(
        variant: LearningMaterialVariant.readingIpv4,
      ),
    );
    expect(tester.takeException(), isNull);
    expect(find.text('Materi 2 dari 3'), findsOneWidget);
    expect(find.text('Membaca alamat IPv4'), findsOneWidget);
    expect(find.text('60%'), findsOneWidget);
    expect(find.byType(Ipv4OctetsDiagram), findsOneWidget);
    expect(find.text('Berapa nilai satu oktet?'), findsOneWidget);
    expect(find.text('Mulai Kuis'), findsOneWidget);
    final quiz = tester.widget<PreviewButton>(
      find.ancestor(
        of: find.text('Mulai Kuis'),
        matching: find.byType(PreviewButton),
      ),
    );
    expect(quiz.disabled, isTrue);
  });

  testWidgets('3864 renders local network and active inert assessment', (
    tester,
  ) async {
    await pumpMain(
      tester,
      const LearningMaterialScreen(
        variant: LearningMaterialVariant.privatePublicIp,
      ),
    );
    expect(tester.takeException(), isNull);
    expect(find.text('Materi terakhir'), findsOneWidget);
    expect(find.text('IP privat dan publik'), findsOneWidget);
    expect(find.text('80%'), findsOneWidget);
    expect(find.byType(LocalNetworkDiagram), findsOneWidget);
    expect(find.text('192.168.1.10'), findsOneWidget);
    expect(find.text('192.168.1.11'), findsOneWidget);
    expect(find.text('Mulai Uji Pemahaman'), findsOneWidget);
    expect(find.text('Tandai Selesai'), findsOneWidget);
  });

  testWidgets('articles scroll their action row and fit 320 dp at 2x', (
    tester,
  ) async {
    for (final variant in LearningMaterialVariant.values) {
      await pumpMain(
        tester,
        LearningMaterialScreen(variant: variant),
        width: 320,
        scale: 2,
      );
      expect(tester.takeException(), isNull);
      final scroll = find.descendant(
        of: find.byKey(const ValueKey('article-scroll')),
        matching: find.byType(Scrollable),
      );
      await tester.scrollUntilVisible(
        find.text('Sebelumnya'),
        300,
        scrollable: scroll,
      );
      await tester.pumpAndSettle();
      expect(find.text('Sebelumnya').hitTestable(), findsOneWidget);
    }
  });
}
