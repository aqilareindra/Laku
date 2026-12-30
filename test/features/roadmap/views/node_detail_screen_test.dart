import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/features/roadmap/views/node_detail_screen.dart';
import 'package:laku/features/roadmap/views/roadmap_screen.dart';

import '../../../main_test_support.dart';

void main() {
  setUpAll(loadMainFonts);

  testWidgets('3858 shows the panel over the reused map', (tester) async {
    await pumpMain(tester, const NodeDetailScreen());
    expect(tester.takeException(), isNull);
    expect(find.byKey(const ValueKey('node-panel')), findsOneWidget);
    expect(find.byType(RoadmapScreen), findsOneWidget);
    for (final copy in [
      'Sedang dipelajari',
      'Alamat IP',
      '15 menit',
      '3 materi',
      'Kuis 20 soal',
      'Tujuan belajar',
      'Membaca empat oktet pada alamat IPv4.',
      'Membedakan alamat IP privat dan publik.',
      'Prasyarat',
      'Perangkat jaringan',
      'Progres materi',
      '1 dari 3 selesai',
      'Lanjut belajar',
    ]) {
      expect(find.text(copy), findsWidgets, reason: copy);
    }
  });

  testWidgets('3858 isolates the map background', (tester) async {
    await pumpMain(tester, const NodeDetailScreen());
    final handle = tester.ensureSemantics();
    final mapSemantics = find.bySemanticsLabel('Dasar jaringan, Selesai');
    expect(mapSemantics, findsNothing);
    final panelAction = find.text('Lanjut belajar').hitTestable();
    expect(panelAction, findsOneWidget);
    handle.dispose();
  });

  testWidgets('3858 single bottom inset at 320 dp and 2x text', (tester) async {
    await pumpMain(tester, const NodeDetailScreen(), width: 320, scale: 2);
    expect(tester.takeException(), isNull);
    expect(find.byKey(const ValueKey('node-panel')), findsOneWidget);
  });
}
