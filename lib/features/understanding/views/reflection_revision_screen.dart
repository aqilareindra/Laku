import 'package:flutter/material.dart';

import '../models/understanding_preview.dart';
import '../widgets/understanding_editor.dart';
import '../widgets/understanding_layout.dart';
import '../widgets/understanding_sections.dart';

class ReflectionRevisionScreen extends StatelessWidget {
  const ReflectionRevisionScreen({super.key});
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final text = theme.textTheme;
    final muted = theme.colorScheme.onSurfaceVariant;
    return UnderstandingLayout(
      title: 'Revisi Pemahaman',
      primary: 'Simpan Revisi',
      secondary: 'Batal',
      children: [
        Text(UnderstandingPreview.question, style: text.titleLarge),
        const SizedBox(height: 16),
        const OriginalAnswerCard('Jawaban Awal'),
        const SizedBox(height: 16),
        Text('Pemahaman Baru', style: text.titleMedium),
        const SizedBox(height: 8),
        Text(
          'Setelah melihat perspektif peserta lain, apakah ada hal baru yang kamu pahami?',
          style: text.bodyLarge?.copyWith(color: muted),
        ),
        const SizedBox(height: 16),
        const UnderstandingEditor(
          label: 'Catatan tambahan (opsional)',
          value: 'Sekarang saya tahu bahwa IP statis bisa bentrok dengan alamat dari DHCP. Saya akan memeriksa rentang DHCP sebelum memilih IP statis.',
          count: '132 / 1.000 karakter',
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 3),
          child: Text(
            'Jawaban awalmu akan tetap tersimpan.',
            style: text.bodyMedium?.copyWith(color: muted, letterSpacing: 0),
          ),
        ),
      ],
    );
  }
}
