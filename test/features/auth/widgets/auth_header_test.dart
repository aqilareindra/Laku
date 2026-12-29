import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/core/theme/laku_theme.dart';
import 'package:laku/features/auth/widgets/auth_header.dart';

void main() {
  for (final spacing in [32.0, 28.0]) {
    testWidgets('preserves the $spacing dp wordmark-to-title gap', (
      tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: LakuTheme.light,
          home: Scaffold(
            body: Center(
              child: SizedBox(
                width: 358,
                child: AuthHeader(
                  title: 'Mulai perjalananmu!',
                  subtitle: 'Buat akun dan temukan jalur belajar yang sesuai denganmu.',
                  brandTitleSpacing: spacing,
                ),
              ),
            ),
          ),
        ),
      );

      final brand = tester.getRect(find.text('Laku'));
      final title = tester.getRect(find.text('Mulai perjalananmu!'));
      expect(title.top - brand.bottom, spacing);
      expect(find.bySemanticsLabel('Laku'), findsOneWidget);
      expect(find.bySemanticsLabel('Mulai perjalananmu!'), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('header wraps at compact widths and 2x text scale', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(320, 568));
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(() {
      tester.binding.setSurfaceSize(null);
      tester.platformDispatcher.clearTextScaleFactorTestValue();
    });
    await tester.pumpWidget(
      MaterialApp(
        theme: LakuTheme.light,
        home: const Scaffold(
          body: SingleChildScrollView(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: AuthHeader(
                title: 'Selamat datang kembali!',
                subtitle:
                    'Masuk untuk melanjutkan belajarmu dan melihat materi.',
                brandTitleSpacing: 32,
              ),
            ),
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
    await expectLater(tester, meetsGuideline(textContrastGuideline));
  });
}
