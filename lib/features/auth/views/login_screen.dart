import 'package:flutter/material.dart';

import '../../../core/theme/laku_dimensions.dart';
import '../widgets/auth_button.dart';
import '../widgets/auth_header.dart';
import '../widgets/auth_password_field.dart';
import '../widgets/auth_text_field.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final margin = MediaQuery.sizeOf(context).width < 600
        ? LakuSpacing.s16
        : LakuSpacing.s24;
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Padding(
                padding: EdgeInsets.fromLTRB(
                  margin,
                  LakuSpacing.s12,
                  margin,
                  LakuSpacing.s16,
                ),
                child: Align(
                  // Split spare space like the reference: 108 above, 144 below.
                  alignment: const FractionalOffset(0.5, 3 / 7),
                  child: _content(context),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _content(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const AuthHeader(
          title: 'Selamat datang kembali!',
          subtitle: 'Masuk untuk melanjutkan belajarmu.',
          brandTitleSpacing: LakuSpacing.s32,
        ),
        const SizedBox(height: LakuSpacing.s40),
        const AuthTextField(
          label: 'Email',
          hintText: 'Masukkan alamat email',
          keyboardType: TextInputType.emailAddress,
          suffixIcon: Icons.mail_outline,
          suffixSemanticLabel: 'Email',
        ),
        const AuthPasswordField(
          label: 'Kata sandi',
          hintText: 'Masukkan kata sandi',
        ),
        Align(
          alignment: Alignment.centerRight,
          child: _previewButton('Lupa kata sandi?', minWidth: 152),
        ),
        const SizedBox(height: LakuSpacing.s16),
        _previewButton('Masuk', variant: AuthButtonVariant.filled),
        const SizedBox(height: LakuSpacing.s20),
        Wrap(
          alignment: WrapAlignment.center,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            Text(
              'Belum punya akun?',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            _previewButton('Daftar', minWidth: 54, horizontalPadding: 0),
          ],
        ),
      ],
    );
  }

  Widget _previewButton(
    String label, {
    AuthButtonVariant variant = AuthButtonVariant.text,
    double minWidth = 0,
    double horizontalPadding = LakuSpacing.s16,
  }) {
    // Keep the default artwork while exposing no product action in the preview.
    return Semantics(
      container: true,
      excludeSemantics: true,
      button: true,
      enabled: false,
      label: label,
      child: ExcludeFocus(
        child: IgnorePointer(
          child: ConstrainedBox(
            constraints: BoxConstraints(minWidth: minWidth),
            child: AuthButton(
              label: label,
              variant: variant,
              expanded: variant == AuthButtonVariant.filled,
              horizontalPadding: horizontalPadding,
              onPressed: () {},
            ),
          ),
        ),
      ),
    );
  }
}
