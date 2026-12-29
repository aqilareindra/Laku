import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/core/theme/laku_theme.dart';
import 'package:laku/features/auth/widgets/auth_password_field.dart';
import 'package:laku/features/auth/widgets/auth_text_field.dart';

void main() {
  testWidgets('masks and displays password using static visibility variants', (
    tester,
  ) async {
    final controller = TextEditingController(text: 'Belajar123');
    addTearDown(controller.dispose);
    await tester.pumpWidget(
      MaterialApp(
        theme: LakuTheme.light,
        home: Scaffold(
          body: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AuthPasswordField(
                label: 'Kata sandi',
                hintText: 'Masukkan kata sandi',
                controller: controller,
              ),
              AuthPasswordField(
                label: 'Kata sandi',
                hintText: 'Masukkan kata sandi',
                controller: controller,
                visible: true,
              ),
            ],
          ),
        ),
      ),
    );

    final fields = tester
        .widgetList<TextField>(find.byType(TextField))
        .toList();
    expect(fields[0].obscureText, isTrue);
    expect(fields[1].obscureText, isFalse);
    expect(fields[0].controller!.text, 'Belajar123');
    expect(find.bySemanticsLabel('Kata sandi tersembunyi'), findsOneWidget);
    expect(find.bySemanticsLabel('Kata sandi terlihat'), findsOneWidget);
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
  });

  testWidgets('supports password feedback and disabled state', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: LakuTheme.light,
        home: const Scaffold(
          body: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AuthPasswordField(
                label: 'Kata sandi',
                hintText: 'Masukkan kata sandi',
                feedback: AuthFieldFeedback.error,
                helperText: 'Kata sandi salah. Coba lagi.',
              ),
              AuthPasswordField(
                label: 'Konfirmasi kata sandi',
                hintText: 'Ulangi kata sandi',
                enabled: false,
              ),
            ],
          ),
        ),
      ),
    );
    expect(find.text('Kata sandi salah. Coba lagi.'), findsOneWidget);
    expect(
      tester.widgetList<TextField>(find.byType(TextField)).last.enabled,
      isFalse,
    );
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
  });
}
