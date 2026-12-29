import 'package:flutter/material.dart';

import '../../../core/theme/laku_dimensions.dart';
import '../../../core/theme/laku_elevation.dart';
import '../widgets/auth_button.dart';
import '../widgets/auth_preview_button.dart';
import '../widgets/auth_text_field.dart';
import 'login_screen.dart';

enum PasswordRecoveryVariant { requestLink, checkEmail }

class PasswordRecoveryScreen extends StatelessWidget {
  const PasswordRecoveryScreen({super.key, required this.variant});

  final PasswordRecoveryVariant variant;

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    return Stack(
      fit: StackFit.expand,
      children: [
        // Only the foreground Scaffold should react to the keyboard.
        MediaQuery(
          data: media.copyWith(
            padding: media.viewPadding,
            viewInsets: EdgeInsets.zero,
          ),
          child: const ExcludeSemantics(
            child: ExcludeFocus(child: IgnorePointer(child: LoginScreen())),
          ),
        ),
        Scaffold(
          backgroundColor: const Color(0x52000000),
          body: SafeArea(
            minimum: const EdgeInsets.all(LakuSpacing.s16),
            child: Center(child: _panel(context)),
          ),
        ),
      ],
    );
  }

  Widget _panel(BuildContext context) {
    final theme = Theme.of(context);
    final request = variant == PasswordRecoveryVariant.requestLink;
    return Container(
      width: 358,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(LakuRadius.r28),
        boxShadow: LakuElevation.level3.shadows,
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(LakuSpacing.s24),
        child: ConstrainedBox(
          constraints: BoxConstraints(minHeight: request ? 240 : 172),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Semantics(
                header: true,
                child: Text(
                  request ? 'Lupa kata sandi?' : 'Periksa emailmu',
                  style: theme.textTheme.headlineSmall,
                ),
              ),
              SizedBox(height: request ? LakuSpacing.s12 : LakuSpacing.s16),
              Text(
                request
                    ? 'Masukkan email yang kamu pakai untuk mendaftar di Laku.'
                    : 'Jika emailmu terdaftar, kamu akan menerima tautan untuk mengatur ulang kata sandi.',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              if (request) ...[
                const SizedBox(height: LakuSpacing.s20),
                const AuthTextField(
                  label: 'Email',
                  hintText: 'Masukkan alamat email',
                  keyboardType: TextInputType.emailAddress,
                  suffixIcon: Icons.mail_outline,
                  suffixSemanticLabel: 'Email',
                ),
                const Wrap(
                  alignment: WrapAlignment.end,
                  spacing: LakuSpacing.s8,
                  runSpacing: LakuSpacing.s8,
                  children: [
                    AuthPreviewButton('Batal', minWidth: 80),
                    AuthPreviewButton(
                      'Kirim tautan',
                      variant: AuthButtonVariant.filled,
                      minWidth: 144,
                    ),
                  ],
                ),
              ] else ...[
                const SizedBox(height: LakuSpacing.s16),
                const Align(
                  alignment: Alignment.centerRight,
                  child: AuthPreviewButton(
                    'Kembali ke halaman masuk',
                    variant: AuthButtonVariant.filled,
                    minWidth: 228,
                    horizontalPadding: LakuSpacing.s24,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
