import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/dev/preview/preview_registry.dart';

void main() {
  test(
    'registers the theme sample and auth previews under separate categories',
    () {
      final categories = createPreviewRegistry().categories;
      expect(categories.map((category) => category.id), [
        'design',
        'auth',
        'main',
        'roadmap',
        'learning',
        'understanding',
      ]);
      final understanding = categories.last;
      expect(understanding.name, 'Uji Pemahaman');
      expect(understanding.entries.map((e) => (e.id, e.name)), [
        ('6289', 'Jawab pertanyaan'),
        ('6430', 'Jawaban terkirim'),
        ('6471', 'Diskusi jawaban'),
        ('6512', 'Revisi pemahaman'),
      ]);
      expect(categories.singleWhere((c) => c.id == 'main').name, 'Layar utama');
      expect(categories.expand((c) => c.entries), hasLength(19));
      final roadmap = categories.singleWhere((c) => c.id == 'roadmap');
      expect(roadmap.entries.map((entry) => (entry.id, entry.name)), [
        ('3852', 'Ikhtisar jalur'),
        ('3855', 'Peta kompetensi'),
        ('3858', 'Detail kompetensi'),
      ]);
      final learning = categories.singleWhere((c) => c.id == 'learning');
      expect(learning.entries.map((entry) => (entry.id, entry.name)), [
        ('3861', 'Materi 60%'),
        ('3864', 'Materi 80%'),
      ]);
      final design = categories.first;
      expect(design.name, 'Sistem desain');
      expect(design.entries.single.id, 'theme');
      expect(design.entries.single.name, 'Contoh tema');
      final auth = categories.singleWhere((c) => c.id == 'auth');
      expect(auth.name, 'Autentikasi');
      expect(auth.entries.map((entry) => (entry.id, entry.name)), [
        ('7916', 'Login'),
        ('7945', 'Register'),
        ('8442', 'Pemulihan: Minta tautan'),
        ('8450', 'Pemulihan: Periksa email'),
      ]);
    },
  );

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
