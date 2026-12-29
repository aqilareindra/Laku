import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:laku/core/theme/laku_dimensions.dart';
import 'package:laku/core/theme/laku_theme.dart';
import 'package:laku/dev/preview/auth_component_samples.dart';
import 'package:laku/dev/preview/preview_gallery_app.dart';
import 'package:laku/dev/preview/preview_registry.dart';
import 'package:laku/features/auth/widgets/auth_button.dart';
import 'package:laku/features/auth/widgets/auth_header.dart';
import 'package:laku/features/auth/widgets/auth_password_field.dart';
import 'package:laku/features/auth/widgets/auth_text_field.dart';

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

  testWidgets('gallery keeps one theme entry and includes component states', (
    tester,
  ) async {
    final category = createPreviewRegistry().categories.singleWhere(
      (category) => category.id == 'design',
    );
    expect(category.entries, hasLength(1));
    expect(category.entries.single.id, 'theme');

    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const PreviewGalleryApp());
    await tester.tap(find.text('Contoh tema'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));
    await Scrollable.ensureVisible(
      tester.element(find.text('Komponen autentikasi')),
    );
    await tester.pump(const Duration(milliseconds: 400));
    expect(find.byType(AuthComponentSamples), findsOneWidget);
    expect(find.byType(AuthHeader), findsNWidgets(2));
    expect(find.byType(AuthTextField), findsNWidgets(13));
    expect(find.byType(AuthPasswordField), findsNWidgets(7));
    expect(find.byType(AuthButton), findsNWidgets(4));
    expect(tester.takeException(), isNull);
  });

  testWidgets('default Email example uses the mail suffix configuration', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 1000));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        theme: LakuTheme.light,
        home: const Scaffold(
          body: SingleChildScrollView(
            padding: EdgeInsets.all(LakuSpacing.s16),
            child: AuthComponentSamples(),
          ),
        ),
      ),
    );

    final emailField = find.byWidgetPredicate(
      (widget) =>
          widget is AuthTextField &&
          widget.label == 'Email' &&
          widget.hintText == 'Masukkan alamat email' &&
          widget.enabled &&
          widget.feedback == AuthFieldFeedback.none,
    );
    expect(emailField, findsOneWidget);
    final widget = tester.widget<AuthTextField>(emailField);
    expect(widget.suffixIcon, Icons.mail_outline);
    expect(widget.suffixSemanticLabel, 'Email');

    await tester.ensureVisible(emailField);
    await tester.pump();
    final iconFinder = find.descendant(
      of: emailField,
      matching: find.byIcon(Icons.mail_outline),
    );
    expect(iconFinder, findsOneWidget);
    final icon = tester.widget<Icon>(iconFinder);
    expect(icon.size, LakuIconSize.i24);
    expect(icon.color, LakuTheme.light.colorScheme.primary);
    final fieldRect = tester.getRect(emailField);
    final iconRect = tester.getRect(iconFinder);
    expect(iconRect.size, const Size.square(LakuIconSize.i24));
    expect(iconRect.top - fieldRect.top, LakuSpacing.s20);
    expect(fieldRect.right - iconRect.right, LakuSpacing.s16);
  });

  testWidgets('component preview scrolls above keyboard insets', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        theme: LakuTheme.light,
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(viewInsets: const EdgeInsets.only(bottom: 320)),
          child: child!,
        ),
        home: const Scaffold(
          body: SafeArea(
            child: SingleChildScrollView(child: AuthComponentSamples()),
          ),
        ),
      ),
    );

    final loadingLabel = find.text('Memuat');
    await Scrollable.ensureVisible(tester.element(loadingLabel));
    await tester.pump(const Duration(milliseconds: 400));
    expect(tester.getRect(loadingLabel).bottom, lessThanOrEqualTo(524));
    expect(tester.takeException(), isNull);
  });

  testWidgets('preview button feedback identifies its non-product behavior', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(
      MaterialApp(
        theme: LakuTheme.light,
        home: Scaffold(
          body: SingleChildScrollView(child: AuthComponentSamples()),
        ),
      ),
    );
    final loginButton = find.widgetWithText(FilledButton, 'Masuk');
    await Scrollable.ensureVisible(tester.element(loginButton));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.tap(loginButton);
    await tester.pump();
    expect(
      find.text('Pratinjau Masuk dipilih. Aksi produk tidak dijalankan.'),
      findsOneWidget,
    );
  });
}
