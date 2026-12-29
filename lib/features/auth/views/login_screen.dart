import 'package:flutter/material.dart';

import '../../../core/theme/laku_dimensions.dart';
import '../widgets/auth_form_layout.dart';
import '../widgets/auth_header.dart';
import '../widgets/auth_password_field.dart';
import '../widgets/auth_preview_button.dart';
import '../widgets/auth_text_field.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) => const AuthFormLayout(
    // Split spare space like the reference: 108 above, 144 below.
    alignment: FractionalOffset(0.5, 3 / 7),
    primaryLabel: 'Masuk',
    prompt: 'Belum punya akun?',
    secondaryLabel: 'Daftar',
    children: [
      AuthHeader(
        title: 'Selamat datang kembali!',
        subtitle: 'Masuk untuk melanjutkan belajarmu.',
        brandTitleSpacing: LakuSpacing.s32,
      ),
      SizedBox(height: LakuSpacing.s40),
      AuthTextField(
        label: 'Email',
        hintText: 'Masukkan alamat email',
        keyboardType: TextInputType.emailAddress,
        suffixIcon: Icons.mail_outline,
        suffixSemanticLabel: 'Email',
      ),
      AuthPasswordField(label: 'Kata sandi', hintText: 'Masukkan kata sandi'),
      Align(
        alignment: Alignment.centerRight,
        child: AuthPreviewButton('Lupa kata sandi?', minWidth: 152),
      ),
      SizedBox(height: LakuSpacing.s16),
    ],
  );
}
