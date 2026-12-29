import 'package:flutter/material.dart';

import '../../core/theme/laku_dimensions.dart';
import '../../features/auth/widgets/auth_button.dart';
import '../../features/auth/widgets/auth_header.dart';
import '../../features/auth/widgets/auth_password_field.dart';
import '../../features/auth/widgets/auth_text_field.dart';

class AuthComponentSamples extends StatefulWidget {
  const AuthComponentSamples({super.key});

  @override
  State<AuthComponentSamples> createState() => _AuthComponentSamplesState();
}

class _AuthComponentSamplesState extends State<AuthComponentSamples> {
  final _filledName = TextEditingController(text: 'Dinda Ayu');
  final _filledPassword = TextEditingController(text: 'Belajar123');
  String? _previewMessage;

  @override
  void dispose() {
    _filledName.dispose();
    _filledPassword.dispose();
    super.dispose();
  }

  void _showPreviewAction(String label) {
    setState(() {
      _previewMessage =
          'Pratinjau $label dipilih. Aksi produk tidak dijalankan.';
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: LakuSpacing.s32),
        const Divider(),
        const SizedBox(height: LakuSpacing.s24),
        Semantics(
          header: true,
          child: Text(
            'Komponen autentikasi',
            style: theme.textTheme.titleLarge,
          ),
        ),
        const SizedBox(height: LakuSpacing.s8),
        Text(
          'Contoh state komponen. Aksi tombol tidak membuka alur produk.',
          style: theme.textTheme.bodyMedium?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: LakuSpacing.s24),
        AuthHeader(
          title: 'Selamat datang kembali!',
          subtitle: 'Masuk untuk melanjutkan belajarmu.',
          brandTitleSpacing: LakuSpacing.s32,
        ),
        const SizedBox(height: LakuSpacing.s24),
        AuthHeader(
          title: 'Mulai perjalananmu!',
          subtitle: 'Buat akun dan temukan jalur belajar yang sesuai denganmu.',
          brandTitleSpacing: 28,
        ),
        const SizedBox(height: LakuSpacing.s24),
        Text('Isian teks', style: theme.textTheme.titleMedium),
        const SizedBox(height: LakuSpacing.s8),
        const AuthTextField(
          label: 'Email',
          hintText: 'Masukkan alamat email',
          suffixIcon: Icons.mail_outline,
          suffixSemanticLabel: 'Email',
        ),
        const AuthTextField(
          label: 'Nama lengkap',
          hintText: 'Masukkan nama lengkap',
          suffixIcon: Icons.person_outline,
          suffixSemanticLabel: 'Nama lengkap',
        ),
        AuthTextField(
          label: 'Nama lengkap',
          hintText: 'Masukkan nama lengkap',
          controller: _filledName,
          suffixIcon: Icons.person_outline,
          suffixSemanticLabel: 'Nama lengkap',
        ),
        const AuthTextField(
          label: 'Email',
          hintText: 'Masukkan alamat email',
          helperText: 'Masukkan email yang valid, misalnya nama@contoh.id.',
          feedback: AuthFieldFeedback.error,
          suffixIcon: Icons.error_outline,
          suffixSemanticLabel: 'Kesalahan',
        ),
        const AuthTextField(
          label: 'Nama lengkap',
          hintText: 'Masukkan nama lengkap',
          helperText: 'Nama tersedia',
          feedback: AuthFieldFeedback.success,
          suffixIcon: Icons.check_circle_outline,
          suffixSemanticLabel: 'Berhasil',
        ),
        const AuthTextField(
          label: 'Email',
          hintText: 'Masukkan alamat email',
          enabled: false,
          suffixIcon: Icons.mail_outline,
          suffixSemanticLabel: 'Email',
        ),
        const SizedBox(height: LakuSpacing.s16),
        Text('Kata sandi', style: theme.textTheme.titleMedium),
        const SizedBox(height: LakuSpacing.s8),
        const AuthPasswordField(
          label: 'Kata sandi',
          hintText: 'Masukkan kata sandi',
        ),
        AuthPasswordField(
          label: 'Kata sandi',
          hintText: 'Masukkan kata sandi',
          controller: _filledPassword,
        ),
        const AuthPasswordField(
          label: 'Kata sandi',
          hintText: 'Masukkan kata sandi',
          helperText: 'Gunakan minimal 8 karakter.',
        ),
        const AuthPasswordField(
          label: 'Kata sandi',
          hintText: 'Masukkan kata sandi',
          helperText: 'Kata sandi salah. Coba lagi.',
          feedback: AuthFieldFeedback.error,
        ),
        const AuthPasswordField(
          label: 'Kata sandi',
          hintText: 'Masukkan kata sandi',
          helperText: 'Kata sandi sesuai',
          feedback: AuthFieldFeedback.success,
        ),
        const AuthPasswordField(
          label: 'Kata sandi',
          hintText: 'Masukkan kata sandi',
          enabled: false,
        ),
        AuthPasswordField(
          label: 'Kata sandi',
          hintText: 'Masukkan kata sandi',
          controller: _filledPassword,
          visible: true,
        ),
        const SizedBox(height: LakuSpacing.s16),
        Text('Tombol', style: theme.textTheme.titleMedium),
        const SizedBox(height: LakuSpacing.s8),
        AuthButton(
          label: 'Masuk',
          variant: AuthButtonVariant.filled,
          onPressed: () => _showPreviewAction('Masuk'),
        ),
        const SizedBox(height: LakuSpacing.s8),
        const AuthButton(
          label: 'Daftar',
          variant: AuthButtonVariant.filled,
          onPressed: null,
        ),
        const SizedBox(height: LakuSpacing.s8),
        const AuthButton(
          label: 'Memuat',
          variant: AuthButtonVariant.filled,
          loading: true,
          onPressed: null,
        ),
        const SizedBox(height: LakuSpacing.s8),
        AuthButton(
          label: 'Lupa kata sandi?',
          variant: AuthButtonVariant.text,
          expanded: false,
          onPressed: () => _showPreviewAction('Lupa kata sandi'),
        ),
        if (_previewMessage case final message?) ...[
          const SizedBox(height: LakuSpacing.s8),
          Semantics(liveRegion: true, child: Text(message)),
        ],
      ],
    );
  }
}
