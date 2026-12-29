import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/core/theme/laku_colors.dart';
import 'package:laku/core/theme/laku_theme.dart';
import 'package:laku/features/auth/widgets/auth_password_field.dart';
import 'package:laku/features/auth/widgets/auth_text_field.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const figtree = 'FigtreeGeometry';
  final geometryTheme = LakuTheme.light.copyWith(
    textTheme: LakuTheme.light.textTheme.apply(fontFamily: figtree),
  );
  setUpAll(() async {
    final fonts = FontLoader(figtree);
    for (final weight in ['Regular', 'SemiBold', 'Bold']) {
      fonts.addFont(
        rootBundle.load('assets/fonts/figtree/Figtree-$weight.ttf'),
      );
    }
    await fonts.load();
  });

  Widget app(Widget child, {ThemeData? theme}) => MaterialApp(
    theme: theme ?? LakuTheme.light,
    home: Scaffold(
      body: Center(child: SizedBox(width: 358, child: child)),
    ),
  );

  group('Figtree field geometry', () {
    for (final password in [false, true]) {
      final label = password ? 'Kata sandi' : 'Email';
      final hint = password ? 'Masukkan kata sandi' : 'Masukkan alamat email';
      final icon = password ? Icons.visibility_off : Icons.mail_outline;
      testWidgets('$label aligns text, caret and icon to the reference', (
        tester,
      ) async {
        await tester.pumpWidget(
          app(
            password
                ? AuthPasswordField(label: label, hintText: hint)
                : AuthTextField(label: label, hintText: hint, suffixIcon: icon),
            theme: geometryTheme,
          ),
        );
        final field = find.byType(AuthTextField);
        final container = find
            .descendant(of: field, matching: find.byType(DecoratedBox))
            .first;
        final textField = find.byType(TextField);
        final originalBounds = tester.getRect(field);
        final originalContainer = tester.getRect(container);
        final measurements = <String, double>{};

        void measure(String state) {
          final origin = tester.getTopLeft(container).dy;
          final labelBox = tester.getRect(find.text(label));
          final editableState = tester.state<EditableTextState>(
            find.byType(EditableText),
          );
          final editable = editableState.renderEditable;
          final inputBox = editable.localToGlobal(Offset.zero).dy;
          final inputBaseline =
              inputBox +
              editable.getDryBaseline(
                editable.constraints,
                TextBaseline.alphabetic,
              )!;
          final selection = editableState.widget.controller.selection;
          final caret = editable.getLocalRectForCaret(
            selection.isValid
                ? selection.extent
                : const TextPosition(offset: 0),
          );
          measurements.addAll({
            '$state label top': labelBox.top - origin,
            '$state label bottom': labelBox.bottom - origin,
            '$state input top': inputBox - origin,
            '$state input bottom': inputBox + editable.size.height - origin,
            '$state input baseline': inputBaseline - origin,
            '$state caret top':
                editable.localToGlobal(caret.topLeft).dy - origin,
            '$state caret bottom':
                editable.localToGlobal(caret.bottomLeft).dy - origin,
            '$state icon center':
                tester.getCenter(find.byIcon(icon)).dy - origin,
          });
          if (state != 'filled') {
            final hintFinder = find.text(hint);
            final hintBox = tester.getRect(hintFinder);
            final hintRender = tester.renderObject<RenderBox>(hintFinder);
            measurements.addAll({
              '$state hint top': hintBox.top - origin,
              '$state hint bottom': hintBox.bottom - origin,
              '$state gap': hintBox.top - labelBox.bottom,
              '$state hint baseline':
                  hintBox.top -
                  origin +
                  hintRender.getDryBaseline(
                    hintRender.constraints,
                    TextBaseline.alphabetic,
                  )!,
            });
          }
          expect(tester.getRect(field), originalBounds);
          expect(tester.getRect(container), originalContainer);
        }

        measure('empty');
        await tester.tap(textField);
        await tester.pumpAndSettle();
        measure('focused');
        await tester.enterText(textField, 'contoh');
        await tester.pumpAndSettle();
        measure('filled');
        await tester.enterText(textField, '');
        await tester.pumpAndSettle();
        measure('cleared');

        expect(originalBounds.height, 88);
        expect(originalContainer.height, 64);
        for (final state in ['empty', 'focused', 'filled', 'cleared']) {
          expect(measurements, containsPair('$state label top', 10));
          expect(measurements, containsPair('$state label bottom', 26));
          expect(measurements, containsPair('$state input top', 30));
          expect(measurements, containsPair('$state input bottom', 54));
          expect(measurements, containsPair('$state icon center', 32));
          expect(
            measurements['$state input baseline'],
            closeTo(measurements['empty input baseline']!, 0.01),
          );
          if (state != 'filled') {
            expect(measurements, containsPair('$state hint top', 30));
            expect(measurements, containsPair('$state hint bottom', 54));
            expect(measurements, containsPair('$state gap', 4));
            expect(
              measurements['$state hint baseline'],
              closeTo(measurements['$state input baseline']!, 0.01),
            );
          }
          expect(measurements['$state caret top'], greaterThan(26));
          expect(measurements['$state caret bottom'], lessThanOrEqualTo(64));
        }
      });

      testWidgets('$label keeps its layout when a large hint wraps', (
        tester,
      ) async {
        await tester.binding.setSurfaceSize(const Size(320, 568));
        tester.platformDispatcher.textScaleFactorTestValue = 2;
        addTearDown(() => tester.binding.setSurfaceSize(null));
        addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        await tester.pumpWidget(
          app(
            password
                ? AuthPasswordField(label: label, hintText: hint)
                : AuthTextField(label: label, hintText: hint, suffixIcon: icon),
            theme: geometryTheme,
          ),
        );
        final field = find.byType(AuthTextField);
        final textField = find.byType(TextField);
        final hintFinder = find.text(hint);
        final iconFinder = find.byIcon(icon);
        final bounds = tester.getRect(field);
        final hintBounds = tester.getRect(hintFinder);
        final iconBounds = tester.getRect(iconFinder);
        expect(hintBounds.height, greaterThan(48));
        expect(hintBounds.top - tester.getRect(find.text(label)).bottom, 4);
        final input = tester.state<EditableTextState>(
          find.byType(EditableText),
        );
        expect(input.widget.maxLines, 1);
        expect(input.widget.obscureText, password);
        expect(
          input.renderEditable.localToGlobal(Offset.zero).dy,
          hintBounds.top,
        );
        await tester.tap(textField);
        await tester.pumpAndSettle();
        expect(input.widget.focusNode.hasFocus, isTrue);
        expect(tester.getRect(hintFinder), hintBounds);
        for (final value in ['contoh', '']) {
          await tester.enterText(textField, value);
          await tester.pumpAndSettle();
          expect(tester.getRect(field), bounds);
          expect(tester.getRect(iconFinder), iconBounds);
          expect(
            input.renderEditable.localToGlobal(Offset.zero).dy,
            hintBounds.top,
          );
        }
        expect(tester.getRect(hintFinder), hintBounds);
      });
    }
  });

  testWidgets('matches the 358 by 88 reference field and stable focus size', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      app(
        const AuthTextField(label: 'Email', hintText: 'Masukkan alamat email'),
        theme: geometryTheme,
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
        theme: geometryTheme,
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
