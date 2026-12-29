import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/dev/preview/preview_registry.dart';

void main() {
  test('M01 registers only the theme sample', () {
    final category = createPreviewRegistry().categories.single;
    expect(category.id, 'design');
    expect(category.name, 'Sistem desain');
    expect(category.entries.single.id, 'theme');
    expect(category.entries.single.name, 'Contoh tema');
  });

  test('rejects empty IDs and collisions within and across categories', () {
    PreviewCategory category(String id, List<String> items) => PreviewCategory(
      id: id,
      name: id,
      entries: [
        for (final item in items)
          (id: item, name: item, builder: (_) => const SizedBox()),
      ],
    );
    final first = category('a', ['one']);
    for (final invalid in [
      category(' ', ['two']),
      category('b', ['']),
      category('a', ['two']),
      category('b', ['two', 'two']),
      category('b', ['one']),
      category('one', ['two']),
    ]) {
      expect(() => PreviewRegistry([first, invalid]), throwsArgumentError);
    }
  });
}
