import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/core/theme/laku_elevation.dart';
import 'package:laku/features/auth/views/login_screen.dart';
import 'package:laku/features/auth/views/password_recovery_screen.dart';
import 'package:laku/features/auth/widgets/auth_text_field.dart';

import 'auth_test_support.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(loadAuthFonts);
  final panel = find.byType(SingleChildScrollView).last;
  final foreground = find.byType(Scaffold).last;
  final email = find.byType(TextField).last;
  final login = find.byType(LoginScreen);

  for (final variant in PasswordRecoveryVariant.values) {
    final screen = PasswordRecoveryScreen(variant: variant);
    final request = variant == PasswordRecoveryVariant.requestLink;
    final title = request ? 'Lupa kata sandi?' : 'Periksa emailmu';
    final actions = request
        ? ['Batal', 'Kirim tautan']
        : ['Kembali ke halaman masuk'];

    testWidgets('$variant matches the centered reference over Login', (
      tester,
    ) async {
      await pumpAuth(tester, screen);
      expect(login, findsOneWidget);
      expect(tester.getRect(find.text('Laku')).top, closeTo(132, 0.01));
      expect(
        tester.widget<Scaffold>(foreground).backgroundColor,
        const Color(0x52000000),
      );
      final surface = tester.widget<Container>(
        find.ancestor(of: panel, matching: find.byType(Container)).first,
      );
      final decoration = surface.decoration! as BoxDecoration;
      expect(decoration.color, const Color(0xFFEFF5F1));
      expect(decoration.borderRadius, BorderRadius.circular(28));
      expect(decoration.boxShadow, LakuElevation.level3.shadows);
      final bounds = tester.getRect(panel);
      expect(bounds.center, const Offset(195, 422));
      expect(bounds.size, Size(358, request ? 288 : 220));
      Rect local(Finder finder) =>
          tester.getRect(finder).shift(-bounds.topLeft);
      expect(
        local(find.text(title).last),
        Rect.fromLTWH(24, request ? 24 : 34, 310, 32),
      );
      if (request) {
        expect(
          local(find.byType(AuthTextField).last),
          const Rect.fromLTWH(24, 128, 310, 88),
        );
        expect(
          tester.widget<TextField>(email).keyboardType,
          TextInputType.emailAddress,
        );
        expect(
          local(find.widgetWithText(TextButton, 'Batal')),
          const Rect.fromLTWH(102, 216, 80, 48),
        );
        expect(
          local(find.widgetWithText(FilledButton, 'Kirim tautan')),
          const Rect.fromLTWH(190, 216, 144, 48),
        );
      } else {
        expect(
          find.descendant(of: panel, matching: find.byType(TextField)),
          findsNothing,
        );
        expect(
          local(find.widgetWithText(FilledButton, actions.single)),
          const Rect.fromLTWH(106, 138, 228, 48),
        );
      }
      for (final label in actions) {
        await tester.tapAt(tester.getCenter(find.text(label)));
        await tester.pumpAndSettle();
        expect(find.text(label), findsOneWidget);
        expect(
          tester
              .widget<PasswordRecoveryScreen>(
                find.byType(PasswordRecoveryScreen),
              )
              .variant,
          variant,
        );
      }
    });

    testWidgets('$variant excludes background focus, gestures and semantics', (
      tester,
    ) async {
      await pumpAuth(tester, screen, width: 320);
      expect(find.bySemanticsLabel('Selamat datang kembali!'), findsNothing);
      expect(find.bySemanticsLabel('Masuk'), findsNothing);
      expect(find.bySemanticsLabel(title), findsOneWidget);
      final behind = find.descendant(
        of: login,
        matching: find.byType(TextField),
      );
      expect(behind.hitTestable(), findsNothing);
      final before = tester.getRect(find.text('Laku'));
      await tester.dragFrom(const Offset(8, 460), const Offset(0, -300));
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.pumpAndSettle();
      expect(tester.getRect(find.text('Laku')), before);
      for (final field in tester.widgetList<TextField>(behind)) {
        expect(field.focusNode!.canRequestFocus, isFalse);
      }
      if (request) {
        expect(tester.widget<TextField>(email).focusNode!.hasFocus, isTrue);
      }
    });

    for (final width in authWidths) {
      testWidgets('$variant fits $width dp with normal and large text', (
        tester,
      ) async {
        for (final scale in [1.0, 2.0]) {
          await pumpAuth(tester, screen, width: width, scale: scale);
          final bounds = tester.getRect(panel);
          expect(bounds.width, width < 390 ? width - 32 : 358);
          expect(bounds.top, greaterThanOrEqualTo(24));
          expect(
            bounds.bottom,
            lessThanOrEqualTo(tester.view.physicalSize.height - 24),
          );
          await checkAuthAccessibility(tester, panel);
          for (final label in actions) {
            final action = find.widgetWithText(
              label == 'Batal' ? TextButton : FilledButton,
              label,
            );
            await tester.ensureVisible(action);
            await tester.pumpAndSettle();
            final button = tester.getRect(action);
            expect(button.left, greaterThanOrEqualTo(bounds.left + 24));
            expect(button.right, lessThanOrEqualTo(bounds.right - 24));
            expect(button.top, greaterThanOrEqualTo(bounds.top));
            expect(button.bottom, lessThanOrEqualTo(bounds.bottom));
          }
        }
      });
    }
  }

  testWidgets(
    'keyboard resizes only the panel and keeps its actions reachable',
    (tester) async {
      await pumpAuth(
        tester,
        const PasswordRecoveryScreen(
          variant: PasswordRecoveryVariant.requestLink,
        ),
        width: 320,
      );
      final before = tester.getRect(find.text('Laku'));
      await showKeyboard(tester, email);
      expect(tester.getRect(find.text('Laku')), before);
      expect(tester.getRect(panel), const Rect.fromLTRB(16, 24, 304, 272));
      await tester.drag(panel, const Offset(0, -300));
      await tester.pumpAndSettle();
      expect(
        tester
            .getRect(find.widgetWithText(FilledButton, 'Kirim tautan'))
            .bottom,
        248,
      );
      expect(tester.widget<TextField>(email).focusNode!.hasFocus, isTrue);
    },
  );
}
