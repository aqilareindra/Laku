import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/core/theme/laku_colors.dart';
import 'package:laku/features/understanding/views/understanding_answer_screen.dart';

import 'package:laku/features/understanding/views/submitted_answer_screen.dart';

import 'package:laku/features/understanding/views/understanding_discussion_screen.dart';

import 'package:laku/features/understanding/views/reflection_revision_screen.dart';

import '../../../main_test_support.dart';

const original =
    'IP yang sama memicu konflik: perangkat lain bisa mengirim paket ke MAC yang keliru dan koneksi terputus. Gunakan DHCP atau tetapkan alamat IP statis yang unik.';
const question =
    'Mengapa dua perangkat dalam jaringan lokal yang sama tidak boleh menggunakan alamat IP yang identik?';
void main() {
  setUpAll(loadMainFonts);
  for (final (screen, copy, actions) in [
    (
      const ReflectionRevisionScreen(),
      [
        question,
        'Jawaban Awal',
        'Pemahaman Baru',
        'Setelah melihat perspektif peserta lain, apakah ada hal baru yang kamu pahami?',
        'Catatan tambahan (opsional)',
        'Sekarang saya tahu bahwa IP statis bisa bentrok dengan alamat dari DHCP. Saya akan memeriksa rentang DHCP sebelum memilih IP statis.',
        '132 / 1.000 karakter',
        'Jawaban awalmu akan tetap tersimpan.',
      ],
      ['Simpan Revisi', 'Batal'],
    ),
    (
      const UnderstandingDiscussionScreen(),
      [
        'Mengapa dua perangkat di satu jaringan lokal tidak boleh memakai IP yang sama?',
        'Jawaban Saya',
        'Jawaban Peserta Lain',
        'RP',
        'Raka Pratama',
        '12 menit lalu',
        'Dua laptop dengan IP statis yang sama',
        'Koneksi bisa putus. Saya cek IP yang masih kosong, lalu ganti IP salah satu laptop.',
        'NP',
        'Nadia Putri',
        '45 menit lalu',
        'IP statis masuk rentang DHCP',
        'Router bisa memberi IP itu ke perangkat lain. Saya pilih IP statis di luar rentang DHCP.',
        '24',
        '12',
        '18',
        '9',
      ],
      ['Tambahkan Revisi', 'Lanjut Belajar'],
    ),
    (
      const SubmittedAnswerScreen(),
      [
        'Jawaban Berhasil Dikirim!',
        'Kamu telah menyelesaikan Uji Pemahaman. Lihat perspektif peserta lain atau lanjutkan pembelajaranmu.',
        'IP Address • Konflik alamat IP',
        'Dikirim 22 Desember 2026, 14.35 WIB',
        'Jawabanmu',
      ],
      ['Lanjut Belajar', 'Lihat Diskusi'],
    ),
    (
      const UnderstandingAnswerScreen(),
      [
        question,
        'Jaringan / IP Address',
        'Wajib • Tidak dinilai',
        'Tuliskan jawaban berdasarkan pemahamanmu sendiri.',
        'Panduan Menjawab',
        'Penyebab masalah',
        'Dampak yang terjadi',
        'Solusi yang dapat dilakukan',
        'Jawabanmu',
        'Minimal 50 karakter.',
        '159 / 1.000 karakter',
        'Draf tersimpan pukul 14.32',
        'Setelah mengirim jawaban, kamu dapat melihat perspektif peserta lain.',
      ],
      ['Kirim Jawaban', 'Simpan Draf'],
    ),
  ]) {
    for (final width in mainWidths) {
      for (final scale in [1.0, if (width == 390) 1.4, 2.0]) {
        testWidgets('${screen.runtimeType} $width x$scale', (tester) async {
          await pumpMain(tester, screen, width: width, scale: scale);
          expect(tester.takeException(), isNull);
          for (final label in [original, ...copy]) {
            expect(find.text(label), findsOneWidget);
          }
          expect(find.byType(NavigationBar), findsNothing);
          expect(find.byType(NavigationRail), findsNothing);
          expect(
            tester.getTopLeft(find.byType(SingleChildScrollView).first).dy,
            24,
          );
          expect(
            tester.getBottomLeft(find.byType(SingleChildScrollView).first).dy,
            tester.view.physicalSize.height - 24,
          );
          if (width == 390 && scale == 1) {
            // Check actual color pairs without raster sampling of antialiased glyphs.
            final theme = Theme.of(tester.element(find.byType(Scaffold)));
            final c = theme.colorScheme;
            final semantic = theme.extension<LakuSemanticColors>()!;
            for (final (ink, paper) in [
              (c.onSurface, theme.scaffoldBackgroundColor),
              (c.onSurfaceVariant, theme.scaffoldBackgroundColor),
              (c.onSurface, c.surface),
              (c.onSurfaceVariant, c.surface),
              (c.primary, c.surface),
              (c.primary, c.onPrimary),
              (semantic.success, theme.scaffoldBackgroundColor),
              (semantic.review, semantic.reviewSoft),
              (c.onPrimaryContainer, c.primaryContainer),
            ]) {
              expect(
                (paper.computeLuminance() + 0.05) /
                    (ink.computeLuminance() + 0.05),
                greaterThanOrEqualTo(4.5),
              );
            }
            await expectLater(
              tester,
              meetsGuideline(androidTapTargetGuideline),
            );
          }
          final field = find.byType(TextField);
          if (field.evaluate().isNotEmpty) {
            await tester.ensureVisible(field);
            await tester.showKeyboard(field);
            tester.view
              ..padding = const FakeViewPadding(top: 24)
              ..viewInsets = const FakeViewPadding(bottom: 280);
            await tester.pumpAndSettle();
            await tester.enterText(field, 'Catatan');
            await tester.pumpAndSettle();
            expect(
              tester.getBottomLeft(field).dy,
              lessThanOrEqualTo(tester.view.physicalSize.height - 280),
            );
            expect(find.text('Catatan'), findsOneWidget);
            if (screen is ReflectionRevisionScreen) {
              expect(find.text(original), findsOneWidget);
              expect(find.textContaining('Minimal'), findsNothing);
            }
            expect(
              tester.getBottomLeft(find.byType(SingleChildScrollView).first).dy,
              tester.view.physicalSize.height - 280,
            );
            expect(
              find.text(copy.firstWhere((s) => s.contains('/ 1.000'))),
              findsOneWidget,
            );
          }
          double previous = -1;
          for (final label in actions) {
            final button = find.ancestor(
              of: find.text(label),
              matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
            );
            expect(tester.widget<ButtonStyleButton>(button).enabled, isFalse);
            expect(
              tester.getSize(button).shortestSide,
              greaterThanOrEqualTo(48),
            );
            final y = tester.getTopLeft(button).dy;
            expect(y, greaterThan(previous));
            previous = y;
          }
          if (screen is UnderstandingDiscussionScreen) {
            for (final count in ['24', '12', '18', '9']) {
              final counter = find.text(count);
              await Scrollable.ensureVisible(
                tester.element(counter),
                alignment: 0.5,
              );
              await tester.pumpAndSettle();
              expect(counter.hitTestable(), findsOneWidget);
              final node = tester.getSemantics(counter);
              expect(node.rect.shortestSide, greaterThanOrEqualTo(48));
              expect(node.label, endsWith(': $count'));
            }
          }
          await tester.ensureVisible(find.text(actions.last));
          await tester.pumpAndSettle();
          expect(find.text(actions.last).hitTestable(), findsOneWidget);
          expect(tester.takeException(), isNull);
        });
      }
    }
  }
}
