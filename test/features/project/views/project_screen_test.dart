import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/app/main_scaffold.dart';
import 'package:laku/features/project/views/project_screen.dart';

import '../../../main_test_support.dart';

void main() {
  setUpAll(loadMainFonts);

  testWidgets('8522 keeps the locked project presentation', (tester) async {
    await pumpMain(
      tester,
      const MainScaffold(
        destination: MainDestination.project,
        header: ProjectHeader(),
        content: ProjectScreen(),
      ),
    );
    expect(find.text('Tantangan'), findsOneWidget);
    expect(find.text('Proyek Saya'), findsOneWidget);
    expect(
      find.text('Selesaikan seluruh kompetensi Jaringan.'),
      findsOneWidget,
    );
    expect(find.text('Terkunci'), findsOneWidget);
    expect(find.byIcon(Icons.lock_outline), findsNWidgets(4));
    expect(find.text('Mulai Proyek'), findsNothing);
    expect(find.text('Troubleshooting · Pemula · Tersedia'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(
      tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex,
      MainDestination.project.index,
    );
  });

  testWidgets('8814 makes only the main challenge available', (tester) async {
    await pumpMain(
      tester,
      const MainScaffold(
        destination: MainDestination.project,
        header: ProjectHeader(),
        content: ProjectScreen(variant: ProjectVariant.available),
      ),
    );
    expect(find.text('Tantangan'), findsOneWidget);
    expect(find.text('Proyek Saya'), findsOneWidget);
    expect(find.text('Tersedia'), findsOneWidget);
    expect(find.byIcon(Icons.check_circle_outline), findsOneWidget);
    expect(find.text('Mulai Proyek'), findsOneWidget);
    expect(find.text('Selesaikan seluruh kompetensi Jaringan.'), findsNothing);
    expect(find.byIcon(Icons.lock_outline), findsNWidgets(3));
    expect(find.text('Troubleshooting · Pemula · Tersedia'), findsOneWidget);
    expect(find.bySemanticsLabel('Mulai Proyek'), findsOneWidget);
    final node = tester.getSemantics(find.bySemanticsLabel('Mulai Proyek'));
    expect(node.flagsCollection.isEnabled, ui.Tristate.isFalse);
    await tester.tap(
      find.bySemanticsLabel('Mulai Proyek'),
      warnIfMissed: false,
    );
    await tester.pumpAndSettle();
    expect(find.byType(ProjectScreen), findsOneWidget);
  });

  for (final width in mainWidths) {
    for (final scale in [1.0, 1.3, 1.5, 2.0]) {
      testWidgets('8814 reaches final challenge at $width x$scale', (
        tester,
      ) async {
        await pumpMain(
          tester,
          const MainScaffold(
            destination: MainDestination.project,
            header: ProjectHeader(),
            content: ProjectScreen(variant: ProjectVariant.available),
          ),
          width: width,
          scale: scale,
        );
        await tester.scrollUntilVisible(
          find.text('Konfigurasi Keamanan Sistem').first,
          300,
          scrollable: find.descendant(
            of: find.byType(SingleChildScrollView).last,
            matching: find.byType(Scrollable),
          ),
        );
        await tester.pumpAndSettle();
        expect(
          find.text('Konfigurasi Keamanan Sistem').first.hitTestable(),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      });
    }
  }

  for (final (id, variant) in [
    ('8522', ProjectVariant.locked),
    ('8814', ProjectVariant.available),
  ]) {
    testWidgets('$id reference render', (tester) async {
      await pumpMain(
        tester,
        RepaintBoundary(
          key: const ValueKey('capture'),
          child: MainScaffold(
            destination: MainDestination.project,
            header: const ProjectHeader(),
            content: ProjectScreen(variant: variant),
          ),
        ),
      );
      const output = String.fromEnvironment('B06_RENDER_DIR');
      if (output.isNotEmpty) {
        final boundary = tester.renderObject<RenderRepaintBoundary>(
          find.byKey(const ValueKey('capture')),
        );
        await tester.runAsync(() async {
          final image = await boundary.toImage();
          final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
          await Directory(output).create(recursive: true);
          await File('$output/$id.png')
              .writeAsBytes(bytes!.buffer.asUint8List());
          image.dispose();
        });
      }
    });
  }
}
