import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/core/theme/laku_theme.dart';
import 'package:laku/features/auth/widgets/auth_button.dart';

void main() {
  testWidgets('uses reference height and themed filled states', (tester) async {
    var pressed = false;
    final focusNode = FocusNode();
    addTearDown(focusNode.dispose);
    await tester.pumpWidget(
      MaterialApp(
        theme: LakuTheme.light,
        home: Scaffold(
          body: Center(
            child: AuthButton(
              label: 'Masuk',
              variant: AuthButtonVariant.filled,
              focusNode: focusNode,
              onPressed: () => pressed = true,
            ),
          ),
        ),
      ),
    );

    final buttonFinder = find.byType(FilledButton);
    final button = tester.widget<FilledButton>(buttonFinder);
    expect(tester.getSize(buttonFinder).height, 48);
    expect(
      button.style!.backgroundColor!.resolve({}),
      LakuTheme.light.colorScheme.primary,
    );
    expect(
      button.style!.backgroundColor!.resolve({WidgetState.pressed}),
      LakuTheme.light.colorScheme.onPrimaryContainer,
    );
    expect(button.style!.side!.resolve({WidgetState.focused})!.width, 3);

    focusNode.requestFocus();
    await tester.pump();
    expect(focusNode.hasFocus, isTrue);
    await tester.tap(buttonFinder);
    expect(pressed, isTrue);
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
  });

  testWidgets('renders disabled, loading and text variants', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: LakuTheme.light,
        home: Scaffold(
          body: Column(
            mainAxisSize: MainAxisSize.min,
            children: const [
              AuthButton(
                label: 'Daftar',
                variant: AuthButtonVariant.filled,
                onPressed: null,
              ),
              AuthButton(
                label: 'Memuat',
                variant: AuthButtonVariant.filled,
                loading: true,
                onPressed: null,
              ),
              AuthButton(
                label: 'Lupa kata sandi?',
                variant: AuthButtonVariant.text,
                expanded: false,
                onPressed: null,
              ),
            ],
          ),
        ),
      ),
    );
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Lupa kata sandi?'), findsOneWidget);
    final loading = tester.widget<FilledButton>(
      find.widgetWithText(FilledButton, 'Memuat'),
    );
    expect(
      loading.style!.backgroundColor!.resolve({WidgetState.disabled}),
      LakuTheme.light.colorScheme.primary,
    );
    expect(
      loading.style!.foregroundColor!.resolve({WidgetState.disabled}),
      LakuTheme.light.colorScheme.onPrimary,
    );
    expect(
      tester
          .widgetList<FilledButton>(find.byType(FilledButton))
          .first
          .onPressed,
      isNull,
    );
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
    await expectLater(tester, meetsGuideline(textContrastGuideline));
  });
}
