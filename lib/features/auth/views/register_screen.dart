import 'package:flutter/material.dart';

import '../../../core/theme/laku_dimensions.dart';
import '../widgets/auth_form_layout.dart';
import '../widgets/auth_header.dart';
import '../widgets/auth_password_field.dart';
import '../widgets/auth_text_field.dart';

class RegisterScreen extends StatelessWidget {
  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) => const AuthFormLayout(
    // After minimum padding, the reference leaves 40 above and 30 below.
    alignment: FractionalOffset(0.5, 4 / 7),
    primaryLabel: 'Daftar',
    prompt: 'Sudah punya akun?',
    secondaryLabel: 'Masuk',
    children: [
      AuthHeader(
        title: 'Mulai perjalananmu!',
        subtitle: 'Buat akun dan temukan jalur belajar\nyang sesuai denganmu.',
        brandTitleSpacing: 28,
      ),
      SizedBox(height: 34),
      AuthTextField(
        label: 'Nama lengkap',
        hintText: 'Masukkan nama lengkap',
        keyboardType: TextInputType.name,
        suffixIcon: Icons.person_outline,
        suffixSemanticLabel: 'Nama lengkap',
      ),
      AuthTextField(
        label: 'Email',
        hintText: 'Masukkan alamat email',
        keyboardType: TextInputType.emailAddress,
        suffixIcon: Icons.mail_outline,
        suffixSemanticLabel: 'Email',
      ),
      AuthPasswordField(
        label: 'Kata sandi',
        hintText: 'Masukkan kata sandi',
        helperText: 'Gunakan minimal 8 karakter.',
        helperInset: LakuSpacing.s16,
      ),
      SizedBox(height: LakuSpacing.s8),
      AuthPasswordField(
        label: 'Konfirmasi kata sandi',
        hintText: 'Ulangi kata sandi',
      ),
      SizedBox(height: LakuSpacing.s20),
    ],
  );
}
