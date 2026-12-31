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
        'project',
        'learning',
        'understanding',
        'quiz',
        'exam',
      ]);
      expect(categories.singleWhere((c) => c.id == 'main').name, 'Layar utama');
      final entries = categories.expand((c) => c.entries);
      expect(entries, hasLength(33));
      expect(entries.where((e) => int.tryParse(e.id) != null), hasLength(32));
      expect(entries.map((e) => e.id).toSet(), hasLength(33));
      final exam = categories.singleWhere((c) => c.id == 'exam');
      expect(exam.name, 'Ujian akhir');
      expect(exam.entries.map((e) => (e.id, e.name)), [
        ('6607', 'Persiapan ujian'),
        ('6677', 'Soal ujian'),
        ('6730', 'Periksa ujian'),
        ('6936', 'Ujian lulus'),
        ('6997', 'Ujian belum lulus'),
      ]);
      expect(
        categories.singleWhere((c) => c.id == 'project').entries.single.id,
        '8814',
      );
      final understanding = categories.singleWhere(
        (c) => c.id == 'understanding',
      );
      expect(understanding.name, 'Uji Pemahaman');
      expect(understanding.entries.map((e) => (e.id, e.name)), [
        ('6289', 'Jawab pertanyaan'),
        ('6430', 'Jawaban terkirim'),
        ('6471', 'Diskusi jawaban'),
        ('6512', 'Revisi pemahaman'),
      ]);
      final quiz = categories.singleWhere((c) => c.id == 'quiz');
      expect(quiz.name, 'Kuis');
      expect(quiz.entries.map((e) => (e.id, e.name)), [
        ('5878', 'Persiapan kuis'),
        ('3867', 'Soal kuis'),
        ('6072', 'Kuis lulus'),
        ('6118', 'Kuis belum lulus'),
        ('5950', 'Periksa kuis'),
        ('6174', 'Pembahasan kuis'),
      ]);
      final learning = categories.singleWhere((c) => c.id == 'learning');
      expect(learning.entries.map((entry) => (entry.id, entry.name)), [
        ('3861', 'Materi 60%'),
        ('3864', 'Materi 80%'),
        ('6553', 'Kompetensi selesai'),
      ]);
      final roadmap = categories.singleWhere((c) => c.id == 'roadmap');
      expect(roadmap.entries.map((entry) => (entry.id, entry.name)), [
        ('3852', 'Ikhtisar jalur'),
        ('3855', 'Peta kompetensi'),
        ('3858', 'Detail kompetensi'),
        ('7560', 'Roadmap selesai'),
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
