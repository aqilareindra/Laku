import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/dev/preview/preview_gallery_app.dart';
import 'package:laku/dev/preview/preview_gallery_screen.dart';
import 'package:laku/main.dart' as normal;
import 'package:laku/main_preview.dart' as preview;

void main() {
  testWidgets('preview startup loads the light gallery and Figtree license', (
    tester,
  ) async {
    preview.main();
    await tester.pumpAndSettle();
    final gallery = find.byType(PreviewGalleryScreen);
    final theme = Theme.of(tester.element(gallery));
    expect(theme.useMaterial3, isTrue);
    expect(theme.brightness, Brightness.light);
    expect(theme.textTheme.titleMedium?.fontFamily, 'Figtree');
    expect(find.text('Galeri pratinjau'), findsOneWidget);
    await tester.runAsync(() async {
      final license = await LicenseRegistry.licenses.singleWhere(
        (entry) => entry.packages.contains('Figtree'),
      );
      expect(
        (license as LicenseEntryWithLineBreaks).text,
        await rootBundle.loadString('assets/fonts/figtree/OFL.txt'),
      );
    });
  });

  testWidgets('disabling debug previews shows only the unavailable message', (
    tester,
  ) async {
    await tester.pumpWidget(const PreviewGalleryApp(enabled: false));
    expect(
      find.text('Pratinjau hanya tersedia dalam mode debug.'),
      findsOneWidget,
    );
    expect(
      find.byType(PreviewGalleryScreen, skipOffstage: false),
      findsNothing,
    );
    expect(find.byType(ListTile), findsNothing);
  });

  testWidgets('normal entry point has no preview even in debug', (
    tester,
  ) async {
    normal.main();
    await tester.pumpAndSettle();
    expect(find.text('Laku'), findsOneWidget);
    expect(find.byType(PreviewGalleryApp, skipOffstage: false), findsNothing);
    expect(
      find.byType(PreviewGalleryScreen, skipOffstage: false),
      findsNothing,
    );
    expect(Navigator.canPop(tester.element(find.text('Laku'))), isFalse);
  });
}
