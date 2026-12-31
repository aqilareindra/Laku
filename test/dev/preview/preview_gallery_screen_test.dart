import 'dart:ui' show SemanticsAction;

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart' show CustomSemanticsAction;
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/core/theme/laku_theme.dart';
import 'package:laku/dev/preview/preview_gallery_app.dart';
import 'package:laku/dev/preview/preview_gallery_screen.dart';
import 'package:laku/dev/preview/preview_registry.dart';
import 'package:laku/dev/preview/theme_sample.dart';
import 'package:laku/features/auth/views/login_screen.dart';
import 'package:laku/features/auth/views/password_recovery_screen.dart';
import 'package:laku/features/auth/views/register_screen.dart';

Future<void> openSample(WidgetTester tester) async {
  await tester.tap(find.text('Contoh tema'));
  await tester.pump();
  await tester.pump(const Duration(milliseconds: 800));
  await tester.pump();
  expect(find.byType(ThemeSample), findsOneWidget);
  expect(find.text('Galeri pratinjau'), findsNothing);
}

void main() {
  for (final (id, marker) in [
    ('6289', 'Kirim Jawaban'),
    ('6430', 'Lihat Diskusi'),
    ('6471', 'Nadia Putri'),
    ('6512', 'Simpan Revisi'),
    ('6607', 'Mulai ujian'),
    ('6677', '42:18'),
    ('6730', '06:42'),
    ('6936', 'Sertifikat sudah terbit'),
    ('6997', 'Prioritas belajar ulang'),
  ]) {
    testWidgets('opens $id independently and returns', (tester) async {
      await tester.pumpWidget(const PreviewGalleryApp());
      final entry = find.text('ID: $id');
      await tester.scrollUntilVisible(entry, 120);
      await tester.pumpAndSettle();
      await tester.tap(entry);
      await tester.pumpAndSettle();
      expect(find.text(marker), findsOneWidget);
      expect(find.text('Galeri pratinjau'), findsNothing);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(entry.hitTestable(), findsOneWidget);
    });
  }
  for (final (id, marker) in [
    ('3852', 'Jalur belajar'),
    ('3855', 'Posisi saya'),
    ('3858', 'Sedang dipelajari'),
    ('3861', 'Membaca alamat IPv4'),
    ('3864', 'IP privat dan publik'),
    ('5878', 'Estimasi 15 menit'),
    ('3867', 'Soal 2 dari 20'),
    ('5950', 'Belum dijawab'),
    ('6072', 'Kuis IP Address lulus'),
    ('6118', 'Kuis IP Address belum lulus'),
    ('6174', 'Mengapa 192.168.1.10 benar?'),
    ('6553', 'IP Address selesai'),
    ('7560', '10 dari 10 kompetensi wajib selesai'),
  ]) {
    testWidgets('opens roadmap or quiz preview $id independently and returns', (
      tester,
    ) async {
      await tester.pumpWidget(const PreviewGalleryApp());
      final entry = find.text('ID: $id');
      await tester.scrollUntilVisible(entry, 120);
      await tester.pumpAndSettle();
      await tester.tap(entry);
      await tester.pumpAndSettle();
      expect(find.text(marker), findsWidgets);
      expect(find.text('Galeri pratinjau'), findsNothing);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text('ID: $id').hitTestable(), findsOneWidget);
    });
  }

  for (final (id, variant) in [
    ('8442', PasswordRecoveryVariant.requestLink),
    ('8450', PasswordRecoveryVariant.checkEmail),
  ]) {
    testWidgets('opens $id directly over Login and returns with Back', (
      tester,
    ) async {
      await tester.pumpWidget(const PreviewGalleryApp());
      final recovery = find.byType(PasswordRecoveryScreen, skipOffstage: false);
      expect(recovery, findsNothing);
      await tester.scrollUntilVisible(find.text('ID: $id'), 120);
      await tester.pumpAndSettle();
      await tester.tap(find.text('ID: $id'));
      await tester.pumpAndSettle();
      expect(tester.widget<PasswordRecoveryScreen>(recovery).variant, variant);
      expect(find.byType(LoginScreen), findsOneWidget);
      expect(find.byType(RegisterScreen, skipOffstage: false), findsNothing);
      expect(find.text('Galeri pratinjau'), findsNothing);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(recovery, findsNothing);
      expect(find.text('ID: $id').hitTestable(), findsOneWidget);
      // The longer gallery can evict the heading while scrolled to recovery.
      await tester.scrollUntilVisible(find.text('Galeri pratinjau'), -120);
      await tester.pumpAndSettle();
      expect(find.text('Galeri pratinjau'), findsOneWidget);
    });
  }

  testWidgets('opens Register independently and returns to the gallery', (
    tester,
  ) async {
    await tester.pumpWidget(const PreviewGalleryApp());
    final register = find.byType(RegisterScreen, skipOffstage: false);
    expect(register, findsNothing);
    await tester.tap(find.text('ID: 7945'));
    await tester.pumpAndSettle();
    expect(register, findsOneWidget);
    expect(find.byType(LoginScreen, skipOffstage: false), findsNothing);
    expect(find.text('Mulai perjalananmu!'), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(register, findsNothing);
    expect(find.text('Galeri pratinjau'), findsOneWidget);
  });

  testWidgets('opens Login independently and returns to the gallery', (
    tester,
  ) async {
    await tester.pumpWidget(const PreviewGalleryApp());
    final login = find.byType(LoginScreen, skipOffstage: false);
    expect(find.text('Autentikasi (auth)'), findsOneWidget);
    expect(find.text('ID: 7916'), findsOneWidget);
    expect(login, findsNothing);

    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();
    expect(login, findsOneWidget);
    expect(find.byType(ThemeSample, skipOffstage: false), findsNothing);
    expect(find.text('Galeri pratinjau'), findsNothing);
    expect(find.text('Selamat datang kembali!'), findsOneWidget);
    expect(find.byType(AppBar), findsNothing);

    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(login, findsNothing);
    expect(find.text('Galeri pratinjau'), findsOneWidget);
    expect(find.text('Contoh tema'), findsOneWidget);
  });

  testWidgets(
    'groups entries and builds only the selected full-screen preview',
    (tester) async {
      final built = <String>{};
      const size = Size(390, 844);
      await tester.binding.setSurfaceSize(size);
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final registry = PreviewRegistry([
        for (final id in ['a', 'b'])
          PreviewCategory(
            id: id,
            name: 'Grup $id',
            entries: [
              (
                id: 'item-$id',
                name: 'Contoh $id',
                builder: (context) {
                  built.add(id);
                  return SizedBox.expand(key: ValueKey(id));
                },
              ),
            ],
          ),
      ]);
      await tester.pumpWidget(
        MaterialApp(
          theme: LakuTheme.light,
          home: PreviewGalleryScreen(registry: registry),
        ),
      );
      expect(built, isEmpty);
      final labels = [
        'Grup a (a)',
        'Contoh a',
        'ID: item-a',
        'Grup b (b)',
        'Contoh b',
        'ID: item-b',
      ];
      final positions = labels
          .map((s) => tester.getTopLeft(find.text(s)).dy)
          .toList();
      expect(positions, orderedEquals([...positions]..sort()));
      await tester.tap(find.text('Contoh b'));
      await tester.pumpAndSettle();
      expect(built, {'b'});
      expect(
        tester.getRect(find.byKey(const ValueKey('b'))),
        Offset.zero & size,
      );
      expect(find.byType(AppBar), findsNothing);
      expect(find.byType(IconButton), findsNothing);
    },
  );

  testWidgets(
    'Android Back, the sample button and the accessible action return to the gallery',
    (tester) async {
      await tester.pumpWidget(const PreviewGalleryApp());
      await openSample(tester);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(find.text('Contoh tema'), findsOneWidget);

      await openSample(tester);
      await tester.tap(find.byTooltip('Kembali ke galeri'));
      await tester.pumpAndSettle();
      expect(find.text('Contoh tema'), findsOneWidget);

      await openSample(tester);
      tester.semantics.performAction(
        find.semantics.byAction(SemanticsAction.customAction),
        SemanticsAction.customAction,
        args: CustomSemanticsAction.getIdentifier(
          const CustomSemanticsAction(label: 'Kembali ke galeri'),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Contoh tema'), findsOneWidget);
    },
  );

  testWidgets('Tab and Enter open a preview and Escape returns', (
    tester,
  ) async {
    await tester.pumpWidget(const PreviewGalleryApp());
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pumpAndSettle();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(ThemeSample), findsOneWidget);
    await tester.sendKeyEvent(LogicalKeyboardKey.escape);
    await tester.pumpAndSettle();
    expect(find.text('Contoh tema'), findsOneWidget);
  });

  for (final width in [320, 360, 390, 412, 599, 600, 839, 840]) {
    testWidgets('gallery and sample are accessible at $width dp', (
      tester,
    ) async {
      final size = Size(width.toDouble(), width == 320 ? 568 : 844);
      await tester.binding.setSurfaceSize(size);
      addTearDown(() => tester.binding.setSurfaceSize(null));
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      for (final scale in [1.0, 2.0]) {
        tester.platformDispatcher.textScaleFactorTestValue = scale;
        await tester.pumpWidget(const PreviewGalleryApp());
        await tester.scrollUntilVisible(find.text('Contoh tema'), 180);
        await tester.pumpAndSettle();
        expect(find.bySemanticsLabel(RegExp('Contoh tema')), findsOneWidget);
        await checkAccessibility(tester);
        await openSample(tester);
        expect(find.byTooltip('Kembali ke galeri'), findsOneWidget);
        expect(find.text('Figtree'), findsOneWidget);
        await checkAccessibility(tester);
        await tester.scrollUntilVisible(
          find.text('Kesalahan'),
          180,
          scrollable: find
              .descendant(
                of: find.byType(ThemeSample),
                matching: find.byType(Scrollable),
              )
              .first,
        );
        await tester.pump(const Duration(milliseconds: 400));
        expect(find.text('Kesalahan').hitTestable(), findsOneWidget);
        await checkAccessibility(tester);
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      }
    });
  }
}

Future<void> checkAccessibility(WidgetTester tester) async {
  expect(tester.takeException(), isNull);
  await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
  await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
  await expectLater(tester, meetsGuideline(textContrastGuideline));
}
