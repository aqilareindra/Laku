import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/features/auth/views/register_screen.dart';
import 'package:laku/features/auth/widgets/auth_text_field.dart';

import 'auth_test_support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadAuthFonts);

  testWidgets('Register follows frame 7945 with 24 dp system bars', (
    tester,
  ) async {
    await pumpAuth(tester, const RegisterScreen());
    expect(tester.getTopLeft(find.text('Laku')).dy, 76);
    expect(
      tester.getRect(find.text('Mulai perjalananmu!')),
      const Rect.fromLTWH(16, 148, 358, 36),
    );
    expect(
      tester.getRect(
        find.text('Buat akun dan temukan jalur belajar\nyang sesuai denganmu.'),
      ),
      const Rect.fromLTWH(16, 196, 358, 48),
    );
    final fields = find.byType(AuthTextField);
    expect(fields, findsNWidgets(4));
    for (final (index, y) in [278.0, 366.0, 454.0, 550.0].indexed) {
      expect(tester.getRect(fields.at(index)), Rect.fromLTWH(16, y, 358, 88));
    }
    expect(
      tester.getTopLeft(find.text('Gunakan minimal 8 karakter.')),
      const Offset(32, 522),
    );
    expect(
      tester.getRect(find.widgetWithText(FilledButton, 'Daftar')),
      const Rect.fromLTWH(16, 658, 358, 48),
    );
    final login = tester.getRect(find.widgetWithText(TextButton, 'Masuk'));
    expect(login.top, 726);
    expect(login.size, const Size(54, 48));
    expect(
      login
          .expandToInclude(tester.getRect(find.text('Sudah punya akun?')))
          .center
          .dx,
      195,
    );
    expect(find.byIcon(Icons.person_outline), findsOneWidget);
    expect(find.byIcon(Icons.mail_outline), findsOneWidget);
    expect(find.byIcon(Icons.visibility_off), findsNWidgets(2));
    for (final label in ['Daftar', 'Masuk']) {
      await tester.tapAt(tester.getCenter(find.text(label)));
      await tester.pumpAndSettle();
      expect(find.byType(RegisterScreen), findsOneWidget);
    }
  });

  testWidgets('Tab follows field order and both passwords remain masked', (
    tester,
  ) async {
    await pumpAuth(tester, const RegisterScreen());
    final fields = find.byType(TextField);
    expect(
      tester.widget<TextField>(fields.first).keyboardType,
      TextInputType.name,
    );
    expect(
      tester.widget<TextField>(fields.at(1)).keyboardType,
      TextInputType.emailAddress,
    );
    for (final (index, label) in [
      'Nama lengkap',
      'Email',
      'Kata sandi',
      'Konfirmasi kata sandi',
    ].indexed) {
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pumpAndSettle();
      final field = fields.at(index);
      expect(tester.widget<TextField>(field).focusNode!.hasFocus, isTrue);
      expect(find.bySemanticsLabel(RegExp(label)), findsWidgets);
      if (index >= 2) {
        await tester.enterText(field, 'contoh');
        await tester.tapAt(
          tester.getCenter(find.byIcon(Icons.visibility_off).at(index - 2)),
        );
        await tester.pump();
        expect(
          tester.getSemantics(field),
          isSemantics(isTextField: true, isObscured: true),
        );
      }
    }
  });

  for (final width in authWidths) {
    testWidgets('Register fits $width dp with normal and large text', (
      tester,
    ) async {
      for (final scale in [1.0, 2.0]) {
        await pumpAuth(
          tester,
          const RegisterScreen(),
          width: width,
          scale: scale,
        );
        final field = tester.getRect(find.byType(AuthTextField).first);
        expect(field.left, width < 600 ? 16 : 24);
        expect(field.right, width - field.left);
        await checkAuthAccessibility(tester, find.byType(RegisterScreen));
        await tester.ensureVisible(find.byType(TextButton));
        await tester.pumpAndSettle();
        expect(
          tester.getRect(find.byType(TextButton)).bottom,
          lessThanOrEqualTo(tester.view.physicalSize.height - 24),
        );
      }
    });
  }

  testWidgets('confirmation and actions clear the keyboard on a short screen', (
    tester,
  ) async {
    await pumpAuth(tester, const RegisterScreen(), width: 320);
    await showKeyboard(tester, find.byType(TextField).last);
    final viewport = find.byType(SingleChildScrollView);
    expect(tester.getRect(viewport), const Rect.fromLTWH(0, 24, 320, 264));
    await tester.drag(viewport, const Offset(0, -600));
    await tester.pumpAndSettle();
    expect(
      tester.getRect(find.byType(FilledButton)).top,
      greaterThanOrEqualTo(24),
    );
    expect(tester.getRect(find.byType(TextButton)).bottom, 272);
  });
}
