import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/app/main_scaffold.dart';

import '../main_test_support.dart';

void main() {
  setUpAll(loadMainFonts);
  const labels = ['Beranda', 'Roadmap', 'Forum', 'Proyek', 'Profil'];
  for (final width in mainWidths) {
    for (final scale in [1.0, 2.0]) {
      testWidgets('static destinations, insets and scroll at $width x$scale', (
        tester,
      ) async {
        final wide = width >= 600;
        for (final item in MainDestination.values) {
          await pumpMain(
            tester,
            MainScaffold(
              key: ValueKey(item),
              destination: item,
              header: const Text('Judul'),
              content: const Column(
                children: [SizedBox(height: 1100), Text('Akhir')],
              ),
              floatingActionButton: const FloatingActionButton(
                onPressed: null,
                child: Icon(Icons.add),
              ),
            ),
            width: width,
            scale: scale,
          );
          expect(tester.takeException(), isNull);
          final bar = find.byType(NavigationBar);
          final rail = find.byType(NavigationRail);
          expect(bar, wide ? findsNothing : findsOneWidget);
          expect(rail, wide ? findsOneWidget : findsNothing);
          if (wide) {
            final nav = tester.widget<NavigationRail>(rail);
            expect(nav.selectedIndex, item.index);
            expect(nav.destinations.map((d) => (d.label as Text).data), labels);
            expect(nav.destinations.every((d) => d.disabled), isTrue);
          } else {
            final nav = tester.widget<NavigationBar>(bar);
            expect(nav.selectedIndex, item.index);
            final items = tester.widgetList<NavigationDestination>(
              find.descendant(
                of: bar,
                matching: find.byType(NavigationDestination),
              ),
            );
            expect(items.map((d) => d.label), labels);
            expect(items.every((d) => !d.enabled), isTrue);
            expect(tester.getSize(bar), Size(width.toDouble(), 104));
          }
          final header = tester.getRect(find.text('Judul'));
          expect(header.top, 24);
          expect(header.left, wide ? tester.getRect(rail).right + 24 : 16);
          expect(header.right, width - (wide ? 24 : 16));
          await tester.dragFrom(header.center, const Offset(0, -1300));
          await tester.pumpAndSettle();
          final fab = tester.getRect(find.byType(FloatingActionButton));
          expect(tester.getRect(find.text('Akhir')).bottom, lessThan(fab.top));
          expect(
            fab.bottom,
            lessThan(
              wide
                  ? tester.view.physicalSize.height - 24
                  : tester.getRect(bar).top,
            ),
          );
          expect(tester.takeException(), isNull);
        }
      });
    }
  }
}
