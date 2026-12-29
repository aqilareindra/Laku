import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/core/theme/laku_theme.dart';
import 'package:laku/features/auth/views/login_screen.dart';
import 'package:laku/features/auth/widgets/auth_password_field.dart';
import 'package:laku/features/auth/widgets/auth_text_field.dart';

Future<void> pumpLogin(
  WidgetTester tester, {
  Size size = const Size(390, 844),
  double scale = 1,
}) async {
  const systemBars = FakeViewPadding(top: 24, bottom: 24);
  tester.view
    ..devicePixelRatio = 1
    ..physicalSize = size
    ..viewPadding = systemBars
    ..padding = systemBars;
  tester.platformDispatcher.textScaleFactorTestValue = scale;
  addTearDown(tester.view.reset);
  addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
  await tester.pumpWidget(
    MaterialApp(theme: LakuTheme.light, home: const LoginScreen()),
  );
  await tester.pumpAndSettle();
}

Finder button(String label) =>
    find.widgetWithText(label == 'Masuk' ? FilledButton : TextButton, label);

// Check the painted text styles, including disabled preview labels. A pixel
// histogram can select an antialiased edge instead of Figtree's foreground.
void checkContrast(WidgetTester tester) {
  final theme = Theme.of(tester.element(find.byType(LoginScreen)));
  final colors = theme.colorScheme;
  for (final label in [
    'Laku',
    'Selamat datang kembali!',
    'Masuk untuk melanjutkan belajarmu.',
    'Email',
    'Masukkan alamat email',
    'Kata sandi',
    'Masukkan kata sandi',
    'Lupa kata sandi?',
    'Masuk',
    'Belum punya akun?',
    'Daftar',
  ]) {
    final paragraph = tester.renderObject<RenderParagraph>(find.text(label));
    final foreground = paragraph.text.style!.color!;
    final background = switch (label) {
      'Masuk' => colors.primary,
      'Email' ||
      'Kata sandi' ||
      'Masukkan alamat email' ||
      'Masukkan kata sandi' => colors.surface,
      _ => theme.scaffoldBackgroundColor,
    };
    final text = foreground.computeLuminance() + 0.05;
    final surface = background.computeLuminance() + 0.05;
    expect(
      text > surface ? text / surface : surface / text,
      greaterThanOrEqualTo(4.5),
      reason: label,
    );
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    final fonts = FontLoader('Figtree');
    for (final weight in ['Regular', 'SemiBold', 'Bold']) {
      fonts.addFont(
        rootBundle.load('assets/fonts/figtree/Figtree-$weight.ttf'),
      );
    }
    await fonts.load();
  });

  testWidgets('matches the default Login layout with 24 dp system insets', (
    tester,
  ) async {
    await pumpLogin(tester);
    expect(
      tester.getRect(find.byType(SingleChildScrollView)),
      const Rect.fromLTWH(0, 24, 390, 796),
    );
    expect(tester.getTopLeft(find.text('Laku')).dy, closeTo(132, 0.01));
    expect(
      tester.getRect(find.text('Selamat datang kembali!')),
      const Rect.fromLTWH(16, 208, 358, 36),
    );
    expect(
      tester.getRect(find.text('Masuk untuk melanjutkan belajarmu.')),
      const Rect.fromLTWH(16, 256, 358, 24),
    );
    expect(
      tester.getRect(find.byType(AuthTextField).first),
      const Rect.fromLTWH(16, 320, 358, 88),
    );
    expect(
      tester.getRect(find.byType(AuthPasswordField)),
      const Rect.fromLTWH(16, 408, 358, 88),
    );
    expect(
      tester.getRect(button('Lupa kata sandi?')),
      const Rect.fromLTWH(222, 496, 152, 48),
    );
    expect(
      tester.getRect(button('Masuk')),
      const Rect.fromLTWH(16, 560, 358, 48),
    );
    final register = tester.getRect(button('Daftar'));
    expect(register.size, const Size(54, 48));
    expect(register.top, 628);
    final prompt = tester.getRect(find.text('Belum punya akun?'));
    expect(prompt.center.dy, register.center.dy);
    expect(prompt.expandToInclude(register).center.dx, 195);
    for (final text in [
      'Email',
      'Masukkan alamat email',
      'Kata sandi',
      'Masukkan kata sandi',
    ]) {
      expect(find.text(text), findsOneWidget);
    }
    expect(find.text('Gunakan minimal 8 karakter.'), findsNothing);
    expect(find.byIcon(Icons.mail_outline), findsOneWidget);
    expect(find.byIcon(Icons.visibility_off), findsOneWidget);
    expect(find.byType(NavigationBar), findsNothing);
    expect(find.byType(NavigationRail), findsNothing);
  });

  testWidgets(
    'announces inert actions without offering taps or keyboard focus',
    (tester) async {
      await pumpLogin(tester);
      final fields = find.byType(TextField);
      expect(
        tester.widget<TextField>(fields.first).keyboardType,
        TextInputType.emailAddress,
      );
      expect(find.bySemanticsLabel(RegExp('Email')), findsWidgets);
      expect(find.bySemanticsLabel('Kata sandi tersembunyi'), findsOneWidget);
      for (final label in ['Lupa kata sandi?', 'Masuk', 'Daftar']) {
        expect(
          tester.getSemantics(find.bySemanticsLabel(label)),
          isSemantics(
            isButton: true,
            isEnabled: false,
            hasEnabledState: true,
            hasTapAction: false,
          ),
        );
        expect(
          Focus.of(tester.element(button(label))).descendantsAreFocusable,
          isFalse,
        );
        await tester.tapAt(tester.getCenter(button(label)));
        await tester.pumpAndSettle();
        expect(find.byType(LoginScreen), findsOneWidget);
        expect(
          ModalRoute.of(tester.element(find.byType(LoginScreen)))!.isCurrent,
          isTrue,
        );
        expect(find.byType(SnackBar), findsNothing);
      }
      await tester.enterText(fields.last, 'contoh');
      await tester.tapAt(tester.getCenter(find.byIcon(Icons.visibility_off)));
      await tester.pump();
      expect(tester.widget<TextField>(fields.last).obscureText, isTrue);
      expect(
        tester.getSemantics(fields.last),
        isSemantics(isTextField: true, isObscured: true),
      );
      expect(find.byIcon(Icons.visibility), findsNothing);
    },
  );

  const widths = [320, 360, 390, 412, 599, 600, 839, 840];
  for (final width in widths) {
    for (final scale in [1.0, 2.0]) {
      testWidgets('Login at $width dp and ${scale}x text', (tester) async {
        final size = Size(width.toDouble(), width == 320 ? 568 : 844);
        await pumpLogin(tester, size: size, scale: scale);
        final margin = width < 600 ? 16.0 : 24.0;
        final email = tester.getRect(find.byType(AuthTextField).first);
        expect(email.left, margin);
        expect(email.right, width - margin);
        expect(email.height, scale == 1 ? equals(88) : greaterThan(88));
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        checkContrast(tester);
        for (final label in ['Lupa kata sandi?', 'Masuk', 'Daftar']) {
          final action = button(label);
          await tester.ensureVisible(action);
          await tester.pumpAndSettle();
          final bounds = tester.getRect(action);
          expect(bounds.left, greaterThanOrEqualTo(margin));
          expect(bounds.right, lessThanOrEqualTo(width - margin));
          expect(bounds.top, greaterThanOrEqualTo(24));
          expect(bounds.bottom, lessThanOrEqualTo(size.height - 24));
          expect(bounds.shortestSide, greaterThanOrEqualTo(48));
        }
        expect(tester.takeException(), isNull);
      });
    }
  }

  testWidgets('both field hints fit at normal and large text sizes', (
    tester,
  ) async {
    final truncated = <String>[];
    for (final width in widths) {
      for (final scale in [1.0, 2.0]) {
        final size = Size(width.toDouble(), width == 320 ? 568 : 844);
        await pumpLogin(tester, size: size, scale: scale);
        for (final hint in ['Masukkan alamat email', 'Masukkan kata sandi']) {
          final paragraph = tester.renderObject<RenderParagraph>(
            find.text(hint),
          );
          if (paragraph.didExceedMaxLines) {
            truncated.add('$hint ($width dp, ${scale}x)');
          }
        }
      }
    }
    expect(truncated, isEmpty);
  });

  for (final index in [0, 1]) {
    testWidgets('short screen resizes once for the keyboard on field $index', (
      tester,
    ) async {
      await pumpLogin(tester, size: const Size(320, 568));
      final field = find.byType(TextField).at(index);
      await tester.tap(field);
      await tester.enterText(field, index == 0 ? 'a@contoh.id' : 'contoh');
      tester.view
        ..padding = const FakeViewPadding(top: 24)
        ..viewInsets = const FakeViewPadding(bottom: 280);
      await tester.pumpAndSettle();
      final viewport = find.byType(SingleChildScrollView);
      expect(tester.getRect(viewport), const Rect.fromLTWH(0, 24, 320, 264));
      expect(tester.widget<TextField>(field).focusNode!.hasFocus, isTrue);
      expect(tester.getRect(field).top, greaterThanOrEqualTo(24));
      expect(tester.getRect(field).bottom, lessThanOrEqualTo(288));
      await tester.drag(viewport, const Offset(0, -600));
      await tester.pumpAndSettle();
      expect(tester.getRect(button('Masuk')).top, greaterThanOrEqualTo(24));
      expect(tester.getRect(button('Daftar')).bottom, 288 - 16);
      expect(tester.widget<TextField>(field).focusNode!.hasFocus, isTrue);
      expect(tester.takeException(), isNull);
    });
  }
}
