import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/core/theme/laku_colors.dart';
import 'package:laku/core/theme/laku_theme.dart';
import 'package:laku/features/auth/widgets/auth_text_field.dart';

void main() {
  Widget app(Widget child) => MaterialApp(
    theme: LakuTheme.light,
    home: Scaffold(
      body: Center(child: SizedBox(width: 358, child: child)),
    ),
  );

  testWidgets('matches the 358 by 88 reference field and stable focus size', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      app(
        const AuthTextField(label: 'Email', hintText: 'Masukkan alamat email'),
      ),
    );

    final field = find.byType(AuthTextField);
    expect(tester.getSize(field), const Size(358, 88));
    final bounds = tester.getRect(field);
    final container = find
        .descendant(of: field, matching: find.byType(DecoratedBox))
        .first;
    final before =
        tester.widget<DecoratedBox>(container).decoration as BoxDecoration;
    expect(before.border!.top.width, 1);
    expect(before.borderRadius, BorderRadius.circular(12));

    await tester.tap(find.byType(TextField));
    await tester.pump();
    final focused =
        tester.widget<DecoratedBox>(container).decoration as BoxDecoration;
    expect(focused.border!.top.width, 2);
    expect(
      focused.border!.top.color,
      LakuTheme.light.extension<LakuSemanticColors>()!.focus,
    );
    expect(tester.getRect(field), bounds);
  });

  testWidgets('renders error, success and disabled presentations', (
    tester,
  ) async {
    await tester.pumpWidget(
      app(
        const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AuthTextField(
              label: 'Email',
              hintText: 'Email',
              feedback: AuthFieldFeedback.error,
              helperText: 'Masukkan email yang valid.',
            ),
            AuthTextField(
              label: 'Nama',
              hintText: 'Nama',
              feedback: AuthFieldFeedback.success,
              helperText: 'Nama tersedia',
            ),
            AuthTextField(label: 'Email', hintText: 'Email', enabled: false),
          ],
        ),
      ),
    );

    expect(find.text('Masukkan email yang valid.'), findsOneWidget);
    expect(find.text('Nama tersedia'), findsOneWidget);
    expect(
      tester.widgetList<TextField>(find.byType(TextField)).last.enabled,
      isFalse,
    );
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
  });

  testWidgets('filled input uses the content foreground', (tester) async {
    final controller = TextEditingController(text: 'dinda@example.com');
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      app(
        AuthTextField(
          label: 'Email',
          hintText: 'Masukkan alamat email',
          controller: controller,
        ),
      ),
    );

    final input = tester.widget<TextField>(find.byType(TextField));
    expect(input.controller!.text, 'dinda@example.com');
    expect(input.style!.color, LakuTheme.light.colorScheme.onSurface);
    expect(tester.getSize(find.byType(AuthTextField)).height, 88);
  });

  for (final width in [320, 360, 390, 412, 599, 600, 839, 840]) {
    testWidgets('fits $width dp at larger text scales', (tester) async {
      await tester.binding.setSurfaceSize(Size(width.toDouble(), 568));
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(() {
        tester.binding.setSurfaceSize(null);
        tester.platformDispatcher.clearTextScaleFactorTestValue();
      });
      await tester.pumpWidget(
        app(
          const AuthTextField(
            label: 'Konfirmasi kata sandi',
            hintText: 'Ulangi kata sandi',
            helperText: 'Petunjuk tetap terbaca pada teks besar.',
          ),
        ),
      );
      expect(tester.takeException(), isNull);
      expect(
        tester.getRect(find.text('Konfirmasi kata sandi')).bottom,
        lessThanOrEqualTo(tester.getRect(find.byType(TextField)).top),
      );
      expect(
        tester.getSize(find.byType(AuthTextField)).height,
        greaterThan(88),
      );
      await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
      await expectLater(tester, meetsGuideline(textContrastGuideline));
    });
  }
}
